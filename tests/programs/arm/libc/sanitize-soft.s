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
	.file	"sanitize.c"
	.globl	takes                           @ -- Begin function takes
	.p2align	2
	.type	takes,%function
	.long	3238382334                      @ 0xc105cafe
	.long	1116732398                      @ 0x428ffbee
	.code	32                              @ @takes
takes:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r5, .LCPI0_0
	mov	r1, lr
	mov	r4, lr
.LPC0_0:
	add	r5, pc, r5
	mov	r0, r5
	bl	__cyg_profile_func_enter
	mov	r0, r5
	mov	r1, r4
	bl	__cyg_profile_func_exit
	mov	r0, #1
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	takes-(.LPC0_0+8)
.Lfunc_end0:
	.size	takes, .Lfunc_end0-takes
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	gives                           @ -- Begin function gives
	.p2align	2
	.type	gives,%function
	.long	3238382334                      @ 0xc105cafe
	.long	3703869658                      @ 0xdcc490da
	.code	32                              @ @gives
gives:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, .LCPI1_0
	mov	r1, lr
	mov	r5, lr
.LPC1_0:
	add	r0, pc, r0
	bl	__cyg_profile_func_enter
	cmp	r4, #0
	beq	.LBB1_2
.LBB1_1:
	ldr	r0, .LCPI1_3
	mov	r1, r5
.LPC1_3:
	add	r0, pc, r0
	bl	__cyg_profile_func_exit
	mov	r0, r4
	pop	{r4, r5, r11, pc}
.LBB1_2:
	ldr	r0, .LCPI1_1
	ldr	r1, .LCPI1_2
.LPC1_1:
	add	r0, pc, r0
.LPC1_2:
	add	r1, pc, r1
	bl	__ubsan_handle_nonnull_return_v1
	b	.LBB1_1
	.p2align	2
@ %bb.3:
.LCPI1_0:
	.long	gives-(.LPC1_0+8)
.LCPI1_1:
	.long	.L__unnamed_1-(.LPC1_1+8)
.LCPI1_2:
	.long	.L__unnamed_2-(.LPC1_2+8)
.LCPI1_3:
	.long	gives-(.LPC1_3+8)
.Lfunc_end1:
	.size	gives, .Lfunc_end1-gives
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	beyond                          @ -- Begin function beyond
	.p2align	2
	.type	beyond,%function
	.long	3238382334                      @ 0xc105cafe
	.long	2306562238                      @ 0x897b58be
	.code	32                              @ @beyond
beyond:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, .LCPI2_0
	mov	r1, lr
	mov	r4, lr
.LPC2_0:
	add	r0, pc, r0
	bl	__cyg_profile_func_enter
	cmp	r5, #4
	bhs	.LBB2_5
.LBB2_1:
	ldr	r6, .LCPI2_2
	mov	r0, #0
.LPC2_2:
	add	r6, pc, r6
	adds	r2, r6, r5, lsl #2
	adc	r1, r0, #0
	cmp	r2, r6
	movwhs	r0, #1
	lsls	r3, r5, #2
	movmi	r0, r1
	cmp	r2, #0
	beq	.LBB2_6
@ %bb.2:
	add	r1, r5, #536870912
	cmn	r1, #-1073741823
	bhi	.LBB2_6
@ %bb.3:
	cmp	r0, #0
	beq	.LBB2_6
