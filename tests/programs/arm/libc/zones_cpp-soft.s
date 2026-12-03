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
	.file	"zones_cpp.cpp"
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
	.pad	#116
	sub	sp, sp, #116
	add	r1, sp, #56
	mov	r10, #0
	add	r0, r1, #40
	str	r0, [sp, #28]                   @ 4-byte Spill
	add	r0, sp, #32
	add	r8, r1, #16
	add	r9, r0, #8
	add	r11, r1, #24
	add	r0, r1, #8
	str	r0, [sp, #24]                   @ 4-byte Spill
	b	.LBB0_2
.LBB0_1:                                @   in Loop: Header=BB0_2 Depth=1
	sub	r10, r10, #4
	cmn	r10, #28
	beq	.LBB0_18
.LBB0_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	ldr	r4, [r0, -r10]
	mov	r0, r4
	bl	strlen
	mov	r1, r4
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	ldr	r6, [r0]
	mov	r7, r0
	ldr	r5, [r0, #4]
	cmp	r6, #0
	str	r9, [sp, #32]
	bne	.LBB0_4
@ %bb.3:                                @   in Loop: Header=BB0_2 Depth=1
	cmp	r5, #0
	bne	.LBB0_34
.LBB0_4:                                @   in Loop: Header=BB0_2 Depth=1
	cmp	r5, #16
	mov	r4, r9
	blo	.LBB0_9
@ %bb.5:                                @   in Loop: Header=BB0_2 Depth=1
	cmn	r5, #1
	ble	.LBB0_36
@ %bb.6:                                @   in Loop: Header=BB0_2 Depth=1
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB0_31
@ %bb.7:                                @   in Loop: Header=BB0_2 Depth=1
.Ltmp0:
	bl	_Znwj
.Ltmp1:
@ %bb.8:                                @   in Loop: Header=BB0_2 Depth=1
	mov	r4, r0
	str	r5, [sp, #40]
	str	r0, [sp, #32]
.LBB0_9:                                @   in Loop: Header=BB0_2 Depth=1
	cmp	r5, #0
	beq	.LBB0_13
@ %bb.10:                               @   in Loop: Header=BB0_2 Depth=1
	cmp	r5, #1
	bne	.LBB0_12
@ %bb.11:                               @   in Loop: Header=BB0_2 Depth=1
	ldrb	r0, [r6]
	strb	r0, [r4]
	b	.LBB0_13
.LBB0_12:                               @   in Loop: Header=BB0_2 Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB0_13:                               @   in Loop: Header=BB0_2 Depth=1
	mov	r0, #0
	str	r5, [sp, #36]
	strb	r0, [r4, r5]
	ldr	r4, [sp, #32]
.Ltmp3:
	movw	r2, #36544
	add	r0, sp, #56
	mov	r1, r7
	movt	r2, #26246
	mov	r3, #0
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
.Ltmp4:
@ %bb.14:                               @   in Loop: Header=BB0_2 Depth=1
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r6, [r11]
	ldr	r5, [sp, #88]
	ldrd	r0, r1, [r0]
	ldr	r7, [r8]
	stm	sp, {r0, r1, r7}
	mov	r1, r4
	str	r6, [sp, #12]
	str	r5, [sp, #16]
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #60]
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_16
@ %bb.15:                               @   in Loop: Header=BB0_2 Depth=1
	bl	_ZdlPv
.LBB0_16:                               @   in Loop: Header=BB0_2 Depth=1
	ldr	r0, [sp, #32]
	cmp	r0, r9
	beq	.LBB0_1
@ %bb.17:                               @   in Loop: Header=BB0_2 Depth=1
	bl	_ZdlPv
	b	.LBB0_1
.LBB0_18:
	ldr	r1, .LCPI0_4
	mov	r0, #12
.LPC0_4:
	add	r1, pc, r1
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	movw	r2, #18176
	mov	r1, r0
	add	r0, sp, #56
	movt	r2, #38570
	mvn	r3, #0
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r6, [r11]
	ldr	r5, [sp, #88]
	ldrd	r0, r1, [r0]
	ldr	r7, [r8]
	stm	sp, {r0, r1, r7}
	str	r6, [sp, #12]
	str	r5, [sp, #16]
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #60]
	ldr	r0, .LCPI0_5
	ldr	r1, .LCPI0_6
.LPC0_5:
	add	r0, pc, r0
.LPC0_6:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_20
@ %bb.19:
	bl	_ZdlPv
.LBB0_20:
	ldr	r1, .LCPI0_7
	mov	r0, #12
.LPC0_7:
	add	r1, pc, r1
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	movw	r2, #24512
	mov	r1, r0
	add	r0, sp, #56
	movt	r2, #6658
	mov	r3, #0
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r6, [r11]
	ldr	r5, [sp, #88]
	ldrd	r0, r1, [r0]
	ldr	r7, [r8]
	stm	sp, {r0, r1, r7}
	str	r6, [sp, #12]
	str	r5, [sp, #16]
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #60]
	ldr	r0, .LCPI0_8
	ldr	r1, .LCPI0_9
.LPC0_8:
	add	r0, pc, r0
.LPC0_9:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_22
@ %bb.21:
	bl	_ZdlPv
.LBB0_22:
	ldr	r1, .LCPI0_10
	mov	r0, #30
.LPC0_10:
	add	r1, pc, r1
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	movw	r2, #50864
	mov	r1, r0
	add	r0, sp, #56
	movt	r2, #14326
	mov	r3, #0
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r6, [r11]
	ldr	r5, [sp, #88]
	ldrd	r0, r1, [r0]
	ldr	r7, [r8]
	stm	sp, {r0, r1, r7}
	str	r6, [sp, #12]
	str	r5, [sp, #16]
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #60]
	ldr	r0, .LCPI0_11
	ldr	r1, .LCPI0_12
.LPC0_11:
	add	r0, pc, r0
.LPC0_12:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_24
@ %bb.23:
	bl	_ZdlPv
.LBB0_24:
	ldr	r1, .LCPI0_13
	mov	r0, #13
.LPC0_13:
	add	r1, pc, r1
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	movw	r2, #41088
	mov	r1, r0
	add	r0, sp, #56
	movt	r2, #7753
	mvn	r3, #0
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r6, [r11]
	ldr	r5, [sp, #88]
	ldrd	r0, r1, [r0]
	ldr	r7, [r8]
	stm	sp, {r0, r1, r7}
	str	r6, [sp, #12]
	str	r5, [sp, #16]
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #60]
	ldr	r0, .LCPI0_14
	ldr	r1, .LCPI0_15
.LPC0_14:
	add	r0, pc, r0
.LPC0_15:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_26
@ %bb.25:
	bl	_ZdlPv
.LBB0_26:
	ldr	r4, .LCPI0_16
	movw	r2, #6952
	movt	r2, #26093
	mov	r3, #0
.LPC0_16:
	add	r4, pc, r4
	mov	r0, r4
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
	movw	r2, #53784
	mov	r0, r4
	movt	r2, #26406
	mov	r3, #0
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
	ldr	r0, .LCPI0_17
	movw	r2, #25728
	movt	r2, #26202
	mov	r3, #0
.LPC0_17:
	add	r0, pc, r0
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
.Ltmp6:
	ldr	r1, .LCPI0_18
	mov	r0, #12
.LPC0_18:
	add	r1, pc, r1
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
.Ltmp7:
.LBB0_27:
	bl	_ZNSt6chrono8get_tzdbEv
	mov	r5, r0
	ldrd	r0, r1, [r0, #48]
	ldrd	r2, r3, [r1, #-8]
	cmn	r3, #1
	sub	r0, r1, r0
	asr	r1, r0, #3
	ble	.LBB0_33
.LBB0_28:
	ldr	r0, .LCPI0_19
.LPC0_19:
	add	r0, pc, r0
	bl	printf
	ldr	r4, [r5, #24]
	ldr	r7, [r5, #28]
	bl	_ZNSt6chrono13get_tzdb_listEv
	bl	_ZNKSt6chrono9tzdb_list5frontEv
	ldr	r1, .LCPI0_20
	cmp	r5, r0
	ldr	r2, .LCPI0_21
	sub	r0, r7, r4
.LPC0_20:
	add	r1, pc, r1
	ldr	r3, .LCPI0_22
.LPC0_21:
	add	r2, pc, r2
	asr	r0, r0, #2
	moveq	r2, r1
	movw	r1, #28087
	movt	r1, #46811
.LPC0_22:
	add	r3, pc, r3
	mul	r0, r0, r1
	ldr	r1, .LCPI0_23
.LPC0_23:
	add	r1, pc, r1
	cmp	r0, #300
	ldr	r0, .LCPI0_24
	movhi	r1, r3
.LPC0_24:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_25
	mov	r0, #10
.LPC0_25:
	add	r1, pc, r1
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	movw	r4, #36544
	mov	r1, r0
	movt	r4, #26246
	add	r0, sp, #56
	mov	r2, r4
	mov	r3, #0
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	ldr	r5, [sp, #72]
	ldr	r6, [sp, #76]
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_30
@ %bb.29:
	bl	_ZdlPv
.LBB0_30:
	ldr	r0, .LCPI0_26
	adds	r2, r5, r4
	adc	r3, r6, #0
.LPC0_26:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #116
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_31:
.Ltmp9:
	bl	_ZSt17__throw_bad_allocv
.Ltmp10:
@ %bb.32:
.LBB0_33:
	rsbs	r2, r2, #0
	rsc	r3, r3, #0
	b	.LBB0_28
.LBB0_34:
.Ltmp13:
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.Ltmp14:
@ %bb.35:
.LBB0_36:
.Ltmp11:
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp12:
@ %bb.37:
.LBB0_38:
.Ltmp8:
	cmp	r1, #1
	bne	.LBB0_42
@ %bb.39:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	bl	puts
	bl	__cxa_end_catch
	b	.LBB0_27
.LBB0_40:
.Ltmp2:
	bl	__cxa_end_cleanup
.LBB0_41:
.Ltmp5:
	ldr	r0, [sp, #32]
	cmp	r0, r9
	bne	.LBB0_43
.LBB0_42:
	bl	__cxa_end_cleanup
.LBB0_43:
	bl	_ZdlPv
	bl	__cxa_end_cleanup
.LBB0_44:
.Ltmp15:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.45:
.LCPI0_0:
	.long	.Lconstinit-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.25-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.26-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.24-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.8-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.24-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.7-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.10-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.24-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.9-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.12-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.24-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.11-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.1-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.24-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.13-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.14-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.15-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.16-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.20-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.21-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.18-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.19-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.17-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.22-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.23-(.LPC0_26+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table0:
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
	.uleb128 .Ltmp1-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp3-.Ltmp1                  @   Call between .Ltmp1 and .Ltmp3
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp4-.Ltmp3                  @   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           @     jumps to .Ltmp5
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           @ >> Call Site 5 <<
	.uleb128 .Ltmp6-.Ltmp4                  @   Call between .Ltmp4 and .Ltmp6
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           @ >> Call Site 6 <<
	.uleb128 .Ltmp7-.Ltmp6                  @   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           @     jumps to .Ltmp8
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp7-.Lfunc_begin0           @ >> Call Site 7 <<
	.uleb128 .Ltmp9-.Ltmp7                  @   Call between .Ltmp7 and .Ltmp9
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           @ >> Call Site 8 <<
	.uleb128 .Ltmp12-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp12
	.uleb128 .Ltmp15-.Lfunc_begin0          @     jumps to .Ltmp15
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Lfunc_end0-.Ltmp12            @   Call between .Ltmp12 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.byte	0                               @ >> Action Record 1 <<
                                        @   Cleanup
	.byte	0                               @   No further actions
	.byte	1                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 1
	.byte	125                             @   Continue to action 1
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTISt13runtime_error(target2)  @ TypeInfo 1
.Lttbase0:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
	.type	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE,%function
	.code	32                              @ @_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#276
	sub	sp, sp, #276
	mov	r10, r3
	mov	r6, r2
	mov	r4, r0
	bl	strlen
	mov	r1, r4
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	add	r8, sp, #32
	mov	r11, r0
	mov	r1, r11
	mov	r2, r6
	mov	r0, r8
	mov	r3, r10
	bl	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIxSt5ratioILx1ELx1EEEEEE
	ldr	r0, .LCPI1_0
	mov	r3, r10
	ldr	r1, .LCPI1_1
	ldr	r2, [sp, #32]
.LPC1_0:
	add	r0, pc, r0
.LPC1_1:
	add	r1, pc, r1
	cmp	r2, #2
	moveq	r1, r0
	ldr	r0, .LCPI1_2
	cmp	r2, #0
	mov	r2, r6
.LPC1_2:
	add	r0, pc, r0
	movne	r0, r1
	mov	r1, r4
	str	r0, [sp]
	ldr	r0, .LCPI1_3
.LPC1_3:
	add	r0, pc, r0
	bl	printf
	add	r4, sp, #48
	ldr	r5, [sp, #72]
	ldr	r7, [sp, #64]
	ldm	r4, {r0, r1, r4}
	str	r5, [sp, #16]
	stm	sp, {r0, r1, r4, r7}
	ldr	r2, [sp, #40]
	ldr	r3, [sp, #44]
	ldr	r0, .LCPI1_4
	ldr	r1, .LCPI1_5
.LPC1_4:
	add	r0, pc, r0
.LPC1_5:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #32]
	cmp	r0, #0
	beq	.LBB1_2
@ %bb.1:
	add	r0, r8, #64
	add	r1, r8, #72
	add	r2, r8, #80
	add	r3, r8, #88
	ldrd	r4, r5, [r0]
	ldrd	r0, r1, [r1]
	ldr	r2, [r2]
	ldr	r3, [r3]
	ldr	r7, [sp, #128]
	stm	sp, {r0, r1, r2, r3, r7}
	mov	r2, r4
	mov	r3, r5
	ldr	r0, .LCPI1_6
	ldr	r1, .LCPI1_7
.LPC1_6:
	add	r0, pc, r0
.LPC1_7:
	add	r1, pc, r1
	bl	printf
.LBB1_2:
.Ltmp16:
	add	r4, sp, #152
	mov	r1, r11
	mov	r2, r6
	mov	r3, r10
	mov	r0, r4
	bl	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIxSt5ratioILx1ELx1EEEEEE
.Ltmp17:
@ %bb.3:
	add	r5, sp, #152
	ldr	r0, [sp, #152]
	add	r9, r5, #16
	add	r8, r5, #24
	cmp	r0, #1
	bne	.LBB1_5
@ %bb.4:
	ldr	r7, [r9]
	ldr	r0, [r9, #4]
	b	.LBB1_6
.LBB1_5:
	ldrd	r0, r1, [r8]
	subs	r7, r6, r0
	sbc	r0, r10, r1
.LBB1_6:
	str	r0, [sp, #28]                   @ 4-byte Spill
	add	r1, r4, #104
	ldr	r0, [sp, #248]
	cmp	r0, r1
	beq	.LBB1_8
@ %bb.7:
	bl	_ZdlPv
.LBB1_8:
	ldr	r0, [sp, #192]
	add	r1, r4, #48
	cmp	r0, r1
	beq	.LBB1_10
@ %bb.9:
	bl	_ZdlPv
.LBB1_10:
.Ltmp19:
	add	r4, sp, #152
	mov	r1, r11
	mov	r2, r6
	mov	r3, r10
	mov	r0, r4
	bl	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIxSt5ratioILx1ELx1EEEEEE
.Ltmp20:
@ %bb.11:
	ldr	r0, [sp, #152]
	mov	r11, r7
	cmp	r0, #2
	beq	.LBB1_14
@ %bb.12:
	cmp	r0, #1
	bne	.LBB1_15
@ %bb.13:
	ldrd	r6, r7, [r9]
	b	.LBB1_17
.LBB1_14:
	add	r0, r5, #80
	ldrd	r0, r1, [r0]
	b	.LBB1_16
.LBB1_15:
	ldrd	r0, r1, [r8]
.LBB1_16:
	subs	r6, r6, r0
	sbc	r7, r10, r1
.LBB1_17:
	ldr	r0, [sp, #248]
	add	r1, r4, #104
	add	r5, sp, #32
	cmp	r0, r1
	beq	.LBB1_19
@ %bb.18:
	bl	_ZdlPv
.LBB1_19:
	ldr	r0, [sp, #192]
	add	r1, r4, #48
	cmp	r0, r1
	beq	.LBB1_21
@ %bb.20:
	bl	_ZdlPv
.LBB1_21:
	strd	r6, r7, [sp]
	mov	r2, r11
	ldr	r0, .LCPI1_8
	ldr	r3, [sp, #28]                   @ 4-byte Reload
.LPC1_8:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #128]
	add	r1, r5, #104
	cmp	r0, r1
	beq	.LBB1_23
@ %bb.22:
	bl	_ZdlPv
.LBB1_23:
	ldr	r0, [sp, #72]
	add	r1, r5, #48
	cmp	r0, r1
	beq	.LBB1_25
@ %bb.24:
	bl	_ZdlPv
.LBB1_25:
	add	sp, sp, #276
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_26:
.Ltmp21:
	b	.LBB1_28
.LBB1_27:
.Ltmp18:
.LBB1_28:
	add	r0, sp, #32
	bl	_ZNSt6chrono10local_infoD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.29:
.LCPI1_0:
	.long	.L.str.29-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.30-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.28-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.27-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.24-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.31-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.24-(.LPC1_6+8)
.LCPI1_7:
	.long	.L.str.32-(.LPC1_7+8)
.LCPI1_8:
	.long	.L.str.33-(.LPC1_8+8)
.Lfunc_end1:
	.size	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE, .Lfunc_end1-_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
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
	.uleb128 .Ltmp16-.Lfunc_begin1          @   Call between .Lfunc_begin1 and .Ltmp16
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp16-.Lfunc_begin1          @ >> Call Site 2 <<
	.uleb128 .Ltmp17-.Ltmp16                @   Call between .Ltmp16 and .Ltmp17
	.uleb128 .Ltmp18-.Lfunc_begin1          @     jumps to .Ltmp18
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp19-.Lfunc_begin1          @ >> Call Site 3 <<
	.uleb128 .Ltmp20-.Ltmp19                @   Call between .Ltmp19 and .Ltmp20
	.uleb128 .Ltmp21-.Lfunc_begin1          @     jumps to .Ltmp21
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin1          @ >> Call Site 4 <<
	.uleb128 .Lfunc_end1-.Ltmp20            @   Call between .Ltmp20 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6chrono10local_infoD2Ev,"axG",%progbits,_ZNSt6chrono10local_infoD2Ev,comdat
	.weak	_ZNSt6chrono10local_infoD2Ev    @ -- Begin function _ZNSt6chrono10local_infoD2Ev
	.p2align	2
	.type	_ZNSt6chrono10local_infoD2Ev,%function
	.code	32                              @ @_ZNSt6chrono10local_infoD2Ev
_ZNSt6chrono10local_infoD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #96]
	add	r1, r4, #104
	cmp	r0, r1
	beq	.LBB2_2
@ %bb.1:
	bl	_ZdlPv
.LBB2_2:
	ldr	r0, [r4, #40]
	add	r1, r4, #48
	cmp	r0, r1
	beq	.LBB2_4
@ %bb.3:
	bl	_ZdlPv
.LBB2_4:
	mov	r0, r4
	pop	{r4, pc}
.Lfunc_end2:
	.size	_ZNSt6chrono10local_infoD2Ev, .Lfunc_end2-_ZNSt6chrono10local_infoD2Ev
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"America/New_York"
	.size	.L.str, 17

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"Europe/London"
	.size	.L.str.1, 14

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"Asia/Kolkata"
	.size	.L.str.2, 13

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"Australia/Lord_Howe"
	.size	.L.str.3, 20

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"Etc/UTC"
	.size	.L.str.4, 8

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"Asia/Ho_Chi_Minh"
	.size	.L.str.5, 17

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"US/Pacific"
	.size	.L.str.6, 11

	.type	.Lconstinit,%object             @ @constinit
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.Lconstinit:
	.long	.L.str
	.long	.L.str.1
	.long	.L.str.2
	.long	.L.str.3
	.long	.L.str.4
	.long	.L.str.5
	.long	.L.str.6
	.size	.Lconstinit, 28

	.type	.L.str.7,%object                @ @.str.7
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.7:
	.asciz	"Accra 1914"
	.size	.L.str.7, 11

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"Africa/Accra"
	.size	.L.str.8, 13

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"Adak 1983"
	.size	.L.str.9, 10

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"America/Adak"
	.size	.L.str.10, 13

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"Buenos Aires 1999"
	.size	.L.str.11, 18

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"America/Argentina/Buenos_Aires"
	.size	.L.str.12, 31

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"London 1850"
	.size	.L.str.13, 12

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"Europe/Paris"
	.size	.L.str.14, 13

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"Mars/Olympus"
	.size	.L.str.15, 13

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"%d leap seconds, the last on %lld\n"
	.size	.L.str.16, 35

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"%s, %s\n"
	.size	.L.str.17, 8

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"many zones"
	.size	.L.str.18, 11

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"few zones"
	.size	.L.str.19, 10

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"one list"
	.size	.L.str.20, 9

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"two lists"
	.size	.L.str.21, 10

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"Asia/Tokyo"
	.size	.L.str.22, 11

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"Tokyo %lld\n"
	.size	.L.str.23, 12

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"%s: %lld to %lld, %d s, saving %d min, %s\n"
	.size	.L.str.24, 43

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.25, 50

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"basic_string::_M_create"
	.size	.L.str.26, 24

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"%s %lld is %s\n"
	.size	.L.str.27, 15

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"unique"
	.size	.L.str.28, 7

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"ambiguous"
	.size	.L.str.29, 10

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"skipped"
	.size	.L.str.30, 8

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	" first"
	.size	.L.str.31, 7

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	" second"
	.size	.L.str.32, 8

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	" earliest %lld, latest %lld\n"
	.size	.L.str.33, 29

	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZTISt13runtime_error
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
