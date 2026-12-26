# exit: 0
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
	.file	"objects.cpp"
	.globl	_Z4morev                        @ -- Begin function _Z4morev
	.p2align	2
	.type	_Z4morev,%function
	.code	32                              @ @_Z4morev
_Z4morev:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI0_0
.LPC0_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI0_1
	add	r0, r0, #1
.LPC0_1:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r0, .LCPI0_2
.LPC0_2:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	beq	.LBB0_2
@ %bb.1:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZdaPv
	pop	{r11, lr}
.LBB0_2:
	ldr	r0, .LCPI0_3
	mov	r1, #0
.LPC0_3:
	add	r0, pc, r0
	str	r1, [r0]
	mov	r0, #0
	b	_ZSt15set_new_handlerPFvvE
	.p2align	2
@ %bb.3:
.LCPI0_0:
	.long	calls-(.LPC0_0+8)
.LCPI0_1:
	.long	calls-(.LPC0_1+8)
.LCPI0_2:
	.long	spare-(.LPC0_2+8)
.LCPI0_3:
	.long	spare-(.LPC0_3+8)
.Lfunc_end0:
	.size	_Z4morev, .Lfunc_end0-_Z4morev
	.cantunwind
	.fnend
                                        @ -- End function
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
	.pad	#36
	sub	sp, sp, #36
	mov	r0, #8
	bl	_Znwj
	mov	r8, r0
	ldr	r0, .LCPI1_0
	mov	r1, #3
.LPC1_0:
	add	r0, pc, r0
	add	r0, r0, #8
	strd	r0, r1, [r8]
	ldr	r4, .LCPI1_1
.LPC1_1:
	ldr	r4, [pc, r4]
	ldr	r6, .LCPI1_2
	add	r0, r4, #1
.LPC1_2:
	add	r6, pc, r6
	str	r0, [r6]
	mov	r0, #16
	bl	_Znwj
	mov	r5, r0
	add	r0, r4, #2
	str	r0, [r6]
	mov	r1, #4
	ldr	r0, .LCPI1_3
	ldr	r2, .LCPI1_4
.LPC1_3:
	add	r0, pc, r0
	str	r0, [r5, #12]
.LPC1_4:
	add	r2, pc, r2
	mov	r0, #4
	add	r3, r2, #28
	add	r2, r2, #8
	str	r2, [r5]
	stmib	r5, {r1, r3}
	bl	_Znwj
	add	r2, r4, #3
	str	r2, [r6]
	mov	r9, r0
	ldr	r0, .LCPI1_5
	mov	r1, #26
.LPC1_5:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r9]
	ldr	r0, .LCPI1_6
.LPC1_6:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI1_7
	mov	r0, r8
	ldr	r2, .LCPI1_8
	mvn	r3, #1
.LPC1_7:
	add	r4, pc, r4
.LPC1_8:
	add	r2, pc, r2
	mov	r1, r4
	bl	__dynamic_cast
	ldr	r2, .LCPI1_9
	mov	r7, r0
	mov	r0, r8
	mov	r1, r4
.LPC1_9:
	add	r2, pc, r2
	mov	r3, #0
	mov	r10, #0
	bl	__dynamic_cast
	ldr	r2, .LCPI1_10
	mov	r6, r0
	mov	r0, r8
	mov	r1, r4
