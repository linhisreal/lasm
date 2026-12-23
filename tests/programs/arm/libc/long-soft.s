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
	.file	"long.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#84
	sub	sp, sp, #84
	ldr	r11, .LCPI0_0
	movw	r8, #32768
	movw	r9, #0
	movw	r10, #0
.LPC0_0:
	add	r11, pc, r11
	mov	r5, #0
	movt	r8, #16436
	movt	r9, #15248
	movt	r10, #32752
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r4, .LCPI0_1
.LPC0_1:
	add	r4, pc, r4
	ldr	r1, [r4, -r5, lsl #3]!
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	printf
	ldr	r6, [r4, #4]
	mov	r0, #0
	mov	r1, #0
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_24
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_3:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	mov	r1, #-2147483648
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r7, r0
	mov	r4, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_25
@ %bb.4:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r7
	mov	r3, r4
	bl	printf
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16344
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_26
@ %bb.6:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_7:                                @   in Loop: Header=BB0_1 Depth=1
	movw	r1, #0
	mov	r0, #0
	movt	r1, #49128
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_27
@ %bb.8:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_9:                                @   in Loop: Header=BB0_1 Depth=1
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16368
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_28
@ %bb.10:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_11:                               @   in Loop: Header=BB0_1 Depth=1
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16369
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_29
@ %bb.12:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_13:                               @   in Loop: Header=BB0_1 Depth=1
	movw	r1, #0
	mov	r0, #0
	movt	r1, #49156
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_30
@ %bb.14:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_15:                               @   in Loop: Header=BB0_1 Depth=1
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16413
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_31
@ %bb.16:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_17:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	mov	r1, r8
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_32
@ %bb.18:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_19:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	mov	r1, r9
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_33
@ %bb.20:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_21:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	mov	r1, r10
	blx	r6
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_34
@ %bb.22:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r4
	mov	r3, r7
	bl	printf
.LBB0_23:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #10
	bl	putchar
	sub	r5, r5, #1
	cmn	r5, #34
	bne	.LBB0_1
	b	.LBB0_35
.LBB0_24:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_3
.LBB0_25:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_5
.LBB0_26:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_7
.LBB0_27:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_9
.LBB0_28:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_11
.LBB0_29:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_13
.LBB0_30:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_9
.LPC0_9:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_15
.LBB0_31:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_17
.LBB0_32:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_19
.LBB0_33:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_21
.LBB0_34:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_23
.LBB0_35:
	ldr	r11, .LCPI0_14
	mov	r0, #0
	ldr	r6, .LCPI0_15
	mov	r10, #11
.LPC0_14:
	add	r11, pc, r11
.LPC0_15:
	add	r6, pc, r6
	b	.LBB0_37
.LBB0_36:                               @   in Loop: Header=BB0_37 Depth=1
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	add	r0, r0, #1
	cmp	r0, #9
	beq	.LBB0_42
.LBB0_37:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_38 Depth 2
	ldr	r4, .LCPI0_16
	str	r0, [sp, #12]                   @ 4-byte Spill
.LPC0_16:
	add	r4, pc, r4
	ldr	r1, [r4, r0, lsl #3]!
	ldr	r0, .LCPI0_17
.LPC0_17:
	add	r0, pc, r0
	bl	printf
	ldr	r9, [r4, #4]
	mov	r4, r11
	mov	r8, #0
.LBB0_38:                               @   Parent Loop BB0_37 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	add	r0, r8, r8, lsl #1
	mov	r2, #117
	add	r0, r0, #5
	uxtb	r1, r0
	smulbb	r1, r1, r2
	sub	r2, r0, r1, lsr #8
	uxtb	r2, r2
	lsr	r2, r2, #1
	add	r1, r2, r1, lsr #8
	lsr	r1, r1, #3
	mls	r0, r1, r10, r0
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	blx	r9
	mov	r2, r0
	mov	r3, r1
	mov	r7, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_41
@ %bb.39:                               @   in Loop: Header=BB0_38 Depth=2
	mov	r0, r6
	mov	r2, r7
	mov	r3, r5
	bl	printf
.LBB0_40:                               @   in Loop: Header=BB0_38 Depth=2
	add	r8, r8, #1
	add	r4, r4, #8
	cmp	r8, #11
	bne	.LBB0_38
	b	.LBB0_36
.LBB0_41:                               @   in Loop: Header=BB0_38 Depth=2
	ldr	r0, .LCPI0_18
.LPC0_18:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_40
.LBB0_42:
	movw	r3, #49152
	movw	r0, #0
	movt	r3, #16452
	movt	r0, #16413
	mov	r2, #0
	movw	r7, #0
	strd	r2, r3, [sp, #72]
	movw	r3, #0
	movt	r3, #16392
	movt	r7, #49120
	strd	r2, r3, [sp, #64]
	mov	r3, r0
	movw	r0, #0
	strd	r2, r3, [sp, #56]
	movt	r0, #16368
	mov	r3, r0
	strd	r2, r3, [sp, #48]
                                        @ kill: def $r2 killed $r2 killed $r2_r3
	mov	r3, r7
	ldrd	r0, r1, [sp, #48]
	bl	__aeabi_dmul
	bl	lgammal
	ldr	r0, .LCPI0_19
.LPC0_19:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	ldr	r0, .LCPI0_20
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	ldrd	r0, r1, [sp, #72]
	eor	r3, r1, #-2147483648
	add	r2, sp, #44
                                        @ kill: def $r0 killed $r0 killed $r0_r1
	mov	r1, r3
	bl	frexpl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_69
@ %bb.43:
	ldr	r0, .LCPI0_22
	mov	r2, r4
	mov	r3, r5
.LPC0_22:
	add	r0, pc, r0
	bl	printf
.LBB0_44:
	ldrd	r0, r1, [sp, #72]
	eor	r3, r1, #-2147483648
	add	r2, sp, #32
                                        @ kill: def $r0 killed $r0 killed $r0_r1
	mov	r1, r3
	bl	modfl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_70
@ %bb.45:
	ldr	r0, .LCPI0_24
	mov	r2, r4
	mov	r3, r5
.LPC0_24:
	add	r0, pc, r0
	bl	printf
.LBB0_46:
	ldr	r4, [sp, #32]
	ldr	r5, [sp, #36]
	mov	r0, r4
	mov	r2, r4
	mov	r1, r5
	mov	r3, r5
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_71
@ %bb.47:
	ldr	r0, .LCPI0_26
	mov	r2, r4
	mov	r3, r5
.LPC0_26:
	add	r0, pc, r0
	bl	printf
.LBB0_48:
	ldrd	r0, r1, [sp, #64]
	mov	r2, #0
	mov	r3, #1069547520
	bl	__aeabi_dmul
	ldr	r4, [sp, #44]
	bl	ilogbl
	mov	r2, r0
	ldr	r0, .LCPI0_27
	mov	r1, r4
.LPC0_27:
	add	r0, pc, r0
	bl	printf
	ldrd	r0, r1, [sp, #64]
	movw	r3, #0
	movt	r3, #16352
	mov	r2, #0
	bl	__aeabi_dmul
	movw	r2, #64636
	movt	r2, #65535
	bl	ldexpl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_72
@ %bb.49:
	ldr	r0, .LCPI0_29
	mov	r2, r4
	mov	r3, r5
.LPC0_29:
	add	r0, pc, r0
	bl	printf
.LBB0_50:
	ldrd	r0, r1, [sp, #64]
	movw	r3, #0
	movt	r3, #16352
	mov	r2, #0
	bl	__aeabi_dmul
	mov	r2, #100
	bl	scalblnl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_73
@ %bb.51:
	ldr	r0, .LCPI0_31
	mov	r2, r4
	mov	r3, r5
.LPC0_31:
	add	r0, pc, r0
	bl	printf
.LBB0_52:
	ldrd	r0, r1, [sp, #72]
	add	r7, sp, #40
	ldrd	r2, r3, [sp, #64]
	str	r7, [sp]
	bl	remquol
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_74
@ %bb.53:
	ldr	r0, .LCPI0_33
	mov	r2, r4
	mov	r3, r5
.LPC0_33:
	add	r0, pc, r0
	bl	printf
.LBB0_54:
	ldr	r1, [sp, #40]
	ldr	r0, .LCPI0_34
.LPC0_34:
	add	r0, pc, r0
	bl	printf
	ldrd	r0, r1, [sp, #48]
	movw	r3, #27136
	movt	r3, #16632
	mov	r2, #0
	bl	__aeabi_dmul
	add	r2, sp, #24
	add	r3, sp, #16
	bl	sincosl
	ldr	r4, [sp, #24]
	ldr	r5, [sp, #28]
	mov	r0, r4
	mov	r2, r4
	mov	r1, r5
	mov	r3, r5
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_75
@ %bb.55:
	ldr	r0, .LCPI0_36
	mov	r2, r4
	mov	r3, r5
.LPC0_36:
	add	r0, pc, r0
	bl	printf
.LBB0_56:
	ldr	r4, [sp, #16]
	ldr	r5, [sp, #20]
	mov	r0, r4
	mov	r2, r4
	mov	r1, r5
	mov	r3, r5
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_76
@ %bb.57:
	ldr	r0, .LCPI0_38
	mov	r2, r4
	mov	r3, r5
.LPC0_38:
	add	r0, pc, r0
	bl	printf
.LBB0_58:
	ldrd	r0, r1, [sp, #48]
	mov	r2, #1000
	bl	ldexpl
	bl	sinl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_77
@ %bb.59:
	ldr	r0, .LCPI0_40
	mov	r2, r4
	mov	r3, r5
.LPC0_40:
	add	r0, pc, r0
	bl	printf
.LBB0_60:
	ldrd	r2, r3, [sp, #56]
	mov	r0, #3
	bl	jnl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_78
@ %bb.61:
	ldr	r0, .LCPI0_42
	mov	r2, r4
	mov	r3, r5
.LPC0_42:
	add	r0, pc, r0
	bl	printf
.LBB0_62:
	ldrd	r2, r3, [sp, #56]
	mov	r0, #20
	bl	jnl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_79
@ %bb.63:
	ldr	r0, .LCPI0_44
	mov	r2, r4
	mov	r3, r5
.LPC0_44:
	add	r0, pc, r0
	bl	printf
.LBB0_64:
	ldrd	r2, r3, [sp, #56]
	mov	r0, #4
	bl	ynl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_80
@ %bb.65:
	ldr	r0, .LCPI0_46
	mov	r2, r4
	mov	r3, r5
.LPC0_46:
	add	r0, pc, r0
	bl	printf
.LBB0_66:
	movw	r3, #16384
	mvn	r0, #2
	movt	r3, #16462
	mov	r2, #0
	bl	ynl
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_81
@ %bb.67:
	ldr	r0, .LCPI0_48
	mov	r2, r4
	mov	r3, r5
.LPC0_48:
	add	r0, pc, r0
	bl	printf
.LBB0_68:
	ldrd	r0, r1, [sp, #48]
	mov	r2, #0
	mov	r3, #1073741824
	mov	r8, #0
	bl	nextafterl
	movw	r5, #0
	mov	r2, #0
	movt	r5, #16368
	mov	r3, r5
	bl	__aeabi_dcmpgt
	mov	r4, r0
	ldrd	r0, r1, [sp, #48]
	mov	r2, #0
	mov	r3, #1073741824
	bl	nextafterl
	mov	r2, #0
	mov	r3, #0
	bl	nextafterl
	mov	r2, #0
	mov	r3, r5
	bl	__aeabi_dcmpeq
	cmp	r4, #0
	mov	r2, r0
	movwne	r4, #1
	cmp	r0, #0
	ldr	r0, .LCPI0_49
	movwne	r2, #1
	mov	r1, r4
.LPC0_49:
	add	r0, pc, r0
	bl	printf
	ldrd	r0, r1, [sp, #48]
	mov	r2, #0
	mov	r3, #1073741824
	bl	nexttoward
	mov	r5, r0
	mov	r6, r1
	ldrd	r0, r1, [sp, #48]
	bl	__aeabi_d2f
	movw	r4, #0
	mov	r2, #0
	movt	r4, #16352
	mov	r3, r4
	bl	nexttowardf
	bl	__aeabi_f2d
	strd	r0, r1, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_50
	mov	r3, r6
.LPC0_50:
	add	r0, pc, r0
	bl	printf
	ldrd	r0, r1, [sp, #48]
	movw	r3, #0
	movt	r3, #15728
	mov	r2, #0
	bl	__aeabi_dadd
	mov	r5, r0
	mov	r6, r1
	ldrd	r0, r1, [sp, #48]
	movw	r3, #0
	movt	r3, #48496
	mov	r2, #0
	bl	__aeabi_dadd
	movw	r9, #0
	mov	r2, r0
	mov	r3, r1
	movt	r9, #49136
	mov	r0, r5
	mov	r1, r6
	strd	r8, r9, [sp]
	bl	fma
	movw	r3, #0
	mov	r2, #0
	movt	r3, #47856
	bl	__aeabi_dcmpeq
	mov	r5, r0
	cmp	r0, #0
	ldrd	r0, r1, [sp, #64]
	movw	r3, #0
	movt	r3, #49120
	mov	r2, #0
	movwne	r5, #1
	bl	__aeabi_dmul
	bl	lroundl
	mov	r6, r0
	ldrd	r0, r1, [sp, #64]
	mov	r2, #0
	mov	r3, r4
	bl	__aeabi_dmul
	bl	lrintl
	mov	r3, r0
	ldr	r0, .LCPI0_51
	mov	r1, r5
	mov	r2, r6
.LPC0_51:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #84
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_69:
	ldr	r0, .LCPI0_21
.LPC0_21:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_44
.LBB0_70:
	ldr	r0, .LCPI0_23
.LPC0_23:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_46
.LBB0_71:
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_48
.LBB0_72:
	ldr	r0, .LCPI0_28
.LPC0_28:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_50
.LBB0_73:
	ldr	r0, .LCPI0_30
.LPC0_30:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_52
.LBB0_74:
	ldr	r0, .LCPI0_32
.LPC0_32:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_54
.LBB0_75:
	ldr	r0, .LCPI0_35
.LPC0_35:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_56
.LBB0_76:
	ldr	r0, .LCPI0_37
.LPC0_37:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_58
.LBB0_77:
	ldr	r0, .LCPI0_39
.LPC0_39:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_60
.LBB0_78:
	ldr	r0, .LCPI0_41
.LPC0_41:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_62
.LBB0_79:
	ldr	r0, .LCPI0_43
.LPC0_43:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_64
.LBB0_80:
	ldr	r0, .LCPI0_45
.LPC0_45:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_66
.LBB0_81:
	ldr	r0, .LCPI0_47
.LPC0_47:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_68
	.p2align	2
@ %bb.82:
.LCPI0_0:
	.long	.L.str.43-(.LPC0_0+8)
.LCPI0_1:
	.long	one-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.42-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.42-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.42-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.42-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.42-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.42-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.42-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.42-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.42-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.42-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.42-(.LPC0_13+8)
.LCPI0_14:
	.long	main.in-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.43-(.LPC0_15+8)
.LCPI0_16:
	.long	two-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.42-(.LPC0_18+8)
.LCPI0_19:
.Ltmp0:
	.long	signgam(GOT_PREL)-((.LPC0_19+8)-.Ltmp0)
.LCPI0_20:
	.long	.L.str.2-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.42-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.43-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.42-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.43-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.42-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.43-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.3-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.42-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.43-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.42-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.43-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.42-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.43-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.4-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.42-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.43-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.42-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.43-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.42-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.43-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.42-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.43-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.42-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.43-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.42-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.43-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.42-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.43-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.5-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.6-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.7-(.LPC0_51+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	main.in,%object                 @ @main.in
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
main.in:
	.long	0                               @ double 0
	.long	0
	.long	0                               @ double -0
	.long	2147483648
	.long	0                               @ double 0.375
	.long	1071120384
	.long	0                               @ double -0.75
	.long	3219652608
	.long	0                               @ double 1
	.long	1072693248
	.long	0                               @ double 1.0625
	.long	1072758784
	.long	0                               @ double -2.5
	.long	3221487616
	.long	0                               @ double 7.25
	.long	1075642368
	.long	0                               @ double 20.5
	.long	1077182464
	.long	0                               @ double 8.4703294725430034E-22
	.long	999292928
	.long	0                               @ double +Inf
	.long	2146435072
	.size	main.in, 88

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%s"
	.size	.L.str, 3

	.type	one,%object                     @ @one
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
one:
	.long	.L.str.8
	.long	expl
	.long	.L.str.9
	.long	expm1l
	.long	.L.str.10
	.long	exp2l
	.long	.L.str.11
	.long	logl
	.long	.L.str.12
	.long	log2l
	.long	.L.str.13
	.long	log10l
	.long	.L.str.14
	.long	log1pl
	.long	.L.str.15
	.long	sinl
	.long	.L.str.16
	.long	cosl
	.long	.L.str.17
	.long	tanl
	.long	.L.str.18
	.long	asinl
	.long	.L.str.19
	.long	acosl
	.long	.L.str.20
	.long	atanl
	.long	.L.str.21
	.long	sinhl
	.long	.L.str.22
	.long	coshl
	.long	.L.str.23
	.long	tanhl
	.long	.L.str.24
	.long	asinhl
	.long	.L.str.25
	.long	acoshl
	.long	.L.str.26
	.long	atanhl
	.long	.L.str.27
	.long	cbrtl
	.long	.L.str.28
	.long	erfl
	.long	.L.str.29
	.long	erfcl
	.long	.L.str.30
	.long	tgammal
	.long	.L.str.31
	.long	lgammal
	.long	.L.str.32
	.long	sqrtl
	.long	.L.str.33
	.long	j0l
	.long	.L.str.34
	.long	j1l
	.long	.L.str.35
	.long	y0l
	.long	.L.str.36
	.long	y1l
	.long	.L.str.37
	.long	rintl
	.long	.L.str.38
	.long	nearbyintl
	.long	.L.str.39
	.long	roundl
	.long	.L.str.40
	.long	roundevenl
	.long	.L.str.41
	.long	logbl
	.size	one, 272

	.type	two,%object                     @ @two
	.p2align	2, 0x0
two:
	.long	.L.str.44
	.long	atan2l
	.long	.L.str.45
	.long	powl
	.long	.L.str.46
	.long	hypotl
	.long	.L.str.47
	.long	fmodl
	.long	.L.str.48
	.long	remainderl
	.long	.L.str.49
	.long	fdiml
	.long	.L.str.50
	.long	fminl
	.long	.L.str.51
	.long	fmaxl
	.long	.L.str.52
	.long	copysignl
	.size	two, 72

	.type	.L.str.2,%object                @ @.str.2
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.2:
	.asciz	"signgam %d\n"
	.size	.L.str.2, 12

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	" %d %d"
	.size	.L.str.3, 7

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	" %d\n"
	.size	.L.str.4, 5

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	" %d %d\n"
	.size	.L.str.5, 8

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%a %a\n"
	.size	.L.str.6, 7

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"%d %ld %ld\n"
	.size	.L.str.7, 12

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"expl"
	.size	.L.str.8, 5

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"expm1l"
	.size	.L.str.9, 7

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"exp2l"
	.size	.L.str.10, 6

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"logl"
	.size	.L.str.11, 5

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"log2l"
	.size	.L.str.12, 6

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"log10l"
	.size	.L.str.13, 7

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"log1pl"
	.size	.L.str.14, 7

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"sinl"
	.size	.L.str.15, 5

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"cosl"
	.size	.L.str.16, 5

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"tanl"
	.size	.L.str.17, 5

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"asinl"
	.size	.L.str.18, 6

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"acosl"
	.size	.L.str.19, 6

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"atanl"
	.size	.L.str.20, 6

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"sinhl"
	.size	.L.str.21, 6

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"coshl"
	.size	.L.str.22, 6

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"tanhl"
	.size	.L.str.23, 6

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"asinhl"
	.size	.L.str.24, 7

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"acoshl"
	.size	.L.str.25, 7

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"atanhl"
	.size	.L.str.26, 7

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"cbrtl"
	.size	.L.str.27, 6

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"erfl"
	.size	.L.str.28, 5

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"erfcl"
	.size	.L.str.29, 6

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"tgammal"
	.size	.L.str.30, 8

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"lgammal"
	.size	.L.str.31, 8

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"sqrtl"
	.size	.L.str.32, 6

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"j0l"
	.size	.L.str.33, 4

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"j1l"
	.size	.L.str.34, 4

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"y0l"
	.size	.L.str.35, 4

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"y1l"
	.size	.L.str.36, 4

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"rintl"
	.size	.L.str.37, 6

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"nearbyintl"
	.size	.L.str.38, 11

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"roundl"
	.size	.L.str.39, 7

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"roundevenl"
	.size	.L.str.40, 11

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"logbl"
	.size	.L.str.41, 6

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	" nan"
	.size	.L.str.42, 5

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	" %.13Lg"
	.size	.L.str.43, 8

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"atan2l"
	.size	.L.str.44, 7

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"powl"
	.size	.L.str.45, 5

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"hypotl"
	.size	.L.str.46, 7

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"fmodl"
	.size	.L.str.47, 6

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"remainderl"
	.size	.L.str.48, 11

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"fdiml"
	.size	.L.str.49, 6

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"fminl"
	.size	.L.str.50, 6

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"fmaxl"
	.size	.L.str.51, 6

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"copysignl"
	.size	.L.str.52, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym lgammal
	.addrsig_sym sinl
	.addrsig_sym expl
	.addrsig_sym expm1l
	.addrsig_sym exp2l
	.addrsig_sym logl
	.addrsig_sym log2l
	.addrsig_sym log10l
	.addrsig_sym log1pl
	.addrsig_sym cosl
	.addrsig_sym tanl
	.addrsig_sym asinl
	.addrsig_sym acosl
	.addrsig_sym atanl
	.addrsig_sym sinhl
	.addrsig_sym coshl
	.addrsig_sym tanhl
	.addrsig_sym asinhl
	.addrsig_sym acoshl
	.addrsig_sym atanhl
	.addrsig_sym cbrtl
	.addrsig_sym erfl
	.addrsig_sym erfcl
	.addrsig_sym tgammal
	.addrsig_sym sqrtl
	.addrsig_sym j0l
	.addrsig_sym j1l
	.addrsig_sym y0l
	.addrsig_sym y1l
	.addrsig_sym rintl
	.addrsig_sym nearbyintl
	.addrsig_sym roundl
	.addrsig_sym roundevenl
	.addrsig_sym logbl
	.addrsig_sym atan2l
	.addrsig_sym powl
	.addrsig_sym hypotl
	.addrsig_sym fmodl
	.addrsig_sym remainderl
	.addrsig_sym fdiml
	.addrsig_sym fminl
	.addrsig_sym fmaxl
	.addrsig_sym copysignl
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