.LBB2_4:
	ldr	r0, [r6, r5, lsl #2]
	ldr	r2, .LCPI2_5
.LPC2_5:
	add	r2, pc, r2
	asr	r1, r0, #31
	strd	r0, r1, [r2]
	mov	r1, r4
	ldr	r0, .LCPI2_6
.LPC2_6:
	add	r0, pc, r0
	pop	{r4, r5, r6, lr}
	b	__cyg_profile_func_exit
.LBB2_5:
	ldr	r0, .LCPI2_1
	mov	r1, r5
.LPC2_1:
	add	r0, pc, r0
	bl	__ubsan_handle_out_of_bounds
	b	.LBB2_1
.LBB2_6:
	ldr	r0, .LCPI2_3
	ldr	r1, .LCPI2_4
.LPC2_3:
	add	r0, pc, r0
.LPC2_4:
	add	r1, pc, r1
	bl	__ubsan_handle_pointer_overflow
	b	.LBB2_4
	.p2align	2
@ %bb.7:
.LCPI2_0:
	.long	beyond-(.LPC2_0+8)
.LCPI2_1:
	.long	.L__unnamed_3-(.LPC2_1+8)
.LCPI2_2:
	.long	numbers-(.LPC2_2+8)
.LCPI2_3:
	.long	.L__unnamed_4-(.LPC2_3+8)
.LCPI2_4:
	.long	numbers-(.LPC2_4+8)
.LCPI2_5:
	.long	result-(.LPC2_5+8)
.LCPI2_6:
	.long	beyond-(.LPC2_6+8)
.Lfunc_end2:
	.size	beyond, .Lfunc_end2-beyond
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.long	3238382334                      @ 0xc105cafe
	.long	901845932                       @ 0x35c113ac
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.setfp	r11, sp, #28
	add	r11, sp, #28
	.pad	#340
	sub	sp, sp, #340
	ldr	r0, .LCPI3_0
	mov	r1, lr
	mov	r10, lr
.LPC3_0:
	add	r0, pc, r0
	bl	__cyg_profile_func_enter
	sub	r4, r11, #40
	mov	r0, r4
	bl	pipe
	cmn	r4, #4
	beq	.LBB3_69
@ %bb.1:
	ldr	r0, [r11, #-36]
	mov	r1, #2
	bl	dup2
.LBB3_2:
	ldr	r0, [r11, #-36]
	bl	close
	ldr	r9, .LCPI3_3
.LPC3_3:
	ldr	r9, [pc, r9]
	ldr	r1, .LCPI3_4
.LPC3_4:
	ldr	r1, [pc, r1]
	adds	r4, r1, #1
	bvs	.LBB3_70
.LBB3_3:
	ldr	r8, .LCPI3_6
	asr	r5, r4, #31
.LPC3_6:
	add	r8, pc, r8
	strd	r4, r5, [r8]
	ldr	r1, .LCPI3_7
.LPC3_7:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI3_8
.LPC3_8:
	ldr	r2, [pc, r2]
	smull	r4, r0, r1, r2
	cmp	r0, r4, asr #31
	bne	.LBB3_71
.LBB3_4:
	asr	r5, r4, #31
	strd	r4, r5, [r8]
	ldr	r1, .LCPI3_10
.LPC3_10:
	ldr	r1, [pc, r1]
	sub	r4, r1, #1
	cmp	r4, r1
	bvs	.LBB3_72
.LBB3_5:
	asr	r5, r4, #31
	mov	r0, #0
	strd	r4, r5, [r8]
	ldr	r1, .LCPI3_12
.LPC3_12:
	ldr	r1, [pc, r1]
	rsb	r4, r1, #0
	cmp	r0, r1
	bvs	.LBB3_73
.LBB3_6:
	asr	r5, r4, #31
	strd	r4, r5, [r8]
	ldr	r4, .LCPI3_14
.LPC3_14:
	ldr	r4, [pc, r4]
	cmp	r4, #31
	bhs	.LBB3_74
.LBB3_7:
	mov	r5, #1
	lsl	r0, r5, r4
	asr	r1, r0, #31
	strd	r0, r1, [r8]
	ldr	r4, .LCPI3_16
.LPC3_16:
	ldr	r4, [pc, r4]
	cmp	r4, #31
	bhs	.LBB3_75
.LBB3_8:
	lsl	r0, r5, r4
	asr	r1, r0, #31
	strd	r0, r1, [r8]
	ldr	r4, .LCPI3_18
.LPC3_18:
	ldr	r4, [pc, r4]
	cmp	r4, #536870912
	bhs	.LBB3_76
.LBB3_9:
	sbfx	r1, r4, #29, #1
	lsl	r0, r4, #2
	strd	r0, r1, [r8]
	ldr	r4, .LCPI3_20
.LPC3_20:
	ldr	r4, [pc, r4]
	cmp	r4, #1073741824
	bhs	.LBB3_77
.LBB3_10:
	sbfx	r1, r4, #30, #1
	lsl	r0, r4, #1
	strd	r0, r1, [r8]
	ldr	r0, .LCPI3_22
.LPC3_22:
	add	r0, pc, r0
	ldrd	r6, r7, [r0]
	ldr	r1, .LCPI3_23
.LPC3_23:
	ldr	r1, [pc, r1]
	add	r0, r1, #1073741824
	lsl	r4, r1, #1
	cmn	r0, #1
	ble	.LBB3_78
@ %bb.11:
	cmp	r4, #64
	bhs	.LBB3_79
.LBB3_12:
	rsb	r1, r4, #32
	lsr	r0, r6, r4
	subs	r2, r4, #32
	orr	r0, r0, r7, lsl r1
	lsrpl	r0, r7, r2
	lsr	r1, r7, r4
	movwpl	r1, #0
	strd	r0, r1, [r8]
	ldr	r0, .LCPI3_26
.LPC3_26:
	add	r0, pc, r0
	ldrd	r0, r1, [r0]
	subs	r4, r0, #1
	sbc	r5, r1, #0
	eor	r2, r1, r5
	and	r2, r1, r2
	cmn	r2, #1
	ble	.LBB3_80
.LBB3_13:
	strd	r4, r5, [r8]
	ldr	r0, .LCPI3_28
.LPC3_28:
	ldr	r0, [pc, r0]
	bl	beyond
	ldr	r0, .LCPI3_29
.LPC3_29:
	ldr	r0, [pc, r0]
	bl	beyond
	ldr	r1, .LCPI3_30
.LPC3_30:
	ldr	r1, [pc, r1]
	sub	r5, r1, #5
	cmp	r5, r1
	bvs	.LBB3_81
@ %bb.14:
	adds	r4, r5, #1
	bvs	.LBB3_82
.LBB3_15:
	cmp	r4, #1
	blt	.LBB3_83
.LBB3_16:
	mov	r0, #7
	str	sp, [r11, #-364]                @ 4-byte Spill
	add	r0, r0, r4, lsl #2
	bic	r0, r0, #7
	sub	r5, sp, r0
	mov	sp, r5
.LBB3_17:
	mov	r0, #1
	str	r0, [r5]
	ldr	r1, .LCPI3_35
.LPC3_35:
	ldr	r1, [pc, r1]
	sub	r4, r1, #6
	cmp	r4, r1
	bvs	.LBB3_85
@ %bb.18:
	cmn	r4, #1
	bgt	.LBB3_21
.LBB3_19:
	ldr	r1, .LCPI3_37
.LPC3_37:
	ldr	r1, [pc, r1]
	sub	r4, r1, #5
	cmp	r4, r1
	bvs	.LBB3_89
@ %bb.20:
	cmp	r4, #0
	ble	.LBB3_90
.LBB3_21:
	ldr	r0, .LCPI3_40
	mov	r1, #2
.LPC3_40:
	add	r0, pc, r0
	strb	r1, [r0]
	ldr	r0, .LCPI3_41
.LPC3_41:
	add	r0, pc, r0
	bl	__ubsan_handle_load_invalid_value
	mov	r0, #0
	movw	r3, #0
	mov	r1, r0
	movt	r3, #49632
	strd	r0, r1, [r8]
	mov	r2, #2097152
	ldr	r0, .LCPI3_42
.LPC3_42:
	add	r0, pc, r0
	ldrd	r4, r5, [r0]
	mov	r1, r5
	mov	r0, r4
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	beq	.LBB3_87
@ %bb.22:
	movw	r3, #0
	mov	r0, r4
	movt	r3, #16864
	mov	r1, r5
	mov	r2, #0
	bl	__aeabi_dcmplt
	cmp	r0, #0
	beq	.LBB3_87
.LBB3_23:
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2iz
                                        @ kill: def $r0 killed $r0 def $r0_r1
	movw	r3, #0
	mov	r2, #1
	asr	r1, r0, #31
	movt	r3, #50144
	strd	r0, r1, [r8]
	ldr	r0, .LCPI3_44
.LPC3_44:
	add	r0, pc, r0
	ldrd	r4, r5, [r0]
	mov	r1, r5
	mov	r0, r4
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	beq	.LBB3_88
@ %bb.24:
	movw	r3, #0
	mov	r0, r4
	movt	r3, #17376
	mov	r1, r5
	mov	r2, #0
	bl	__aeabi_dcmplt
	cmp	r0, #0
	beq	.LBB3_88
.LBB3_25:
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2lz
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
	cmp	r9, #0
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [r8]
	beq	.LBB3_86
@ %bb.26:
	ldr	r4, .LCPI3_51
	mov	r1, r10
.LPC3_51:
	add	r4, pc, r4
	mov	r0, r4
	bl	__cyg_profile_func_enter
	mov	r0, r4
	mov	r1, r10
	bl	__cyg_profile_func_exit
	mov	r1, #0
	mov	r0, #1
	strd	r0, r1, [r8]
	mov	r1, r10
	ldr	r0, .LCPI3_52
.LPC3_52:
	add	r0, pc, r0
	bl	__cyg_profile_func_enter
.LBB3_27:
	ldr	r0, .LCPI3_53
	mov	r1, r10
	str	r10, [r11, #-360]               @ 4-byte Spill
.LPC3_53:
	add	r0, pc, r0
	bl	__cyg_profile_func_exit
	mov	r5, #0
	mov	r1, #2
	mov	r4, #1
	mov	r0, r4
	strd	r4, r5, [r8]
	bl	dup2
	ldr	r0, [r11, #-40]
	sub	lr, r11, #256
	sub	r1, r11, #81
	mov	r2, r4
	strd	r4, r5, [lr, #-96]              @ 8-byte Spill
	bl	read
	cmp	r0, #1
	bne	.LBB3_68
@ %bb.28:
	sub	lr, r11, #256
	sub	r5, r11, #81
	sub	r6, lr, #81
	ldrd	r0, r1, [lr, #-96]              @ 8-byte Reload
	mov	r9, r1
	mov	r10, r1
	mov	r4, r0
	b	.LBB3_31
.LBB3_29:                               @   in Loop: Header=BB3_31 Depth=1
	mov	r9, #0
	mov	r4, #1
.LBB3_30:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, [r11, #-40]
	mov	r1, r5
	mov	r2, #1
	bl	read
	cmp	r0, #1
	bne	.LBB3_68
.LBB3_31:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r7, [r11, #-81]
	cmp	r7, #10
	bne	.LBB3_36
@ %bb.32:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r9, #256
	bhs	.LBB3_55
.LBB3_33:                               @   in Loop: Header=BB3_31 Depth=1
	sub	lr, r11, #256
	adds	r2, r9, r6
	ldrd	r0, r1, [lr, #-96]              @ 8-byte Reload
	adc	r1, r1, #0
	cmp	r2, r6
	mov	r0, #0
	movwhs	r0, #1
	cmp	r9, #0
	movmi	r0, r1
	cmp	r2, #0
	cmpne	r0, #0
	beq	.LBB3_56
.LBB3_34:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r9, #0
	mov	r10, #0
	cmpne	r4, #0
	strb	r10, [r6, r9]
	beq	.LBB3_29
@ %bb.35:                               @   in Loop: Header=BB3_31 Depth=1
	mov	r0, r6
	bl	puts
	b	.LBB3_29
.LBB3_36:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r10, #0
	bmi	.LBB3_30
@ %bb.37:                               @   in Loop: Header=BB3_31 Depth=1
	str	r4, [r11, #-356]                @ 4-byte Spill
	mov	r8, r5
	ldr	r5, .LCPI3_56
.LPC3_56:
	add	r5, pc, r5
	adds	r4, r10, r5
	bhs	.LBB3_57
.LBB3_38:                               @   in Loop: Header=BB3_31 Depth=1
	mov	r0, r5
	ldrb	r5, [r5, r10]
	cmp	r5, #0
	beq	.LBB3_43
@ %bb.39:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r4, r0
	blo	.LBB3_58
@ %bb.40:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r7, r5
	bne	.LBB3_59
.LBB3_41:                               @   in Loop: Header=BB3_31 Depth=1
	adds	r4, r10, #1
	mov	r5, r8
	bvs	.LBB3_61
@ %bb.42:                               @   in Loop: Header=BB3_31 Depth=1
	mov	r10, r4
	b	.LBB3_60
.LBB3_43:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r4, [r11, #-356]                @ 4-byte Reload
	mov	r5, r8
	cmp	r4, #0
	beq	.LBB3_49
@ %bb.44:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r7, #120
	bne	.LBB3_49
@ %bb.45:                               @   in Loop: Header=BB3_31 Depth=1
	sub	r8, r9, #1
	cmp	r8, r9
	bvs	.LBB3_65
@ %bb.46:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r8, #256
	bhs	.LBB3_66
.LBB3_47:                               @   in Loop: Header=BB3_31 Depth=1
	sub	lr, r11, #256
	adds	r2, r8, r6
	mov	r3, r6
	ldrd	r0, r1, [lr, #-96]              @ 8-byte Reload
	adc	r1, r1, #0
	cmp	r2, r6
	mov	r0, #0
	movwhs	r0, #1
	cmp	r8, #0
	movmi	r0, r1
	cmp	r2, #0
	cmpne	r0, #0
	beq	.LBB3_67
.LBB3_48:                               @   in Loop: Header=BB3_31 Depth=1
	ldrb	r0, [r6, r8]
	subs	r4, r0, #48
	movwne	r4, #1
	b	.LBB3_51
.LBB3_49:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r4, #0
	movwne	r4, #1
	cmp	r7, #39
	bne	.LBB3_51
@ %bb.50:                               @   in Loop: Header=BB3_31 Depth=1
	mvn	r10, #0
	b	.LBB3_30
.LBB3_51:                               @   in Loop: Header=BB3_31 Depth=1
	mov	r8, r4
	adds	r4, r9, #1
	bvs	.LBB3_62
@ %bb.52:                               @   in Loop: Header=BB3_31 Depth=1
	cmp	r9, #256
	bhs	.LBB3_63
.LBB3_53:                               @   in Loop: Header=BB3_31 Depth=1
	sub	lr, r11, #256
	adds	r2, r9, r6
	ldrd	r0, r1, [lr, #-96]              @ 8-byte Reload
	adc	r1, r1, #0
	cmp	r2, r6
	mov	r0, #0
	movwhs	r0, #1
	cmp	r9, #0
	movmi	r0, r1
	cmp	r2, #0
	cmpne	r0, #0
	beq	.LBB3_64
.LBB3_54:                               @   in Loop: Header=BB3_31 Depth=1
	strb	r7, [r6, r9]
	mov	r9, r4
	mov	r4, r8
	b	.LBB3_30
.LBB3_55:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_54
	mov	r1, r9
.LPC3_54:
	add	r0, pc, r0
	bl	__ubsan_handle_out_of_bounds
	b	.LBB3_33
.LBB3_56:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_55
	mov	r1, r6
.LPC3_55:
	add	r0, pc, r0
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_34
.LBB3_57:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_57
	mov	r1, r5
	mov	r2, r4
.LPC3_57:
	add	r0, pc, r0
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_38
.LBB3_58:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_64
	mov	r2, r4
	ldr	r1, .LCPI3_65
.LPC3_64:
	add	r0, pc, r0
.LPC3_65:
	add	r1, pc, r1
	bl	__ubsan_handle_pointer_overflow
	cmp	r7, r5
	beq	.LBB3_41
.LBB3_59:                               @   in Loop: Header=BB3_31 Depth=1
	sub	r0, r7, #58
	mov	r5, r8
	clz	r0, r0
	lsr	r10, r0, #5
.LBB3_60:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r4, [r11, #-356]                @ 4-byte Reload
	b	.LBB3_30
.LBB3_61:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_66
	mov	r1, r10
	mov	r2, #1
.LPC3_66:
	add	r0, pc, r0
	bl	__ubsan_handle_add_overflow
	mov	r10, r4
	b	.LBB3_60
.LBB3_62:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_61
	mov	r1, r9
	mov	r2, #1
.LPC3_61:
	add	r0, pc, r0
	bl	__ubsan_handle_add_overflow
.LBB3_63:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_62
	mov	r1, r9
.LPC3_62:
	add	r0, pc, r0
	bl	__ubsan_handle_out_of_bounds
	b	.LBB3_53
.LBB3_64:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_63
	mov	r1, r6
.LPC3_63:
	add	r0, pc, r0
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_54
.LBB3_65:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_58
	mov	r1, r9
	mov	r2, #1
.LPC3_58:
	add	r0, pc, r0
	bl	__ubsan_handle_sub_overflow
	cmp	r8, #256
	blo	.LBB3_47
.LBB3_66:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_59
	mov	r1, r8
.LPC3_59:
	add	r0, pc, r0
	bl	__ubsan_handle_out_of_bounds
	b	.LBB3_47
.LBB3_67:                               @   in Loop: Header=BB3_31 Depth=1
	ldr	r0, .LCPI3_60
	mov	r1, r6
.LPC3_60:
	add	r0, pc, r0
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_48
.LBB3_68:
	ldr	sp, [r11, #-364]                @ 4-byte Reload
	ldr	r0, .LCPI3_67
	ldr	r1, [r11, #-360]                @ 4-byte Reload
.LPC3_67:
	add	r0, pc, r0
	bl	__cyg_profile_func_exit
	mov	r0, #0
	sub	sp, r11, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB3_69:
	ldr	r0, .LCPI3_1
	mvn	r1, #3
	mov	r2, #0
.LPC3_1:
	add	r0, pc, r0
	bl	__ubsan_handle_pointer_overflow
	ldr	r0, [r11, #-36]
	mov	r1, #2
	bl	dup2
	ldr	r0, .LCPI3_2
	mvn	r1, #3
	mov	r2, #0
.LPC3_2:
	add	r0, pc, r0
	bl	__ubsan_handle_pointer_overflow
	b	.LBB3_2
.LBB3_70:
	ldr	r0, .LCPI3_5
	mov	r2, #1
.LPC3_5:
	add	r0, pc, r0
	bl	__ubsan_handle_add_overflow
	b	.LBB3_3
.LBB3_71:
	ldr	r0, .LCPI3_9
.LPC3_9:
	add	r0, pc, r0
	bl	__ubsan_handle_mul_overflow
	b	.LBB3_4
.LBB3_72:
	ldr	r0, .LCPI3_11
	mov	r2, #1
.LPC3_11:
	add	r0, pc, r0
	bl	__ubsan_handle_sub_overflow
	b	.LBB3_5
.LBB3_73:
	ldr	r0, .LCPI3_13
.LPC3_13:
	add	r0, pc, r0
	bl	__ubsan_handle_negate_overflow
	b	.LBB3_6
.LBB3_74:
	ldr	r0, .LCPI3_15
	mov	r1, #1
	mov	r2, r4
.LPC3_15:
	add	r0, pc, r0
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_7
.LBB3_75:
	ldr	r0, .LCPI3_17
	mov	r1, #1
	mov	r2, r4
.LPC3_17:
	add	r0, pc, r0
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_8
.LBB3_76:
	ldr	r0, .LCPI3_19
	mov	r1, r4
	mov	r2, #2
.LPC3_19:
	add	r0, pc, r0
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_9
.LBB3_77:
	ldr	r0, .LCPI3_21
	mov	r1, r4
	mov	r2, #1
.LPC3_21:
	add	r0, pc, r0
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_10
.LBB3_78:
	ldr	r0, .LCPI3_24
	mov	r2, #2
.LPC3_24:
	add	r0, pc, r0
	bl	__ubsan_handle_mul_overflow
	cmp	r4, #64
	blo	.LBB3_12
.LBB3_79:
	str	r6, [r11, #-48]
	sub	r1, r11, #48
	str	r7, [r11, #-44]
	mov	r2, r4
	ldr	r0, .LCPI3_25
.LPC3_25:
	add	r0, pc, r0
	bl	__ubsan_handle_shift_out_of_bounds
	b	.LBB3_12
.LBB3_80:
	mov	r2, #0
	str	r1, [r11, #-52]
	str	r2, [r11, #-60]
	mov	r2, #1
	str	r2, [r11, #-64]
	sub	r1, r11, #56
	str	r0, [r11, #-56]
	sub	r2, r11, #64
	ldr	r0, .LCPI3_27
.LPC3_27:
	add	r0, pc, r0
	bl	__ubsan_handle_sub_overflow
	b	.LBB3_13
.LBB3_81:
	ldr	r0, .LCPI3_31
	mov	r2, #5
.LPC3_31:
	add	r0, pc, r0
	bl	__ubsan_handle_sub_overflow
	adds	r4, r5, #1
	bvc	.LBB3_15
.LBB3_82:
	ldr	r0, .LCPI3_32
	mov	r1, r5
	mov	r2, #1
.LPC3_32:
	add	r0, pc, r0
	bl	__ubsan_handle_add_overflow
	cmp	r4, #1
	bge	.LBB3_16
.LBB3_83:
	ldr	r0, .LCPI3_33
	mov	r1, r4
.LPC3_33:
	add	r0, pc, r0
	bl	__ubsan_handle_vla_bound_not_positive
	mov	r0, #7
	str	sp, [r11, #-364]                @ 4-byte Spill
	add	r0, r0, r4, lsl #2
	bic	r0, r0, #7
	sub	r5, sp, r0
	mov	sp, r5
	cmp	r4, #0
	bne	.LBB3_17
@ %bb.84:
	ldr	r0, .LCPI3_34
	mov	r1, #0
.LPC3_34:
	add	r0, pc, r0
	bl	__ubsan_handle_out_of_bounds
	b	.LBB3_17
.LBB3_85:
	ldr	r0, .LCPI3_36
	mov	r2, #6
.LPC3_36:
	add	r0, pc, r0
	bl	__ubsan_handle_sub_overflow
	cmn	r4, #1
	bgt	.LBB3_21
	b	.LBB3_19
.LBB3_86:
	ldr	r0, .LCPI3_46
.LPC3_46:
	add	r0, pc, r0
	bl	__ubsan_handle_nonnull_arg
	ldr	r4, .LCPI3_47
	mov	r1, r10
.LPC3_47:
	add	r4, pc, r4
	mov	r0, r4
	bl	__cyg_profile_func_enter
	mov	r0, r4
	mov	r1, r10
	bl	__cyg_profile_func_exit
	mov	r1, #0
	mov	r0, #1
	strd	r0, r1, [r8]
	mov	r1, r10
	ldr	r0, .LCPI3_48
.LPC3_48:
	add	r0, pc, r0
	bl	__cyg_profile_func_enter
	ldr	r0, .LCPI3_49
	ldr	r1, .LCPI3_50
.LPC3_49:
	add	r0, pc, r0
.LPC3_50:
	add	r1, pc, r1
	bl	__ubsan_handle_nonnull_return_v1
	b	.LBB3_27
.LBB3_87:
	str	r4, [r11, #-72]
	sub	r1, r11, #72
	str	r5, [r11, #-68]
	ldr	r0, .LCPI3_43
.LPC3_43:
	add	r0, pc, r0
	bl	__ubsan_handle_float_cast_overflow
	b	.LBB3_23
.LBB3_88:
	str	r4, [r11, #-80]
	sub	r1, r11, #80
	str	r5, [r11, #-76]
	ldr	r0, .LCPI3_45
.LPC3_45:
	add	r0, pc, r0
	bl	__ubsan_handle_float_cast_overflow
	b	.LBB3_25
.LBB3_89:
	ldr	r0, .LCPI3_38
	mov	r2, #5
.LPC3_38:
	add	r0, pc, r0
	bl	__ubsan_handle_sub_overflow
	cmp	r4, #0
	bgt	.LBB3_21
.LBB3_90:
	ldr	r0, .LCPI3_39
	mov	r1, r4
.LPC3_39:
	add	r0, pc, r0
	bl	__ubsan_handle_vla_bound_not_positive
	b	.LBB3_21
	.p2align	2
@ %bb.91:
.LCPI3_0:
	.long	main-(.LPC3_0+8)
.LCPI3_1:
	.long	.L__unnamed_5-(.LPC3_1+8)
.LCPI3_2:
	.long	.L__unnamed_6-(.LPC3_2+8)
.LCPI3_3:
	.long	zero-(.LPC3_3+8)
.LCPI3_4:
	.long	most-(.LPC3_4+8)
.LCPI3_5:
	.long	.L__unnamed_7-(.LPC3_5+8)
.LCPI3_6:
	.long	result-(.LPC3_6+8)
.LCPI3_7:
	.long	minus-(.LPC3_7+8)
.LCPI3_8:
	.long	most-(.LPC3_8+8)
.LCPI3_9:
	.long	.L__unnamed_8-(.LPC3_9+8)
.LCPI3_10:
	.long	least-(.LPC3_10+8)
.LCPI3_11:
	.long	.L__unnamed_9-(.LPC3_11+8)
.LCPI3_12:
	.long	least-(.LPC3_12+8)
.LCPI3_13:
	.long	.L__unnamed_10-(.LPC3_13+8)
.LCPI3_14:
	.long	forty-(.LPC3_14+8)
.LCPI3_15:
	.long	.L__unnamed_11-(.LPC3_15+8)
.LCPI3_16:
	.long	minus-(.LPC3_16+8)
.LCPI3_17:
	.long	.L__unnamed_12-(.LPC3_17+8)
.LCPI3_18:
	.long	minus-(.LPC3_18+8)
.LCPI3_19:
	.long	.L__unnamed_13-(.LPC3_19+8)
.LCPI3_20:
	.long	most-(.LPC3_20+8)
.LCPI3_21:
	.long	.L__unnamed_14-(.LPC3_21+8)
.LCPI3_22:
	.long	wide-(.LPC3_22+8)
.LCPI3_23:
	.long	forty-(.LPC3_23+8)
.LCPI3_24:
	.long	.L__unnamed_15-(.LPC3_24+8)
.LCPI3_25:
	.long	.L__unnamed_16-(.LPC3_25+8)
.LCPI3_26:
	.long	lowest-(.LPC3_26+8)
.LCPI3_27:
	.long	.L__unnamed_17-(.LPC3_27+8)
.LCPI3_28:
	.long	five-(.LPC3_28+8)
.LCPI3_29:
	.long	five-(.LPC3_29+8)
.LCPI3_30:
	.long	five-(.LPC3_30+8)
.LCPI3_31:
	.long	.L__unnamed_18-(.LPC3_31+8)
.LCPI3_32:
	.long	.L__unnamed_19-(.LPC3_32+8)
.LCPI3_33:
	.long	.L__unnamed_20-(.LPC3_33+8)
.LCPI3_34:
	.long	.L__unnamed_21-(.LPC3_34+8)
.LCPI3_35:
	.long	five-(.LPC3_35+8)
.LCPI3_36:
	.long	.L__unnamed_22-(.LPC3_36+8)
.LCPI3_37:
	.long	five-(.LPC3_37+8)
.LCPI3_38:
	.long	.L__unnamed_23-(.LPC3_38+8)
.LCPI3_39:
	.long	.L__unnamed_24-(.LPC3_39+8)
.LCPI3_40:
	.long	bytes-(.LPC3_40+8)
.LCPI3_41:
	.long	.L__unnamed_25-(.LPC3_41+8)
.LCPI3_42:
	.long	huge-(.LPC3_42+8)
.LCPI3_43:
	.long	.L__unnamed_26-(.LPC3_43+8)
.LCPI3_44:
	.long	odd-(.LPC3_44+8)
.LCPI3_45:
	.long	.L__unnamed_27-(.LPC3_45+8)
.LCPI3_46:
	.long	.L__unnamed_28-(.LPC3_46+8)
.LCPI3_47:
	.long	takes-(.LPC3_47+8)
.LCPI3_48:
	.long	gives-(.LPC3_48+8)
.LCPI3_49:
	.long	.L__unnamed_1-(.LPC3_49+8)
.LCPI3_50:
	.long	.L__unnamed_2-(.LPC3_50+8)
.LCPI3_51:
	.long	takes-(.LPC3_51+8)
.LCPI3_52:
	.long	gives-(.LPC3_52+8)
.LCPI3_53:
	.long	gives-(.LPC3_53+8)
.LCPI3_54:
	.long	.L__unnamed_29-(.LPC3_54+8)
.LCPI3_55:
	.long	.L__unnamed_30-(.LPC3_55+8)
.LCPI3_56:
	.long	.L.str-(.LPC3_56+8)
.LCPI3_57:
	.long	.L__unnamed_31-(.LPC3_57+8)
.LCPI3_58:
	.long	.L__unnamed_32-(.LPC3_58+8)
.LCPI3_59:
	.long	.L__unnamed_33-(.LPC3_59+8)
.LCPI3_60:
	.long	.L__unnamed_34-(.LPC3_60+8)
.LCPI3_61:
	.long	.L__unnamed_35-(.LPC3_61+8)
.LCPI3_62:
	.long	.L__unnamed_36-(.LPC3_62+8)
.LCPI3_63:
	.long	.L__unnamed_37-(.LPC3_63+8)
.LCPI3_64:
	.long	.L__unnamed_38-(.LPC3_64+8)
.LCPI3_65:
	.long	.L.str-(.LPC3_65+8)
.LCPI3_66:
	.long	.L__unnamed_39-(.LPC3_66+8)
.LCPI3_67:
	.long	main-(.LPC3_67+8)
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	most,%object                    @ @most
	.data
	.globl	most
	.p2align	2, 0x0
most:
	.long	2147483647                      @ 0x7fffffff
	.size	most, 4

	.type	least,%object                   @ @least
	.globl	least
	.p2align	2, 0x0
least:
	.long	2147483648                      @ 0x80000000
	.size	least, 4

	.type	forty,%object                   @ @forty
	.globl	forty
	.p2align	2, 0x0
forty:
	.long	40                              @ 0x28
	.size	forty, 4

	.type	minus,%object                   @ @minus
	.globl	minus
	.p2align	2, 0x0
minus:
	.long	4294967291                      @ 0xfffffffb
	.size	minus, 4

	.type	five,%object                    @ @five
	.globl	five
	.p2align	2, 0x0
five:
	.long	5                               @ 0x5
	.size	five, 4

	.type	lowest,%object                  @ @lowest
	.globl	lowest
	.p2align	3, 0x0
lowest:
	.long	0                               @ 0x8000000000000000
	.long	2147483648
	.size	lowest, 8

	.type	wide,%object                    @ @wide
	.globl	wide
	.p2align	3, 0x0
wide:
	.long	7                               @ 0x7
	.long	0
	.size	wide, 8

	.type	huge,%object                    @ @huge
	.globl	huge
	.p2align	3, 0x0
huge:
	.long	966823146                       @ double 1.0E+30
	.long	1177108057
	.size	huge, 8

	.type	odd,%object                     @ @odd
	.globl	odd
	.p2align	3, 0x0
odd:
	.long	2025163840                      @ double -2.5E+19
	.long	3287658269
	.size	odd, 8

	.type	numbers,%object                 @ @numbers
	.globl	numbers
	.p2align	2, 0x0
numbers:
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.long	4                               @ 0x4
	.size	numbers, 16

	.type	.L.src,%object                  @ @.src
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.src:
	.asciz	"sanitize.c"
	.size	.L.src, 11

	.type	.L__unnamed_2,%object           @ @0
	.data
	.p2align	2, 0x0
.L__unnamed_2:
	.long	.L.src
	.long	22                              @ 0x16
	.long	55                              @ 0x37
	.size	.L__unnamed_2, 12

	.type	.L__unnamed_1,%object           @ @1
	.p2align	2, 0x0
.L__unnamed_1:
	.long	.L.src
	.long	22                              @ 0x16
	.long	16                              @ 0x10
	.size	.L__unnamed_1, 12

	.type	.L__unnamed_40,%object          @ @2
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
.L__unnamed_40:
	.short	65535                           @ 0xffff
	.short	0                               @ 0x0
	.asciz	"'int[4]'"
	.zero	1
	.size	.L__unnamed_40, 14

	.type	.L__unnamed_41,%object          @ @3
	.p2align	2, 0x0
.L__unnamed_41:
	.short	0                               @ 0x0
	.short	11                              @ 0xb
	.asciz	"'int'"
	.size	.L__unnamed_41, 10

	.type	.L__unnamed_3,%object           @ @4
	.data
	.p2align	4, 0x0
.L__unnamed_3:
	.long	.L.src
	.long	24                              @ 0x18
	.long	58                              @ 0x3a
	.long	.L__unnamed_40
	.long	.L__unnamed_41
	.size	.L__unnamed_3, 20

	.type	.L__unnamed_4,%object           @ @5
	.p2align	2, 0x0
.L__unnamed_4:
	.long	.L.src
	.long	24                              @ 0x18
	.long	58                              @ 0x3a
	.size	.L__unnamed_4, 12

	.type	result,%object                  @ @result
	.bss
	.globl	result
	.p2align	3, 0x0
result:
	.long	0                               @ 0x0
	.long	0
	.size	result, 8

	.type	.L__unnamed_5,%object           @ @6
	.data
	.p2align	2, 0x0
.L__unnamed_5:
	.long	.L.src
	.long	30                              @ 0x1e
	.long	10                              @ 0xa
	.size	.L__unnamed_5, 12

	.type	.L__unnamed_6,%object           @ @7
	.p2align	2, 0x0
.L__unnamed_6:
	.long	.L.src
	.long	31                              @ 0x1f
	.long	11                              @ 0xb
	.size	.L__unnamed_6, 12

	.type	zero,%object                    @ @zero
	.bss
	.globl	zero
	.p2align	2, 0x0
zero:
	.long	0                               @ 0x0
	.size	zero, 4

	.type	.L__unnamed_7,%object           @ @8
	.data
	.p2align	2, 0x0
.L__unnamed_7:
	.long	.L.src
	.long	33                              @ 0x21
	.long	19                              @ 0x13
	.long	.L__unnamed_41
	.size	.L__unnamed_7, 16

	.type	.L__unnamed_8,%object           @ @9
	.p2align	2, 0x0
.L__unnamed_8:
	.long	.L.src
	.long	34                              @ 0x22
	.long	20                              @ 0x14
	.long	.L__unnamed_41
	.size	.L__unnamed_8, 16

	.type	.L__unnamed_9,%object           @ @10
	.p2align	2, 0x0
.L__unnamed_9:
	.long	.L.src
	.long	35                              @ 0x23
	.long	20                              @ 0x14
	.long	.L__unnamed_41
	.size	.L__unnamed_9, 16

	.type	.L__unnamed_10,%object          @ @11
	.p2align	2, 0x0
.L__unnamed_10:
	.long	.L.src
	.long	36                              @ 0x24
	.long	14                              @ 0xe
	.long	.L__unnamed_41
	.size	.L__unnamed_10, 16

	.type	.L__unnamed_11,%object          @ @12
	.p2align	4, 0x0
.L__unnamed_11:
	.long	.L.src
	.long	37                              @ 0x25
	.long	17                              @ 0x11
	.long	.L__unnamed_41
	.long	.L__unnamed_41
	.size	.L__unnamed_11, 20

	.type	.L__unnamed_12,%object          @ @13
	.p2align	4, 0x0
.L__unnamed_12:
	.long	.L.src
	.long	38                              @ 0x26
	.long	17                              @ 0x11
	.long	.L__unnamed_41
	.long	.L__unnamed_41
	.size	.L__unnamed_12, 20

	.type	.L__unnamed_13,%object          @ @14
	.p2align	4, 0x0
.L__unnamed_13:
	.long	.L.src
	.long	39                              @ 0x27
	.long	20                              @ 0x14
	.long	.L__unnamed_41
	.long	.L__unnamed_41
	.size	.L__unnamed_13, 20

	.type	.L__unnamed_14,%object          @ @15
	.p2align	4, 0x0
.L__unnamed_14:
	.long	.L.src
	.long	40                              @ 0x28
	.long	19                              @ 0x13
	.long	.L__unnamed_41
	.long	.L__unnamed_41
	.size	.L__unnamed_14, 20

	.type	.L__unnamed_15,%object          @ @16
	.p2align	2, 0x0
.L__unnamed_15:
	.long	.L.src
	.long	41                              @ 0x29
	.long	28                              @ 0x1c
	.long	.L__unnamed_41
	.size	.L__unnamed_15, 16

	.type	.L__unnamed_42,%object          @ @17
	.section	.rodata,"a",%progbits
	.p2align	4, 0x0
.L__unnamed_42:
	.short	0                               @ 0x0
	.short	12                              @ 0xc
	.asciz	"'unsigned long long'"
	.zero	1
	.size	.L__unnamed_42, 26

	.type	.L__unnamed_16,%object          @ @18
	.data
	.p2align	4, 0x0
.L__unnamed_16:
	.long	.L.src
	.long	41                              @ 0x29
	.long	19                              @ 0x13
	.long	.L__unnamed_42
	.long	.L__unnamed_41
	.size	.L__unnamed_16, 20

	.type	.L__unnamed_43,%object          @ @19
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	2, 0x0
.L__unnamed_43:
	.short	0                               @ 0x0
	.short	13                              @ 0xd
	.asciz	"'long long'"
	.size	.L__unnamed_43, 16

	.type	.L__unnamed_17,%object          @ @20
	.data
	.p2align	2, 0x0
.L__unnamed_17:
	.long	.L.src
	.long	42                              @ 0x2a
	.long	21                              @ 0x15
	.long	.L__unnamed_43
	.size	.L__unnamed_17, 16

	.type	.L__unnamed_18,%object          @ @21
	.p2align	2, 0x0
.L__unnamed_18:
	.long	.L.src
	.long	45                              @ 0x2d
	.long	19                              @ 0x13
	.long	.L__unnamed_41
	.size	.L__unnamed_18, 16

	.type	.L__unnamed_19,%object          @ @22
	.p2align	2, 0x0
.L__unnamed_19:
	.long	.L.src
	.long	45                              @ 0x2d
	.long	23                              @ 0x17
	.long	.L__unnamed_41
	.size	.L__unnamed_19, 16

	.type	.L__unnamed_20,%object          @ @23
	.p2align	2, 0x0
.L__unnamed_20:
	.long	.L.src
	.long	45                              @ 0x2d
	.long	14                              @ 0xe
	.long	.L__unnamed_41
	.size	.L__unnamed_20, 16

	.type	.L__unnamed_44,%object          @ @24
	.section	.rodata,"a",%progbits
	.p2align	4, 0x0
.L__unnamed_44:
	.short	65535                           @ 0xffff
	.short	0                               @ 0x0
	.asciz	"'int[five - 5 + 1]'"
	.size	.L__unnamed_44, 24

	.type	.L__unnamed_21,%object          @ @25
	.data
	.p2align	4, 0x0
.L__unnamed_21:
	.long	.L.src
	.long	46                              @ 0x2e
	.long	5                               @ 0x5
	.long	.L__unnamed_44
	.long	.L__unnamed_41
	.size	.L__unnamed_21, 20

	.type	.L__unnamed_22,%object          @ @26
	.p2align	2, 0x0
.L__unnamed_22:
	.long	.L.src
	.long	47                              @ 0x2f
	.long	20                              @ 0x14
	.long	.L__unnamed_41
	.size	.L__unnamed_22, 16

	.type	.L__unnamed_23,%object          @ @27
	.p2align	2, 0x0
.L__unnamed_23:
	.long	.L.src
	.long	47                              @ 0x2f
	.long	35                              @ 0x23
	.long	.L__unnamed_41
	.size	.L__unnamed_23, 16

	.type	.L__unnamed_24,%object          @ @28
	.p2align	2, 0x0
.L__unnamed_24:
	.long	.L.src
	.long	47                              @ 0x2f
	.long	15                              @ 0xf
	.long	.L__unnamed_41
	.size	.L__unnamed_24, 16

	.type	bytes,%object                   @ @bytes
	.bss
	.globl	bytes
	.p2align	3, 0x0
bytes:
	.zero	16
	.size	bytes, 16

	.type	.L__unnamed_45,%object          @ @29
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
.L__unnamed_45:
	.short	0                               @ 0x0
	.short	6                               @ 0x6
	.asciz	"'_Bool'"
	.size	.L__unnamed_45, 12

	.type	.L__unnamed_25,%object          @ @30
	.data
	.p2align	2, 0x0
.L__unnamed_25:
	.long	.L.src
	.long	49                              @ 0x31
	.long	14                              @ 0xe
	.long	.L__unnamed_45
	.size	.L__unnamed_25, 16

	.type	.L__unnamed_46,%object          @ @31
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
.L__unnamed_46:
	.short	1                               @ 0x1
	.short	64                              @ 0x40
	.asciz	"'double'"
	.zero	1
	.size	.L__unnamed_46, 14

	.type	.L__unnamed_26,%object          @ @32
	.data
	.p2align	4, 0x0
.L__unnamed_26:
	.long	.L.src
	.long	50                              @ 0x32
	.long	14                              @ 0xe
	.long	.L__unnamed_46
	.long	.L__unnamed_41
	.size	.L__unnamed_26, 20

	.type	.L__unnamed_27,%object          @ @33
	.p2align	4, 0x0
.L__unnamed_27:
	.long	.L.src
	.long	51                              @ 0x33
	.long	14                              @ 0xe
	.long	.L__unnamed_46
	.long	.L__unnamed_43
	.size	.L__unnamed_27, 20

	.type	.L__unnamed_28,%object          @ @34
	.p2align	4, 0x0
.L__unnamed_28:
	.long	.L.src
	.long	52                              @ 0x34
	.long	20                              @ 0x14
	.long	.L.src
	.long	21                              @ 0x15
	.long	16                              @ 0x10
	.long	1                               @ 0x1
	.size	.L__unnamed_28, 28

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	": runtime error: "
	.size	.L.str, 18

	.type	.L__unnamed_47,%object          @ @35
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	2, 0x0
.L__unnamed_47:
	.short	65535                           @ 0xffff
	.short	0                               @ 0x0
	.asciz	"'char[256]'"
	.size	.L__unnamed_47, 16

	.type	.L__unnamed_29,%object          @ @36
	.data
	.p2align	4, 0x0
.L__unnamed_29:
	.long	.L.src
	.long	61                              @ 0x3d
	.long	13                              @ 0xd
	.long	.L__unnamed_47
	.long	.L__unnamed_41
	.size	.L__unnamed_29, 20

	.type	.L__unnamed_30,%object          @ @37
	.p2align	2, 0x0
.L__unnamed_30:
	.long	.L.src
	.long	61                              @ 0x3d
	.long	13                              @ 0xd
	.size	.L__unnamed_30, 12

	.type	.L__unnamed_31,%object          @ @38
	.p2align	2, 0x0
.L__unnamed_31:
	.long	.L.src
	.long	67                              @ 0x43
	.long	21                              @ 0x15
	.size	.L__unnamed_31, 12

	.type	.L__unnamed_32,%object          @ @39
	.p2align	2, 0x0
.L__unnamed_32:
	.long	.L.src
	.long	68                              @ 0x44
	.long	58                              @ 0x3a
	.long	.L__unnamed_41
	.size	.L__unnamed_32, 16

	.type	.L__unnamed_33,%object          @ @40
	.p2align	4, 0x0
.L__unnamed_33:
	.long	.L.src
	.long	68                              @ 0x44
	.long	46                              @ 0x2e
	.long	.L__unnamed_47
	.long	.L__unnamed_41
	.size	.L__unnamed_33, 20

	.type	.L__unnamed_34,%object          @ @41
	.p2align	2, 0x0
.L__unnamed_34:
	.long	.L.src
	.long	68                              @ 0x44
	.long	46                              @ 0x2e
	.size	.L__unnamed_34, 12

	.type	.L__unnamed_35,%object          @ @42
	.p2align	2, 0x0
.L__unnamed_35:
	.long	.L.src
	.long	72                              @ 0x48
	.long	28                              @ 0x1c
	.long	.L__unnamed_41
	.size	.L__unnamed_35, 16

	.type	.L__unnamed_36,%object          @ @43
	.p2align	4, 0x0
.L__unnamed_36:
	.long	.L.src
	.long	72                              @ 0x48
	.long	17                              @ 0x11
	.long	.L__unnamed_47
	.long	.L__unnamed_41
	.size	.L__unnamed_36, 20

	.type	.L__unnamed_37,%object          @ @44
	.p2align	2, 0x0
.L__unnamed_37:
	.long	.L.src
	.long	72                              @ 0x48
	.long	17                              @ 0x11
	.size	.L__unnamed_37, 12

	.type	.L__unnamed_38,%object          @ @45
	.p2align	2, 0x0
.L__unnamed_38:
	.long	.L.src
	.long	74                              @ 0x4a
	.long	26                              @ 0x1a
	.size	.L__unnamed_38, 12

	.type	.L__unnamed_39,%object          @ @46
	.p2align	2, 0x0
.L__unnamed_39:
	.long	.L.src
	.long	74                              @ 0x4a
	.long	40                              @ 0x28
	.long	.L__unnamed_41
	.size	.L__unnamed_39, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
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
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