.LPC1_10:
	add	r2, pc, r2
	mov	r3, #0
	bl	__dynamic_cast
	cmp	r7, #0
	sub	r0, r0, r6
	ldrne	r1, [r7, #4]
	clz	r0, r0
	ldreq	r1, .LCPI1_11
	mov	r11, #0
	lsr	r3, r0, #5
.LPC1_11:
	addeq	r1, pc, r1
	cmp	r6, #0
	ldrne	r10, [r6, #4]
	str	r11, [sp]
	ldr	r0, .LCPI1_12
	mov	r2, r10
.LPC1_12:
	add	r0, pc, r0
	bl	printf
	ldr	r7, .LCPI1_13
	mov	r0, r5
	ldr	r2, .LCPI1_14
	mvn	r3, #1
.LPC1_13:
	add	r7, pc, r7
.LPC1_14:
	add	r2, pc, r2
	mov	r1, r7
	bl	__dynamic_cast
	ldr	r2, .LCPI1_15
	mov	r4, r0
	mov	r0, r5
	mov	r1, r7
.LPC1_15:
	add	r2, pc, r2
	mov	r3, #0
	bl	__dynamic_cast
	ldr	r2, .LCPI1_16
	mov	r6, r0
	mov	r0, r5
	mov	r1, r7
.LPC1_16:
	add	r2, pc, r2
	mov	r3, #0
	bl	__dynamic_cast
	cmp	r4, #0
	sub	r0, r0, r6
	ldrne	r4, [r4, #4]
	clz	r0, r0
	ldreq	r4, .LCPI1_17
.LPC1_17:
	addeq	r4, pc, r4
	cmp	r6, #0
	ldrne	r11, [r6, #4]
	lsr	r6, r0, #5
	ldr	r0, [r5]
	ldr	r0, [r0, #-4]
	ldr	r0, [r0, #4]
	ldr	r1, .LCPI1_18
.LPC1_18:
	add	r1, pc, r1
	cmp	r0, r1
	beq	.LBB1_2
@ %bb.1:
	bl	strcmp
	clz	r0, r0
	lsr	r0, r0, #5
	b	.LBB1_3
.LBB1_2:
	mov	r0, #1
.LBB1_3:
	str	r0, [sp]
	mov	r1, r4
	ldr	r0, .LCPI1_19
	mov	r2, r11
	mov	r3, r6
.LPC1_19:
	add	r0, pc, r0
	bl	printf
	ldr	r7, .LCPI1_20
	mov	r0, r9
	ldr	r2, .LCPI1_21
	mvn	r3, #1
.LPC1_20:
	add	r7, pc, r7
.LPC1_21:
	add	r2, pc, r2
	mov	r1, r7
	bl	__dynamic_cast
	ldr	r2, .LCPI1_22
	mov	r4, r0
	mov	r0, r9
	mov	r1, r7
.LPC1_22:
	add	r2, pc, r2
	mov	r3, #0
	mov	r10, #0
	bl	__dynamic_cast
	ldr	r2, .LCPI1_23
	mov	r6, r0
	mov	r0, r9
	mov	r1, r7
.LPC1_23:
	add	r2, pc, r2
	mov	r3, #0
	bl	__dynamic_cast
	cmp	r4, #0
	sub	r0, r0, r6
	ldrne	r4, [r4, #4]
	clz	r0, r0
	ldreq	r4, .LCPI1_24
.LPC1_24:
	addeq	r4, pc, r4
	cmp	r6, #0
	ldrne	r10, [r6, #4]
	lsr	r6, r0, #5
	ldr	r0, [r9]
	ldr	r0, [r0, #-4]
	ldr	r0, [r0, #4]
	ldr	r1, .LCPI1_25
.LPC1_25:
	add	r1, pc, r1
	cmp	r0, r1
	beq	.LBB1_5
@ %bb.4:
	bl	strcmp
	clz	r0, r0
	lsr	r0, r0, #5
	b	.LBB1_6
.LBB1_5:
	mov	r0, #1
.LBB1_6:
	str	r0, [sp]
	mov	r1, r4
	ldr	r0, .LCPI1_26
	mov	r2, r10
	mov	r3, r6
.LPC1_26:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI1_27
	mov	r0, r5
	ldr	r2, .LCPI1_28
	mvn	r3, #1
.LPC1_27:
	add	r1, pc, r1
.LPC1_28:
	add	r2, pc, r2
	bl	__dynamic_cast
	cmp	r0, #0
	beq	.LBB1_8
@ %bb.7:
	ldr	r1, .LCPI1_29
	mvn	r3, #1
	ldr	r2, .LCPI1_30
	mov	r4, r0
.LPC1_29:
	add	r1, pc, r1
.LPC1_30:
	add	r2, pc, r2
	bl	__dynamic_cast
	sub	r0, r0, r5
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI1_31
.LPC1_31:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r4]
	ldr	r0, [r0, #-8]
	add	r4, r4, r0
	b	.LBB1_9
.LBB1_8:
	ldr	r0, .LCPI1_32
	mov	r1, #0
	mov	r4, #0
.LPC1_32:
	add	r0, pc, r0
	bl	printf
.LBB1_9:
	sub	r0, r4, r5
	ldr	r4, .LCPI1_33
	clz	r0, r0
.LPC1_33:
	add	r4, pc, r4
	lsr	r1, r0, #5
	mov	r0, r4
	bl	printf
	ldr	r0, [r8]
	ldr	r1, [r0, #4]
	mov	r0, r8
	blx	r1
	ldr	r0, [r5]
	ldr	r1, [r0, #4]
	mov	r0, r5
	blx	r1
	ldr	r0, [r9]
	ldr	r1, [r0, #4]
	mov	r0, r9
	blx	r1
	ldr	r1, .LCPI1_34
	mov	r0, r4
.LPC1_34:
	ldr	r1, [pc, r1]
	bl	printf
	mov	r0, #24
	bl	_Znwj
	mov	r4, r0
	mov	r0, #7
	str	r0, [r4, #20]
	mov	r0, #2
	ldr	r2, .LCPI1_35
	mov	r1, #1
	mov	r5, r4
	str	r0, [r4, #12]
.LPC1_35:
	add	r2, pc, r2
	add	r3, r2, #12
	add	r7, r2, #32
	str	r3, [r4]
	add	r0, r2, #52
	str	r0, [r5, #16]!
	mvn	r3, #0
	stmib	r4, {r1, r7}
	mov	r0, r5
	ldr	r1, .LCPI1_36
	ldr	r2, .LCPI1_37
.LPC1_36:
	add	r1, pc, r1
.LPC1_37:
	add	r2, pc, r2
	bl	__dynamic_cast
	mov	r6, r0
	cmp	r0, #0
	beq	.LBB1_11
@ %bb.10:
	ldr	r1, .LCPI1_38
	mov	r0, r6
	ldr	r2, .LCPI1_39
	mvn	r3, #1
.LPC1_38:
	add	r1, pc, r1
.LPC1_39:
	add	r2, pc, r2
	bl	__dynamic_cast
	b	.LBB1_12
.LBB1_11:
	mov	r0, #0
.LBB1_12:
	ldr	r8, .LCPI1_40
	mov	r3, #8
	ldr	r7, [r0, #4]
	ldr	r6, [r6, #4]
.LPC1_40:
	add	r8, pc, r8
	ldr	r1, .LCPI1_41
	ldr	r2, .LCPI1_42
.LPC1_41:
	add	r1, pc, r1
.LPC1_42:
	add	r2, pc, r2
	bl	__dynamic_cast
	sub	r0, r0, r4
	mov	r1, r6
	clz	r0, r0
	mov	r2, r7
	lsr	r3, r0, #5
	ldr	r0, .LCPI1_43
.LPC1_43:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r4, #16]
	ldr	r1, [r0, #4]
	mov	r0, r5
	blx	r1
	ldr	r0, .LCPI1_44
	mov	r3, #0
	mov	r6, #0
.LPC1_44:
	ldr	r0, [pc, r0]
	add	r0, r0, #2
	str	r0, [r8]
	ldr	r0, .LCPI1_45
.LPC1_45:
	add	r0, pc, r0
	add	r1, r0, #28
	add	r0, r0, #8
	str	r0, [sp, #28]
	add	r0, sp, #28
	str	r1, [sp, #32]
	ldr	r1, .LCPI1_46
	ldr	r2, .LCPI1_47
.LPC1_46:
	add	r1, pc, r1
.LPC1_47:
	add	r2, pc, r2
	bl	__dynamic_cast
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
.Ltmp0:
	blx	r1
.Ltmp1:
@ %bb.13:
	ldr	r1, .LCPI1_48
	mov	r4, r0
	ldr	r2, .LCPI1_49
	add	r0, sp, #28
.LPC1_48:
	add	r1, pc, r1
	mov	r3, #0
.LPC1_49:
	add	r2, pc, r2
	bl	__dynamic_cast
	clz	r0, r0
	mov	r1, r4
	lsr	r2, r0, #5
	ldr	r0, .LCPI1_50
.LPC1_50:
	add	r0, pc, r0
	bl	printf
	mov	r0, #3
	mvn	r3, #1
	str	r0, [sp, #24]
	ldr	r0, .LCPI1_51
.LPC1_51:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [sp, #16]
	mov	r0, #7
	str	r0, [sp, #20]
	add	r0, sp, #16
	ldr	r1, .LCPI1_52
	ldr	r2, .LCPI1_53
.LPC1_52:
	add	r1, pc, r1
.LPC1_53:
	add	r2, pc, r2
	bl	__dynamic_cast
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI1_54
.LPC1_54:
	add	r0, pc, r0
	bl	printf
	mov	r7, #0
	mov	r4, #0
	b	.LBB1_18
.LBB1_14:                               @   in Loop: Header=BB1_18 Depth=1
	cmp	r4, #0
	beq	.LBB1_23
.LBB1_15:                               @   in Loop: Header=BB1_18 Depth=1
	mov	r0, r4
	bl	_ZdaPv
.LBB1_16:                               @   in Loop: Header=BB1_18 Depth=1
	mov	r4, r5
.LBB1_17:                               @   in Loop: Header=BB1_18 Depth=1
	mul	r0, r6, r6
	str	r0, [r4, r6, lsl #2]
	add	r6, r6, #1
	cmp	r6, #100
	beq	.LBB1_24
.LBB1_18:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB1_22 Depth 2
	cmp	r6, r7
	bne	.LBB1_17
@ %bb.19:                               @   in Loop: Header=BB1_18 Depth=1
	lsl	r7, r6, #1
	cmp	r6, #0
	movweq	r7, #2
	cmn	r7, #-1073741823
	lsl	r0, r7, #2
	mvnhi	r0, #0
.Ltmp3:
	bl	_Znaj
.Ltmp4:
@ %bb.20:                               @   in Loop: Header=BB1_18 Depth=1
	mov	r5, r0
	cmp	r6, #0
	beq	.LBB1_14
@ %bb.21:                               @   in Loop: Header=BB1_18 Depth=1
	mov	r0, #0
.LBB1_22:                               @   Parent Loop BB1_18 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r1, [r4, r0, lsl #2]
	str	r1, [r5, r0, lsl #2]
	add	r0, r0, #1
	cmp	r6, r0
	bne	.LBB1_22
	b	.LBB1_15
.LBB1_23:                               @   in Loop: Header=BB1_18 Depth=1
	mov	r7, #2
	b	.LBB1_16
.LBB1_24:
	ldr	r1, [r4, #396]
	mov	r2, #100
	ldr	r0, .LCPI1_55
.LPC1_55:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_56
	mov	r1, #0
.LPC1_56:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_57
.LPC1_57:
	ldr	r0, [pc, r0]
	ldr	r5, [r0, #4]
	ldr	r0, .LCPI1_58
	mov	r1, r5
.LPC1_58:
	ldr	r0, [pc, r0]
	ldr	r2, [r0, #4]
	ldr	r0, .LCPI1_59
	ldr	r3, .LCPI1_60
.LPC1_59:
	add	r0, pc, r0
.LPC1_60:
	add	r3, pc, r3
	bl	printf
	ldr	r0, .LCPI1_61
.LPC1_61:
	ldr	r0, [pc, r0]
	ldr	r1, [r0, #4]
	cmp	r5, r1
	beq	.LBB1_26
@ %bb.25:
	mov	r0, r5
	bl	strcmp
	clz	r0, r0
	lsr	r1, r0, #5
	b	.LBB1_27
.LBB1_26:
	mov	r1, #1
.LBB1_27:
	ldr	r5, .LCPI1_62
.LPC1_62:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	movw	r0, #65435
	movt	r0, #32767
	str	r0, [sp, #12]
	ldr	r0, [sp, #12]
	ldr	r1, .LCPI1_63
.LPC1_63:
	ldr	r1, [pc, r1]
	bl	_ZnajRKSt9nothrow_t
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r5
	bl	printf
.Ltmp6:
	mov	r0, #100
	bl	_Znaj
.Ltmp7:
@ %bb.28:
	ldr	r1, .LCPI1_64
.LPC1_64:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r0, .LCPI1_65
.LPC1_65:
	add	r0, pc, r0
	bl	_ZSt15set_new_handlerPFvvE
	ldr	r0, [sp, #12]
	ldr	r1, .LCPI1_66
.LPC1_66:
	ldr	r1, [pc, r1]
	bl	_ZnajRKSt9nothrow_t
	str	r0, [sp, #8]
	ldr	r2, .LCPI1_67
.LPC1_67:
	ldr	r2, [pc, r2]
	ldr	r0, [sp, #8]
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI1_68
.LPC1_68:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	_ZdaPv
	ldr	r0, .LCPI1_69
.LPC1_69:
	ldr	r0, [pc, r0]
	sub	r0, r0, #2
	str	r0, [r8]
	mov	r0, #0
	add	sp, sp, #36
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_29:
.Ltmp8:
	b	.LBB1_32
.LBB1_30:
.Ltmp2:
	b	.LBB1_33
.LBB1_31:
.Ltmp5:
	cmp	r4, #0
	beq	.LBB1_33
.LBB1_32:
	mov	r0, r4
	bl	_ZdaPv
.LBB1_33:
	ldr	r0, .LCPI1_70
.LPC1_70:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI1_71
	sub	r0, r0, #2
.LPC1_71:
	add	r1, pc, r1
	str	r0, [r1]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.34:
.LCPI1_0:
	.long	_ZTV6Square-(.LPC1_0+8)
.LCPI1_1:
	.long	alive-(.LPC1_1+8)
.LCPI1_2:
	.long	alive-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str-(.LPC1_3+8)
.LCPI1_4:
	.long	_ZTV5Label-(.LPC1_4+8)
.LCPI1_5:
	.long	_ZTV6Twice1-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.1-(.LPC1_6+8)
.LCPI1_7:
	.long	_ZTI5Shape-(.LPC1_7+8)
.LCPI1_8:
	.long	_ZTI5Named-(.LPC1_8+8)
.LCPI1_9:
	.long	_ZTI6Square-(.LPC1_9+8)
.LCPI1_10:
	.long	_ZTI5Label-(.LPC1_10+8)
.LCPI1_11:
	.long	.L.str.3-(.LPC1_11+8)
.LCPI1_12:
	.long	.L.str.2-(.LPC1_12+8)
.LCPI1_13:
	.long	_ZTI5Shape-(.LPC1_13+8)
.LCPI1_14:
	.long	_ZTI5Named-(.LPC1_14+8)
.LCPI1_15:
	.long	_ZTI6Square-(.LPC1_15+8)
.LCPI1_16:
	.long	_ZTI5Label-(.LPC1_16+8)
.LCPI1_17:
	.long	.L.str.3-(.LPC1_17+8)
.LCPI1_18:
	.long	_ZTS5Label-(.LPC1_18+8)
.LCPI1_19:
	.long	.L.str.2-(.LPC1_19+8)
.LCPI1_20:
	.long	_ZTI5Shape-(.LPC1_20+8)
.LCPI1_21:
	.long	_ZTI5Named-(.LPC1_21+8)
.LCPI1_22:
	.long	_ZTI6Square-(.LPC1_22+8)
.LCPI1_23:
	.long	_ZTI5Label-(.LPC1_23+8)
.LCPI1_24:
	.long	.L.str.3-(.LPC1_24+8)
.LCPI1_25:
	.long	_ZTS5Label-(.LPC1_25+8)
.LCPI1_26:
	.long	.L.str.2-(.LPC1_26+8)
.LCPI1_27:
	.long	_ZTI5Shape-(.LPC1_27+8)
.LCPI1_28:
	.long	_ZTI5Named-(.LPC1_28+8)
.LCPI1_29:
	.long	_ZTI5Named-(.LPC1_29+8)
.LCPI1_30:
	.long	_ZTI5Shape-(.LPC1_30+8)
.LCPI1_31:
	.long	.L.str.4-(.LPC1_31+8)
.LCPI1_32:
	.long	.L.str.4-(.LPC1_32+8)
.LCPI1_33:
	.long	.L.str.4-(.LPC1_33+8)
.LCPI1_34:
	.long	alive-(.LPC1_34+8)
.LCPI1_35:
	.long	_ZTV4Both-(.LPC1_35+8)
.LCPI1_36:
	.long	_ZTI4Root-(.LPC1_36+8)
.LCPI1_37:
	.long	_ZTI4Left-(.LPC1_37+8)
.LCPI1_38:
	.long	_ZTI4Left-(.LPC1_38+8)
.LCPI1_39:
	.long	_ZTI5Right-(.LPC1_39+8)
.LCPI1_40:
	.long	alive-(.LPC1_40+8)
.LCPI1_41:
	.long	_ZTI5Right-(.LPC1_41+8)
.LCPI1_42:
	.long	_ZTI4Both-(.LPC1_42+8)
.LCPI1_43:
	.long	.L.str.5-(.LPC1_43+8)
.LCPI1_44:
	.long	alive-(.LPC1_44+8)
.LCPI1_45:
	.long	_ZTV3Two-(.LPC1_45+8)
.LCPI1_46:
	.long	_ZTI5Shape-(.LPC1_46+8)
.LCPI1_47:
	.long	_ZTI6Twice2-(.LPC1_47+8)
.LCPI1_48:
	.long	_ZTI5Shape-(.LPC1_48+8)
.LCPI1_49:
	.long	_ZTI6Square-(.LPC1_49+8)
.LCPI1_50:
	.long	.L.str.1-(.LPC1_50+8)
.LCPI1_51:
	.long	_ZTV6Hidden-(.LPC1_51+8)
.LCPI1_52:
	.long	_ZTI4Root-(.LPC1_52+8)
.LCPI1_53:
	.long	_ZTI6Hidden-(.LPC1_53+8)
.LCPI1_54:
	.long	.L.str.4-(.LPC1_54+8)
.LCPI1_55:
	.long	.L.str.1-(.LPC1_55+8)
.LCPI1_56:
	.long	.L.str.4-(.LPC1_56+8)
.LCPI1_57:
.Ltmp9:
	.long	_ZTIi(GOT_PREL)-((.LPC1_57+8)-.Ltmp9)
.LCPI1_58:
.Ltmp10:
	.long	_ZTIPKc(GOT_PREL)-((.LPC1_58+8)-.Ltmp10)
.LCPI1_59:
	.long	.L.str.6-(.LPC1_59+8)
.LCPI1_60:
	.long	_ZTS4Both-(.LPC1_60+8)
.LCPI1_61:
.Ltmp11:
	.long	_ZTIj(GOT_PREL)-((.LPC1_61+8)-.Ltmp11)
.LCPI1_62:
	.long	.L.str.4-(.LPC1_62+8)
.LCPI1_63:
.Ltmp12:
	.long	_ZSt7nothrow(GOT_PREL)-((.LPC1_63+8)-.Ltmp12)
.LCPI1_64:
	.long	spare-(.LPC1_64+8)
.LCPI1_65:
	.long	_Z4morev-(.LPC1_65+8)
.LCPI1_66:
.Ltmp13:
	.long	_ZSt7nothrow(GOT_PREL)-((.LPC1_66+8)-.Ltmp13)
.LCPI1_67:
	.long	calls-(.LPC1_67+8)
.LCPI1_68:
	.long	.L.str.1-(.LPC1_68+8)
.LCPI1_69:
	.long	alive-(.LPC1_69+8)
.LCPI1_70:
	.long	alive-(.LPC1_70+8)
.LCPI1_71:
	.long	alive-(.LPC1_71+8)
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table1:
.Lexception0:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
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
	.uleb128 .Ltmp6-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp7-.Ltmp6                  @   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           @     jumps to .Ltmp8
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp7-.Lfunc_begin0           @ >> Call Site 5 <<
	.uleb128 .Lfunc_end1-.Ltmp7             @   Call between .Ltmp7 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZN4RootD2Ev,"axG",%progbits,_ZN4RootD2Ev,comdat
	.weak	_ZN4RootD2Ev                    @ -- Begin function _ZN4RootD2Ev
	.p2align	2
	.type	_ZN4RootD2Ev,%function
	.code	32                              @ @_ZN4RootD2Ev
_ZN4RootD2Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end2:
	.size	_ZN4RootD2Ev, .Lfunc_end2-_ZN4RootD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN3TwoD2Ev,"axG",%progbits,_ZN3TwoD2Ev,comdat
	.weak	_ZN3TwoD2Ev                     @ -- Begin function _ZN3TwoD2Ev
	.p2align	2
	.type	_ZN3TwoD2Ev,%function
	.code	32                              @ @_ZN3TwoD2Ev
_ZN3TwoD2Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI3_0
	ldr	r2, .LCPI3_1
.LPC3_0:
	add	r1, pc, r1
	add	r1, r1, #8
.LPC3_1:
	ldr	r2, [pc, r2]
	ldr	r3, .LCPI3_2
	sub	r2, r2, #2
	str	r1, [r0]
.LPC3_2:
	add	r3, pc, r3
	str	r1, [r0, #4]
	str	r2, [r3]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	_ZTV5Shape-(.LPC3_0+8)
.LCPI3_1:
	.long	alive-(.LPC3_1+8)
.LCPI3_2:
	.long	alive-(.LPC3_2+8)
.Lfunc_end3:
	.size	_ZN3TwoD2Ev, .Lfunc_end3-_ZN3TwoD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN6SquareD0Ev,"axG",%progbits,_ZN6SquareD0Ev,comdat
	.weak	_ZN6SquareD0Ev                  @ -- Begin function _ZN6SquareD0Ev
	.p2align	2
	.type	_ZN6SquareD0Ev,%function
	.code	32                              @ @_ZN6SquareD0Ev
_ZN6SquareD0Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI4_0
.LPC4_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI4_1
	sub	r1, r1, #1
.LPC4_1:
	add	r2, pc, r2
	str	r1, [r2]
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI4_0:
	.long	alive-(.LPC4_0+8)
.LCPI4_1:
	.long	alive-(.LPC4_1+8)
.Lfunc_end4:
	.size	_ZN6SquareD0Ev, .Lfunc_end4-_ZN6SquareD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK6Square4areaEv,"axG",%progbits,_ZNK6Square4areaEv,comdat
	.weak	_ZNK6Square4areaEv              @ -- Begin function _ZNK6Square4areaEv
	.p2align	2
	.type	_ZNK6Square4areaEv,%function
	.code	32                              @ @_ZNK6Square4areaEv
_ZNK6Square4areaEv:
	.fnstart
@ %bb.0:
	ldr	r0, [r0, #4]
	mul	r0, r0, r0
	bx	lr
.Lfunc_end5:
	.size	_ZNK6Square4areaEv, .Lfunc_end5-_ZNK6Square4areaEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN5ShapeD0Ev,"axG",%progbits,_ZN5ShapeD0Ev,comdat
	.weak	_ZN5ShapeD0Ev                   @ -- Begin function _ZN5ShapeD0Ev
	.p2align	2
	.type	_ZN5ShapeD0Ev,%function
	.code	32                              @ @_ZN5ShapeD0Ev
_ZN5ShapeD0Ev:
	.fnstart
@ %bb.0:
	.inst	0xe7ffdefe
.Lfunc_end6:                            @ trap
	.size	_ZN5ShapeD0Ev, .Lfunc_end6-_ZN5ShapeD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN5LabelD2Ev,"axG",%progbits,_ZN5LabelD2Ev,comdat
	.weak	_ZN5LabelD2Ev                   @ -- Begin function _ZN5LabelD2Ev
	.p2align	2
	.type	_ZN5LabelD2Ev,%function
	.code	32                              @ @_ZN5LabelD2Ev
_ZN5LabelD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI7_0
	ldr	r1, [r4, #12]
.LPC7_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4, #8]
	ldr	r0, .LCPI7_1
.LPC7_1:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI7_2
.LPC7_2:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, .LCPI7_3
.LPC7_3:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI7_4
	sub	r0, r0, #1
.LPC7_4:
	add	r1, pc, r1
	str	r0, [r1]
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.1:
.LCPI7_0:
	.long	_ZTV5Named-(.LPC7_0+8)
.LCPI7_1:
	.long	.L.str.7-(.LPC7_1+8)
.LCPI7_2:
	.long	_ZTV5Shape-(.LPC7_2+8)
.LCPI7_3:
	.long	alive-(.LPC7_3+8)
.LCPI7_4:
	.long	alive-(.LPC7_4+8)
.Lfunc_end7:
	.size	_ZN5LabelD2Ev, .Lfunc_end7-_ZN5LabelD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZN5LabelD0Ev,"axG",%progbits,_ZN5LabelD0Ev,comdat
	.weak	_ZN5LabelD0Ev                   @ -- Begin function _ZN5LabelD0Ev
	.p2align	2
	.type	_ZN5LabelD0Ev,%function
	.code	32                              @ @_ZN5LabelD0Ev
_ZN5LabelD0Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI8_0
	ldr	r1, [r4, #12]
.LPC8_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4, #8]
	ldr	r0, .LCPI8_1
.LPC8_1:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI8_2
.LPC8_2:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI8_3
	sub	r0, r0, #1
.LPC8_3:
	add	r1, pc, r1
	str	r0, [r1]
	mov	r0, r4
	pop	{r4, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI8_0:
	.long	_ZTV5Named-(.LPC8_0+8)
.LCPI8_1:
	.long	.L.str.7-(.LPC8_1+8)
.LCPI8_2:
	.long	alive-(.LPC8_2+8)
.LCPI8_3:
	.long	alive-(.LPC8_3+8)
.Lfunc_end8:
	.size	_ZN5LabelD0Ev, .Lfunc_end8-_ZN5LabelD0Ev
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N5LabelD1Ev,"axG",%progbits,_ZThn8_N5LabelD1Ev,comdat
	.weak	_ZThn8_N5LabelD1Ev              @ -- Begin function _ZThn8_N5LabelD1Ev
	.p2align	2
	.type	_ZThn8_N5LabelD1Ev,%function
	.code	32                              @ @_ZThn8_N5LabelD1Ev
_ZThn8_N5LabelD1Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI9_0
	ldr	r1, [r4, #4]
.LPC9_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, .LCPI9_1
.LPC9_1:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI9_2
.LPC9_2:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4, #-8]
	ldr	r0, .LCPI9_3
.LPC9_3:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI9_4
	sub	r0, r0, #1
.LPC9_4:
	add	r1, pc, r1
	str	r0, [r1]
	pop	{r4, pc}
	.p2align	2
@ %bb.1:
.LCPI9_0:
	.long	_ZTV5Named-(.LPC9_0+8)
.LCPI9_1:
	.long	.L.str.7-(.LPC9_1+8)
.LCPI9_2:
	.long	_ZTV5Shape-(.LPC9_2+8)
.LCPI9_3:
	.long	alive-(.LPC9_3+8)
.LCPI9_4:
	.long	alive-(.LPC9_4+8)
.Lfunc_end9:
	.size	_ZThn8_N5LabelD1Ev, .Lfunc_end9-_ZThn8_N5LabelD1Ev
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N5LabelD0Ev,"axG",%progbits,_ZThn8_N5LabelD0Ev,comdat
	.weak	_ZThn8_N5LabelD0Ev              @ -- Begin function _ZThn8_N5LabelD0Ev
	.p2align	2
	.type	_ZThn8_N5LabelD0Ev,%function
	.code	32                              @ @_ZThn8_N5LabelD0Ev
_ZThn8_N5LabelD0Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI10_0
	ldr	r1, [r4, #4]
.LPC10_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, .LCPI10_1
.LPC10_1:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI10_2
.LPC10_2:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI10_3
	sub	r0, r0, #1
.LPC10_3:
	add	r1, pc, r1
	str	r0, [r1]
	sub	r0, r4, #8
	pop	{r4, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI10_0:
	.long	_ZTV5Named-(.LPC10_0+8)
.LCPI10_1:
	.long	.L.str.7-(.LPC10_1+8)
.LCPI10_2:
	.long	alive-(.LPC10_2+8)
.LCPI10_3:
	.long	alive-(.LPC10_3+8)
.Lfunc_end10:
	.size	_ZThn8_N5LabelD0Ev, .Lfunc_end10-_ZThn8_N5LabelD0Ev
	.fnend
                                        @ -- End function
	.section	.text._ZN5NamedD2Ev,"axG",%progbits,_ZN5NamedD2Ev,comdat
	.weak	_ZN5NamedD2Ev                   @ -- Begin function _ZN5NamedD2Ev
	.p2align	2
	.type	_ZN5NamedD2Ev,%function
	.code	32                              @ @_ZN5NamedD2Ev
_ZN5NamedD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI11_0
	ldr	r1, [r4, #4]
.LPC11_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, .LCPI11_1
.LPC11_1:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.1:
.LCPI11_0:
	.long	_ZTV5Named-(.LPC11_0+8)
.LCPI11_1:
	.long	.L.str.7-(.LPC11_1+8)
.Lfunc_end11:
	.size	_ZN5NamedD2Ev, .Lfunc_end11-_ZN5NamedD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZN5NamedD0Ev,"axG",%progbits,_ZN5NamedD0Ev,comdat
	.weak	_ZN5NamedD0Ev                   @ -- Begin function _ZN5NamedD0Ev
	.p2align	2
	.type	_ZN5NamedD0Ev,%function
	.code	32                              @ @_ZN5NamedD0Ev
_ZN5NamedD0Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI12_0
	ldr	r1, [r4, #4]
.LPC12_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, .LCPI12_1
.LPC12_1:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	pop	{r4, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI12_0:
	.long	_ZTV5Named-(.LPC12_0+8)
.LCPI12_1:
	.long	.L.str.7-(.LPC12_1+8)
.Lfunc_end12:
	.size	_ZN5NamedD0Ev, .Lfunc_end12-_ZN5NamedD0Ev
	.fnend
                                        @ -- End function
	.section	.text._ZN6Twice1D0Ev,"axG",%progbits,_ZN6Twice1D0Ev,comdat
	.weak	_ZN6Twice1D0Ev                  @ -- Begin function _ZN6Twice1D0Ev
	.p2align	2
	.type	_ZN6Twice1D0Ev,%function
	.code	32                              @ @_ZN6Twice1D0Ev
_ZN6Twice1D0Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI13_0
.LPC13_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, .LCPI13_1
.LPC13_1:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI13_2
	sub	r1, r1, #1
.LPC13_2:
	add	r2, pc, r2
	str	r1, [r2]
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI13_0:
	.long	_ZTV5Shape-(.LPC13_0+8)
.LCPI13_1:
	.long	alive-(.LPC13_1+8)
.LCPI13_2:
	.long	alive-(.LPC13_2+8)
.Lfunc_end13:
	.size	_ZN6Twice1D0Ev, .Lfunc_end13-_ZN6Twice1D0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK6Twice14areaEv,"axG",%progbits,_ZNK6Twice14areaEv,comdat
	.weak	_ZNK6Twice14areaEv              @ -- Begin function _ZNK6Twice14areaEv
	.p2align	2
	.type	_ZNK6Twice14areaEv,%function
	.code	32                              @ @_ZNK6Twice14areaEv
_ZNK6Twice14areaEv:
	.fnstart
@ %bb.0:
	mov	r0, #1
	bx	lr
.Lfunc_end14:
	.size	_ZNK6Twice14areaEv, .Lfunc_end14-_ZNK6Twice14areaEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN4BothD1Ev,"axG",%progbits,_ZN4BothD1Ev,comdat
	.weak	_ZN4BothD1Ev                    @ -- Begin function _ZN4BothD1Ev
	.p2align	2
	.type	_ZN4BothD1Ev,%function
	.code	32                              @ @_ZN4BothD1Ev
_ZN4BothD1Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end15:
	.size	_ZN4BothD1Ev, .Lfunc_end15-_ZN4BothD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN4BothD0Ev,"axG",%progbits,_ZN4BothD0Ev,comdat
	.weak	_ZN4BothD0Ev                    @ -- Begin function _ZN4BothD0Ev
	.p2align	2
	.type	_ZN4BothD0Ev,%function
	.code	32                              @ @_ZN4BothD0Ev
_ZN4BothD0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end16:
	.size	_ZN4BothD0Ev, .Lfunc_end16-_ZN4BothD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N4BothD1Ev,"axG",%progbits,_ZThn8_N4BothD1Ev,comdat
	.weak	_ZThn8_N4BothD1Ev               @ -- Begin function _ZThn8_N4BothD1Ev
	.p2align	2
	.type	_ZThn8_N4BothD1Ev,%function
	.code	32                              @ @_ZThn8_N4BothD1Ev
_ZThn8_N4BothD1Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end17:
	.size	_ZThn8_N4BothD1Ev, .Lfunc_end17-_ZThn8_N4BothD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N4BothD0Ev,"axG",%progbits,_ZThn8_N4BothD0Ev,comdat
	.weak	_ZThn8_N4BothD0Ev               @ -- Begin function _ZThn8_N4BothD0Ev
	.p2align	2
	.type	_ZThn8_N4BothD0Ev,%function
	.code	32                              @ @_ZThn8_N4BothD0Ev
_ZThn8_N4BothD0Ev:
	.fnstart
@ %bb.0:
	sub	r0, r0, #8
	b	_ZdlPv
.Lfunc_end18:
	.size	_ZThn8_N4BothD0Ev, .Lfunc_end18-_ZThn8_N4BothD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZTv0_n12_N4BothD1Ev,"axG",%progbits,_ZTv0_n12_N4BothD1Ev,comdat
	.weak	_ZTv0_n12_N4BothD1Ev            @ -- Begin function _ZTv0_n12_N4BothD1Ev
	.p2align	2
	.type	_ZTv0_n12_N4BothD1Ev,%function
	.code	32                              @ @_ZTv0_n12_N4BothD1Ev
_ZTv0_n12_N4BothD1Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end19:
	.size	_ZTv0_n12_N4BothD1Ev, .Lfunc_end19-_ZTv0_n12_N4BothD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZTv0_n12_N4BothD0Ev,"axG",%progbits,_ZTv0_n12_N4BothD0Ev,comdat
	.weak	_ZTv0_n12_N4BothD0Ev            @ -- Begin function _ZTv0_n12_N4BothD0Ev
	.p2align	2
	.type	_ZTv0_n12_N4BothD0Ev,%function
	.code	32                              @ @_ZTv0_n12_N4BothD0Ev
_ZTv0_n12_N4BothD0Ev:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r0, r0, r1
	b	_ZdlPv
.Lfunc_end20:
	.size	_ZTv0_n12_N4BothD0Ev, .Lfunc_end20-_ZTv0_n12_N4BothD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN3TwoD0Ev,"axG",%progbits,_ZN3TwoD0Ev,comdat
	.weak	_ZN3TwoD0Ev                     @ -- Begin function _ZN3TwoD0Ev
	.p2align	2
	.type	_ZN3TwoD0Ev,%function
	.code	32                              @ @_ZN3TwoD0Ev
_ZN3TwoD0Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI21_0
.LPC21_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI21_1
	sub	r1, r1, #2
.LPC21_1:
	add	r2, pc, r2
	str	r1, [r2]
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI21_0:
	.long	alive-(.LPC21_0+8)
.LCPI21_1:
	.long	alive-(.LPC21_1+8)
.Lfunc_end21:
	.size	_ZN3TwoD0Ev, .Lfunc_end21-_ZN3TwoD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn4_N3TwoD1Ev,"axG",%progbits,_ZThn4_N3TwoD1Ev,comdat
	.weak	_ZThn4_N3TwoD1Ev                @ -- Begin function _ZThn4_N3TwoD1Ev
	.p2align	2
	.type	_ZThn4_N3TwoD1Ev,%function
	.code	32                              @ @_ZThn4_N3TwoD1Ev
_ZThn4_N3TwoD1Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI22_0
.LPC22_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r2, .LCPI22_1
.LPC22_1:
	ldr	r2, [pc, r2]
	ldr	r3, .LCPI22_2
	sub	r2, r2, #2
	str	r1, [r0, #-4]
.LPC22_2:
	add	r3, pc, r3
	str	r2, [r3]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI22_0:
	.long	_ZTV5Shape-(.LPC22_0+8)
.LCPI22_1:
	.long	alive-(.LPC22_1+8)
.LCPI22_2:
	.long	alive-(.LPC22_2+8)
.Lfunc_end22:
	.size	_ZThn4_N3TwoD1Ev, .Lfunc_end22-_ZThn4_N3TwoD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn4_N3TwoD0Ev,"axG",%progbits,_ZThn4_N3TwoD0Ev,comdat
	.weak	_ZThn4_N3TwoD0Ev                @ -- Begin function _ZThn4_N3TwoD0Ev
	.p2align	2
	.type	_ZThn4_N3TwoD0Ev,%function
	.code	32                              @ @_ZThn4_N3TwoD0Ev
_ZThn4_N3TwoD0Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI23_0
	sub	r0, r0, #4
.LPC23_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI23_1
	sub	r1, r1, #2
.LPC23_1:
	add	r2, pc, r2
	str	r1, [r2]
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI23_0:
	.long	alive-(.LPC23_0+8)
.LCPI23_1:
	.long	alive-(.LPC23_1+8)
.Lfunc_end23:
	.size	_ZThn4_N3TwoD0Ev, .Lfunc_end23-_ZThn4_N3TwoD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK6Twice24areaEv,"axG",%progbits,_ZNK6Twice24areaEv,comdat
	.weak	_ZNK6Twice24areaEv              @ -- Begin function _ZNK6Twice24areaEv
	.p2align	2
	.type	_ZNK6Twice24areaEv,%function
	.code	32                              @ @_ZNK6Twice24areaEv
_ZNK6Twice24areaEv:
	.fnstart
@ %bb.0:
	mov	r0, #2
	bx	lr
.Lfunc_end24:
	.size	_ZNK6Twice24areaEv, .Lfunc_end24-_ZNK6Twice24areaEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN5ShapeD2Ev,"axG",%progbits,_ZN5ShapeD2Ev,comdat
	.weak	_ZN5ShapeD2Ev                   @ -- Begin function _ZN5ShapeD2Ev
	.p2align	2
	.type	_ZN5ShapeD2Ev,%function
	.code	32                              @ @_ZN5ShapeD2Ev
_ZN5ShapeD2Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI25_0
.LPC25_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, .LCPI25_1
.LPC25_1:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI25_2
	sub	r1, r1, #1
.LPC25_2:
	add	r2, pc, r2
	str	r1, [r2]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI25_0:
	.long	_ZTV5Shape-(.LPC25_0+8)
.LCPI25_1:
	.long	alive-(.LPC25_1+8)
.LCPI25_2:
	.long	alive-(.LPC25_2+8)
.Lfunc_end25:
	.size	_ZN5ShapeD2Ev, .Lfunc_end25-_ZN5ShapeD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN6HiddenD0Ev,"axG",%progbits,_ZN6HiddenD0Ev,comdat
	.weak	_ZN6HiddenD0Ev                  @ -- Begin function _ZN6HiddenD0Ev
	.p2align	2
	.type	_ZN6HiddenD0Ev,%function
	.code	32                              @ @_ZN6HiddenD0Ev
_ZN6HiddenD0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end26:
	.size	_ZN6HiddenD0Ev, .Lfunc_end26-_ZN6HiddenD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN6Hidden1fEv,"axG",%progbits,_ZN6Hidden1fEv,comdat
	.weak	_ZN6Hidden1fEv                  @ -- Begin function _ZN6Hidden1fEv
	.p2align	2
	.type	_ZN6Hidden1fEv,%function
	.code	32                              @ @_ZN6Hidden1fEv
_ZN6Hidden1fEv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end27:
	.size	_ZN6Hidden1fEv, .Lfunc_end27-_ZN6Hidden1fEv
	.cantunwind
	.fnend
                                        @ -- End function
	.type	alive,%object                   @ @alive
	.bss
	.globl	alive
	.p2align	2, 0x0
alive:
	.long	0                               @ 0x0
	.size	alive, 4

	.type	calls,%object                   @ @calls
	.globl	calls
	.p2align	2, 0x0
calls:
	.long	0                               @ 0x0
	.size	calls, 4

	.type	spare,%object                   @ @spare
	.globl	spare
	.p2align	2, 0x0
spare:
	.long	0
	.size	spare, 4

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"label"
	.size	.L.str, 6

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.type	_ZTS5Shape,%object              @ @_ZTS5Shape
	.section	.rodata._ZTS5Shape,"aG",%progbits,_ZTS5Shape,comdat
	.weak	_ZTS5Shape
_ZTS5Shape:
	.asciz	"5Shape"
	.size	_ZTS5Shape, 7

	.type	_ZTI5Shape,%object              @ @_ZTI5Shape
	.section	.data.rel.ro._ZTI5Shape,"awG",%progbits,_ZTI5Shape,comdat
	.weak	_ZTI5Shape
	.p2align	2, 0x0
_ZTI5Shape:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTS5Shape
	.size	_ZTI5Shape, 8

	.type	_ZTS5Named,%object              @ @_ZTS5Named
	.section	.rodata._ZTS5Named,"aG",%progbits,_ZTS5Named,comdat
	.weak	_ZTS5Named
_ZTS5Named:
	.asciz	"5Named"
	.size	_ZTS5Named, 7

	.type	_ZTI5Named,%object              @ @_ZTI5Named
	.section	.data.rel.ro._ZTI5Named,"awG",%progbits,_ZTI5Named,comdat
	.weak	_ZTI5Named
	.p2align	2, 0x0
_ZTI5Named:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTS5Named
	.size	_ZTI5Named, 8

	.type	_ZTS6Square,%object             @ @_ZTS6Square
	.section	.rodata._ZTS6Square,"aG",%progbits,_ZTS6Square,comdat
	.weak	_ZTS6Square
_ZTS6Square:
	.asciz	"6Square"
	.size	_ZTS6Square, 8

	.type	_ZTI6Square,%object             @ @_ZTI6Square
	.section	.data.rel.ro._ZTI6Square,"awG",%progbits,_ZTI6Square,comdat
	.weak	_ZTI6Square
	.p2align	2, 0x0
_ZTI6Square:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS6Square
	.long	_ZTI5Shape
	.size	_ZTI6Square, 12

	.type	_ZTS5Label,%object              @ @_ZTS5Label
	.section	.rodata._ZTS5Label,"aG",%progbits,_ZTS5Label,comdat
	.weak	_ZTS5Label
_ZTS5Label:
	.asciz	"5Label"
	.size	_ZTS5Label, 7

	.type	_ZTI5Label,%object              @ @_ZTI5Label
	.section	.data.rel.ro._ZTI5Label,"awG",%progbits,_ZTI5Label,comdat
	.weak	_ZTI5Label
	.p2align	2, 0x0
_ZTI5Label:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS5Label
	.long	0                               @ 0x0
	.long	2                               @ 0x2
	.long	_ZTI6Square
	.long	2                               @ 0x2
	.long	_ZTI5Named
	.long	2050                            @ 0x802
	.size	_ZTI5Label, 32

	.type	.L.str.2,%object                @ @.str.2
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.2:
	.asciz	"%s %d %d %d\n"
	.size	.L.str.2, 13

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"-"
	.size	.L.str.3, 2

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d\n"
	.size	.L.str.4, 4

	.type	_ZTS4Root,%object               @ @_ZTS4Root
	.section	.rodata._ZTS4Root,"aG",%progbits,_ZTS4Root,comdat
	.weak	_ZTS4Root
_ZTS4Root:
	.asciz	"4Root"
	.size	_ZTS4Root, 6

	.type	_ZTI4Root,%object               @ @_ZTI4Root
	.section	.data.rel.ro._ZTI4Root,"awG",%progbits,_ZTI4Root,comdat
	.weak	_ZTI4Root
	.p2align	2, 0x0
_ZTI4Root:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTS4Root
	.size	_ZTI4Root, 8

	.type	_ZTS4Left,%object               @ @_ZTS4Left
	.section	.rodata._ZTS4Left,"aG",%progbits,_ZTS4Left,comdat
	.weak	_ZTS4Left
_ZTS4Left:
	.asciz	"4Left"
	.size	_ZTS4Left, 6

	.type	_ZTI4Left,%object               @ @_ZTI4Left
	.section	.data.rel.ro._ZTI4Left,"awG",%progbits,_ZTI4Left,comdat
	.weak	_ZTI4Left
	.p2align	2, 0x0
_ZTI4Left:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS4Left
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	_ZTI4Root
	.long	4294964227                      @ 0xfffff403
	.size	_ZTI4Left, 24

	.type	_ZTS5Right,%object              @ @_ZTS5Right
	.section	.rodata._ZTS5Right,"aG",%progbits,_ZTS5Right,comdat
	.weak	_ZTS5Right
_ZTS5Right:
	.asciz	"5Right"
	.size	_ZTS5Right, 7

	.type	_ZTI5Right,%object              @ @_ZTI5Right
	.section	.data.rel.ro._ZTI5Right,"awG",%progbits,_ZTI5Right,comdat
	.weak	_ZTI5Right
	.p2align	2, 0x0
_ZTI5Right:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS5Right
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	_ZTI4Root
	.long	4294964227                      @ 0xfffff403
	.size	_ZTI5Right, 24

	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"%d %d %d\n"
	.size	.L.str.5, 10

	.type	_ZTS4Both,%object               @ @_ZTS4Both
	.section	.rodata._ZTS4Both,"aG",%progbits,_ZTS4Both,comdat
	.weak	_ZTS4Both
_ZTS4Both:
	.asciz	"4Both"
	.size	_ZTS4Both, 6

	.type	_ZTI4Both,%object               @ @_ZTI4Both
	.section	.data.rel.ro._ZTI4Both,"awG",%progbits,_ZTI4Both,comdat
	.weak	_ZTI4Both
	.p2align	2, 0x0
_ZTI4Both:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS4Both
	.long	2                               @ 0x2
	.long	2                               @ 0x2
	.long	_ZTI4Left
	.long	2                               @ 0x2
	.long	_ZTI5Right
	.long	2050                            @ 0x802
	.size	_ZTI4Both, 32

	.type	_ZTS6Twice2,%object             @ @_ZTS6Twice2
	.section	.rodata._ZTS6Twice2,"aG",%progbits,_ZTS6Twice2,comdat
	.weak	_ZTS6Twice2
_ZTS6Twice2:
	.asciz	"6Twice2"
	.size	_ZTS6Twice2, 8

	.type	_ZTI6Twice2,%object             @ @_ZTI6Twice2
	.section	.data.rel.ro._ZTI6Twice2,"awG",%progbits,_ZTI6Twice2,comdat
	.weak	_ZTI6Twice2
	.p2align	2, 0x0
_ZTI6Twice2:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS6Twice2
	.long	_ZTI5Shape
	.size	_ZTI6Twice2, 12

	.type	_ZTS6Hidden,%object             @ @_ZTS6Hidden
	.section	.rodata._ZTS6Hidden,"aG",%progbits,_ZTS6Hidden,comdat
	.weak	_ZTS6Hidden
_ZTS6Hidden:
	.asciz	"6Hidden"
	.size	_ZTS6Hidden, 8

	.type	_ZTI6Hidden,%object             @ @_ZTI6Hidden
	.section	.data.rel.ro._ZTI6Hidden,"awG",%progbits,_ZTI6Hidden,comdat
	.weak	_ZTI6Hidden
	.p2align	2, 0x0
_ZTI6Hidden:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS6Hidden
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	_ZTI4Root
	.long	0                               @ 0x0
	.size	_ZTI6Hidden, 24

	.type	.L.str.6,%object                @ @.str.6
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.6:
	.asciz	"%s %s %s\n"
	.size	.L.str.6, 10

	.type	_ZTV6Square,%object             @ @_ZTV6Square
	.section	.data.rel.ro._ZTV6Square,"awG",%progbits,_ZTV6Square,comdat
	.weak	_ZTV6Square
	.p2align	2, 0x0
_ZTV6Square:
	.long	0
	.long	_ZTI6Square
	.long	_ZN5ShapeD2Ev
	.long	_ZN6SquareD0Ev
	.long	_ZNK6Square4areaEv
	.size	_ZTV6Square, 20

	.type	_ZTV5Shape,%object              @ @_ZTV5Shape
	.section	.data.rel.ro._ZTV5Shape,"awG",%progbits,_ZTV5Shape,comdat
	.weak	_ZTV5Shape
	.p2align	2, 0x0
_ZTV5Shape:
	.long	0
	.long	_ZTI5Shape
	.long	_ZN5ShapeD2Ev
	.long	_ZN5ShapeD0Ev
	.long	__cxa_pure_virtual
	.size	_ZTV5Shape, 20

	.type	_ZTV5Label,%object              @ @_ZTV5Label
	.section	.data.rel.ro._ZTV5Label,"awG",%progbits,_ZTV5Label,comdat
	.weak	_ZTV5Label
	.p2align	2, 0x0
_ZTV5Label:
	.long	0
	.long	_ZTI5Label
	.long	_ZN5LabelD2Ev
	.long	_ZN5LabelD0Ev
	.long	_ZNK6Square4areaEv
	.long	4294967288
	.long	_ZTI5Label
	.long	_ZThn8_N5LabelD1Ev
	.long	_ZThn8_N5LabelD0Ev
	.size	_ZTV5Label, 36

	.type	_ZTV5Named,%object              @ @_ZTV5Named
	.section	.data.rel.ro._ZTV5Named,"awG",%progbits,_ZTV5Named,comdat
	.weak	_ZTV5Named
	.p2align	2, 0x0
_ZTV5Named:
	.long	0
	.long	_ZTI5Named
	.long	_ZN5NamedD2Ev
	.long	_ZN5NamedD0Ev
	.size	_ZTV5Named, 16

	.type	.L.str.7,%object                @ @.str.7
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.7:
	.asciz	"bye %s\n"
	.size	.L.str.7, 8

	.type	_ZTV6Twice1,%object             @ @_ZTV6Twice1
	.section	.data.rel.ro._ZTV6Twice1,"awG",%progbits,_ZTV6Twice1,comdat
	.weak	_ZTV6Twice1
	.p2align	2, 0x0
_ZTV6Twice1:
	.long	0
	.long	_ZTI6Twice1
	.long	_ZN5ShapeD2Ev
	.long	_ZN6Twice1D0Ev
	.long	_ZNK6Twice14areaEv
	.size	_ZTV6Twice1, 20

	.type	_ZTS6Twice1,%object             @ @_ZTS6Twice1
	.section	.rodata._ZTS6Twice1,"aG",%progbits,_ZTS6Twice1,comdat
	.weak	_ZTS6Twice1
_ZTS6Twice1:
	.asciz	"6Twice1"
	.size	_ZTS6Twice1, 8

	.type	_ZTI6Twice1,%object             @ @_ZTI6Twice1
	.section	.data.rel.ro._ZTI6Twice1,"awG",%progbits,_ZTI6Twice1,comdat
	.weak	_ZTI6Twice1
	.p2align	2, 0x0
_ZTI6Twice1:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS6Twice1
	.long	_ZTI5Shape
	.size	_ZTI6Twice1, 12

	.type	_ZTV4Both,%object               @ @_ZTV4Both
	.section	.data.rel.ro._ZTV4Both,"awG",%progbits,_ZTV4Both,comdat
	.weak	_ZTV4Both
	.p2align	2, 0x0
_ZTV4Both:
	.long	16
	.long	0
	.long	_ZTI4Both
	.long	_ZN4BothD1Ev
	.long	_ZN4BothD0Ev
	.long	8
	.long	4294967288
	.long	_ZTI4Both
	.long	_ZThn8_N4BothD1Ev
	.long	_ZThn8_N4BothD0Ev
	.long	4294967280
	.long	4294967280
	.long	_ZTI4Both
	.long	_ZTv0_n12_N4BothD1Ev
	.long	_ZTv0_n12_N4BothD0Ev
	.size	_ZTV4Both, 60

	.type	_ZTV3Two,%object                @ @_ZTV3Two
	.section	.data.rel.ro._ZTV3Two,"awG",%progbits,_ZTV3Two,comdat
	.weak	_ZTV3Two
	.p2align	2, 0x0
_ZTV3Two:
	.long	0
	.long	_ZTI3Two
	.long	_ZN3TwoD2Ev
	.long	_ZN3TwoD0Ev
	.long	_ZNK6Twice14areaEv
	.long	4294967292
	.long	_ZTI3Two
	.long	_ZThn4_N3TwoD1Ev
	.long	_ZThn4_N3TwoD0Ev
	.long	_ZNK6Twice24areaEv
	.size	_ZTV3Two, 40

	.type	_ZTS3Two,%object                @ @_ZTS3Two
	.section	.rodata._ZTS3Two,"aG",%progbits,_ZTS3Two,comdat
	.weak	_ZTS3Two
_ZTS3Two:
	.asciz	"3Two"
	.size	_ZTS3Two, 5

	.type	_ZTI3Two,%object                @ @_ZTI3Two
	.section	.data.rel.ro._ZTI3Two,"awG",%progbits,_ZTI3Two,comdat
	.weak	_ZTI3Two
	.p2align	2, 0x0
_ZTI3Two:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS3Two
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	_ZTI6Twice1
	.long	2                               @ 0x2
	.long	_ZTI6Twice2
	.long	1026                            @ 0x402
	.size	_ZTI3Two, 32

	.type	_ZTV6Hidden,%object             @ @_ZTV6Hidden
	.section	.data.rel.ro._ZTV6Hidden,"awG",%progbits,_ZTV6Hidden,comdat
	.weak	_ZTV6Hidden
	.p2align	2, 0x0
_ZTV6Hidden:
	.long	0
	.long	_ZTI6Hidden
	.long	_ZN4RootD2Ev
	.long	_ZN6HiddenD0Ev
	.long	_ZN6Hidden1fEv
	.size	_ZTV6Hidden, 20

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _Z4morev
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTS5Shape
	.addrsig_sym _ZTI5Shape
	.addrsig_sym _ZTS5Named
	.addrsig_sym _ZTI5Named
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS6Square
	.addrsig_sym _ZTI6Square
	.addrsig_sym _ZTVN10__cxxabiv121__vmi_class_type_infoE
	.addrsig_sym _ZTS5Label
	.addrsig_sym _ZTI5Label
	.addrsig_sym _ZTS4Root
	.addrsig_sym _ZTI4Root
	.addrsig_sym _ZTS4Left
	.addrsig_sym _ZTI4Left
	.addrsig_sym _ZTS5Right
	.addrsig_sym _ZTI5Right
	.addrsig_sym _ZTS4Both
	.addrsig_sym _ZTI4Both
	.addrsig_sym _ZTS6Twice2
	.addrsig_sym _ZTI6Twice2
	.addrsig_sym _ZTS6Hidden
	.addrsig_sym _ZTI6Hidden
	.addrsig_sym _ZSt7nothrow
	.addrsig_sym _ZTS6Twice1
	.addrsig_sym _ZTI6Twice1
	.addrsig_sym _ZTS3Two
	.addrsig_sym _ZTI3Two
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
