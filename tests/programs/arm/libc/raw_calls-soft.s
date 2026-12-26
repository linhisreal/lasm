# exit: 3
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
	.file	"raw_calls.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#172
	sub	sp, sp, #172
	mov	r0, #0
	mov	r7, #199
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	cmn	r0, #1
	mov	r0, #0
	mov	r6, #10
	movwgt	r0, #1
	add	r11, sp, #144
	orr	r0, r0, #48
	strb	r0, [sp, #166]
	mov	r0, #2
	add	r8, r11, #22
	str	r0, [sp, #140]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	strb	r6, [sp, #167]
	add	r1, sp, #120
	str	r8, [sp, #136]
	mov	r7, #146
	ldr	lr, .LCPI0_77
	mov	r2, #3
	str	r0, [sp, #124]
	movw	r10, #52429
.LPC0_0:
	add	lr, pc, lr
	str	lr, [sp, #128]
	ldr	r0, .LCPI0_78
	movt	r10, #52428
.LPC0_1:
	add	r0, pc, r0
	str	r0, [sp, #120]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #0
	mov	r7, #122
	ldr	r12, .LCPI0_79
	mov	r1, #0
.LPC0_2:
	add	r12, pc, r12
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	rsbmi	r2, r0, #0
	mov	r1, #22
	strb	r6, [sp, #167]
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [r11, r1]
	sub	r1, r1, #1
	bhi	.LBB0_1
@ %bb.2:
	cmn	r0, #1
	ble	.LBB0_4
@ %bb.3:
	add	r1, r1, #1
	b	.LBB0_5
.LBB0_4:
	mov	r0, #45
	strb	r0, [r11, r1]
.LBB0_5:
	mov	r0, #1
	str	lr, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #5
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_80
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_3:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, r11, r1
	str	r0, [sp, #136]
	add	r1, sp, #120
	mov	r0, #1
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #166
	mov	r6, #0
	mov	r0, #2608
	strh	r0, [r1]
	str	r12, [sp, #120]
.LBB0_6:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r0, [r12, r6]
	add	r6, r6, #1
	cmp	r0, #0
	bne	.LBB0_6
@ %bb.7:
	mov	r0, #2
	str	r8, [sp, #136]
	str	r0, [sp, #140]
	mov	r0, #1
	str	r0, [sp, #132]
	sub	r0, r6, #1
	str	r0, [sp, #124]
	mov	r0, #1
	str	lr, [sp, #128]
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r2, #0
	add	r0, sp, #112
	movw	r7, #359
	mov	r1, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_8:                                @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [r11, r1]
	sub	r1, r1, #1
	bhi	.LBB0_8
@ %bb.9:
	cmn	r0, #1
	str	r8, [sp, #4]                    @ 4-byte Spill
	ble	.LBB0_11
@ %bb.10:
	add	r1, r1, #1
	b	.LBB0_12
.LBB0_11:
	mov	r0, #45
	strb	r0, [r11, r1]
.LBB0_12:
	mov	r8, #1
	mov	r12, #4
	str	r8, [sp, #132]
	mov	r7, #146
	str	lr, [sp, #128]
	mov	r2, #3
	str	r12, [sp, #124]
	mov	r3, #0
	ldr	r0, .LCPI0_81
	mov	r4, #0
	mov	r5, #0
	mov	r6, #0
.LPC0_4:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, r11, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	@APP
	svc	#0
	@NO_APP
	mov	r9, #2
	mov	r7, #2
	mov	r0, #0
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	bne	.LBB0_19
@ %bb.13:
	str	r0, [sp]                        @ 4-byte Spill
	mov	r7, #146
	ldr	r0, .LCPI0_82
.LPC0_5:
	ldr	r0, [pc, r0]
	str	r0, [sp, #96]
	ldr	r0, .LCPI0_83
.LPC0_6:
	add	r0, pc, r0
	ldmib	r0, {r1, r2}
	ldr	r0, [r0, #12]
	str	r0, [sp, #108]
	str	r2, [sp, #104]
	mov	r2, #2
	str	r1, [sp, #100]
	add	r1, sp, #96
	ldr	r0, [sp, #116]
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_14:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r11, r1]
	sub	r1, r1, #1
	bhi	.LBB0_14
@ %bb.15:
	cmn	r0, #1
	ble	.LBB0_17
@ %bb.16:
	add	r1, r1, #1
	b	.LBB0_18
.LBB0_17:
	mov	r0, #45
	strb	r0, [r11, r1]
.LBB0_18:
	mov	r0, #1
	mov	r7, #146
	str	r0, [sp, #132]
	mov	r0, #12
	ldr	lr, .LCPI0_84
	mov	r2, #3
	str	r0, [sp, #124]
	mov	r3, #0
.LPC0_7:
	add	lr, pc, lr
	str	lr, [sp, #128]
	ldr	r0, .LCPI0_85
	mov	r4, #0
	mov	r5, #0
	mov	r12, #4
.LPC0_8:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, r11, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	@APP
	svc	#0
	@NO_APP
	mov	r7, #248
	mov	r1, #0
	mov	r0, #7
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r8, #1
	mov	r9, #2
	ldr	r0, [sp]                        @ 4-byte Reload
.LBB0_19:
	str	r6, [sp, #92]
	add	r1, sp, #92
	mov	r7, #114
	mov	r6, r0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	str	r9, [sp, #140]
	sub	r0, r0, r6
	strb	r1, [sp, #167]
	clz	r0, r0
	str	r8, [sp, #132]
	str	lr, [sp, #128]
	add	r1, sp, #120
	lsr	r0, r0, #5
	str	r12, [sp, #124]
	orr	r0, r0, #48
	strb	r0, [sp, #166]
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	mov	r7, #146
	str	r0, [sp, #136]
	mov	r2, #3
	ldr	r0, .LCPI0_86
.LPC0_9:
	add	r0, pc, r0
	str	r0, [sp, #120]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r1, [sp, #92]
	mov	r0, #10
	strb	r0, [sp, #167]
	mov	r0, #22
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_20:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [r11, r0]
	sub	r0, r0, #1
	bhi	.LBB0_20
@ %bb.21:
	ldr	r2, .LCPI0_87
	cmn	r1, #1
	ldr	r12, [sp, #4]                   @ 4-byte Reload
.LPC0_10:
	add	r2, pc, r2
	ble	.LBB0_23
@ %bb.22:
	add	r0, r0, #1
	b	.LBB0_24
.LBB0_23:
	mov	r1, #45
	strb	r1, [r11, r0]
.LBB0_24:
	mov	r1, #1
	str	r2, [sp, #128]
	str	r1, [sp, #132]
	mov	r1, #6
	str	r1, [sp, #124]
	mov	r7, #146
	ldr	r1, .LCPI0_88
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_11:
	add	r1, pc, r1
	str	r1, [sp, #120]
	rsb	r1, r0, #24
	add	r0, r11, r0
	str	r1, [sp, #140]
	add	r1, sp, #120
	str	r0, [sp, #136]
	mov	r0, #1
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	mov	r9, #3
	mov	r0, #9
	str	r0, [sp, #108]
	add	lr, sp, #72
	str	r9, [sp, #100]
	add	r9, sp, #88
	str	r6, [sp, #88]
	mov	r7, #6
	strh	r6, [sp, #80]
	mov	r1, #0
	str	r6, [sp, #76]
	mov	r2, #0
	str	r6, [sp, #72]
	str	lr, [sp, #104]
	str	r9, [sp, #96]
	ldr	r0, [sp, #116]
	@APP
	svc	#0
	@NO_APP
	mov	r2, #2
	add	r1, sp, #96
	ldr	r0, [sp, #112]
	mov	r7, #145
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r11, r1]
	sub	r1, r1, #1
	bhi	.LBB0_25
@ %bb.26:
	cmn	r0, #1
	ble	.LBB0_28
@ %bb.27:
	add	r1, r1, #1
	b	.LBB0_29
.LBB0_28:
	mov	r0, #45
	strb	r0, [r11, r1]
.LBB0_29:
	mov	r0, #1
	mov	r7, #146
	str	r0, [sp, #132]
	mov	r2, #3
	ldr	r0, .LCPI0_89
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
.LPC0_12:
	add	r0, pc, r0
	str	r0, [sp, #128]
	mov	r0, #5
	mov	r6, #0
	str	r0, [sp, #124]
	ldr	r0, .LCPI0_90
.LPC0_13:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, r11, r1
	str	r0, [sp, #136]
	add	r1, sp, #120
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #166
	str	r9, [sp, #120]
	movw	r0, #2609
	strh	r0, [r1]
.LBB0_30:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r0, [r9, r6]
	add	r6, r6, #1
	cmp	r0, #0
	bne	.LBB0_30
@ %bb.31:
	mov	r0, #2
	str	r12, [sp, #136]
	str	r0, [sp, #140]
	mov	r0, #1
	str	r0, [sp, #132]
	sub	r0, r6, #1
	ldr	r9, .LCPI0_91
	add	r1, sp, #120
	str	r0, [sp, #124]
	mov	r0, #1
.LPC0_14:
	add	r9, pc, r9
	str	r9, [sp, #128]
	mov	r7, #146
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #166
	mov	r6, #0
	movw	r0, #2610
	strh	r0, [r1]
	str	lr, [sp, #120]
.LBB0_32:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r0, [lr, r6]
	add	r6, r6, #1
	cmp	r0, #0
	bne	.LBB0_32
@ %bb.33:
	mov	r0, #1
	str	r12, [sp, #136]
	str	r0, [sp, #132]
	sub	r0, r6, #1
	str	r0, [sp, #124]
	mov	r0, #2
	str	r0, [sp, #140]
	mov	r0, #1
	str	r9, [sp, #128]
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r2, #2
	ldr	r0, [sp, #112]
	add	r1, sp, #96
	mov	r7, #145
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_34:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [r11, r1]
	sub	r1, r1, #1
	bhi	.LBB0_34
@ %bb.35:
	cmn	r0, #1
	ble	.LBB0_37
@ %bb.36:
	add	r1, r1, #1
	b	.LBB0_38
.LBB0_37:
	mov	r0, #45
	strb	r0, [r11, r1]
.LBB0_38:
	mov	r6, #1
	mov	r0, #3
	str	r6, [sp, #132]
	mov	r7, #146
	str	r9, [sp, #128]
	mov	r2, #3
	str	r0, [sp, #124]
	mov	r3, #0
	ldr	r0, .LCPI0_92
	mov	r4, #0
	mov	r5, #0
	mov	lr, #2
.LPC0_15:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, r11, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	@APP
	svc	#0
	@NO_APP
	mov	r7, #2
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	bne	.LBB0_40
@ %bb.39:
	mov	r9, r0
	mov	r0, #0
	mov	r7, #20
	@APP
	svc	#0
	@NO_APP
	mov	r1, #15
	mov	r7, #37
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #166
	mov	r0, #2608
	mov	r7, #146
	strh	r0, [r1]
	add	r0, sp, #132
	stm	r0, {r6, r12, lr}
	add	r1, sp, #120
	mov	r2, #3
	ldr	r0, .LCPI0_93
.LPC0_16:
	add	r0, pc, r0
	str	r0, [sp, #128]
	mov	r0, #8
	str	r0, [sp, #124]
	ldr	r0, .LCPI0_94
.LPC0_17:
	add	r0, pc, r0
	str	r0, [sp, #120]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r9
	ldr	r9, .LCPI0_95
.LPC0_18:
	add	r9, pc, r9
.LBB0_40:
	add	r1, sp, #92
	mov	r7, #114
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	ldr	r1, [sp, #92]
	mov	r0, #10
	strb	r0, [sp, #167]
	mov	r0, #22
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [r11, r0]
	sub	r0, r0, #1
	bhi	.LBB0_41
@ %bb.42:
	cmn	r1, #1
	ble	.LBB0_44
@ %bb.43:
	add	r0, r0, #1
	b	.LBB0_45
.LBB0_44:
	mov	r1, #45
	strb	r1, [r11, r0]
.LBB0_45:
	mov	r1, #1
	str	r9, [sp, #128]
	str	r1, [sp, #132]
	mov	r1, #9
	str	r1, [sp, #124]
	mov	r7, #146
	ldr	r1, .LCPI0_96
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_19:
	add	r1, pc, r1
	str	r1, [sp, #120]
	rsb	r1, r0, #24
	add	r0, r11, r0
	str	r1, [sp, #140]
	add	r1, sp, #120
	str	r0, [sp, #136]
	mov	r0, #1
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	mov	r0, #4
	str	r6, [sp, #160]
	str	r0, [sp, #148]
	mov	r2, #0
	str	r6, [sp, #156]
	mov	r0, #10
	str	r6, [sp, #152]
	add	r6, sp, #144
	ldr	r11, .LCPI0_97
	mov	r7, #174
	mov	r1, r6
	mov	r3, #8
.LPC0_20:
	add	r11, pc, r11
	str	r11, [sp, #144]
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	rsbmi	r2, r0, #0
	mov	lr, #10
	mov	r1, #22
	strb	lr, [sp, #167]
.LBB0_46:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r6, r1]
	sub	r1, r1, #1
	bhi	.LBB0_46
@ %bb.47:
	cmn	r0, #1
	ble	.LBB0_49
@ %bb.48:
	add	r1, r1, #1
	b	.LBB0_50
.LBB0_49:
	mov	r0, #45
	strb	r0, [r6, r1]
.LBB0_50:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #9
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_98
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_21:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, r6, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #20
	mov	r0, #0
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #37
	mov	r1, #10
	@APP
	svc	#0
	@NO_APP
	mov	lr, #10
	ldr	r1, .LCPI0_99
	mov	r0, #22
.LPC0_22:
	ldr	r1, [pc, r1]
	strb	lr, [sp, #167]
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r6, r0]
	sub	r0, r0, #1
	bhi	.LBB0_51
@ %bb.52:
	cmn	r1, #1
	ble	.LBB0_54
@ %bb.53:
	add	r0, r0, #1
	b	.LBB0_55
.LBB0_54:
	mov	r1, #45
	strb	r1, [r6, r0]
.LBB0_55:
	mov	r1, #1
	str	r9, [sp, #128]
	str	r1, [sp, #132]
	mov	r1, #4
	str	r1, [sp, #124]
	mov	r7, #146
	ldr	r1, .LCPI0_100
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_23:
	add	r1, pc, r1
	str	r1, [sp, #120]
	rsb	r1, r0, #24
	add	r0, r6, r0
	str	r1, [sp, #140]
	add	r1, sp, #120
	str	r0, [sp, #136]
	mov	r0, #1
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	ldr	r1, .LCPI0_101
	mov	r0, #10
.LPC0_24:
	ldr	r1, [pc, r1]
	strb	r0, [sp, #167]
	mov	r0, #22
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_56:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r6, r0]
	sub	r0, r0, #1
	bhi	.LBB0_56
@ %bb.57:
	cmn	r1, #1
	ble	.LBB0_59
@ %bb.58:
	add	r0, r0, #1
	b	.LBB0_60
.LBB0_59:
	mov	r1, #45
	strb	r1, [r6, r0]
.LBB0_60:
	mov	r1, #1
	str	r9, [sp, #128]
	str	r1, [sp, #132]
	mov	r1, #4
	str	r1, [sp, #124]
	mov	r7, #146
	ldr	r1, .LCPI0_102
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_25:
	add	r1, pc, r1
	str	r1, [sp, #120]
	rsb	r1, r0, #24
	add	r0, r6, r0
	str	r1, [sp, #140]
	add	r1, sp, #120
	str	r0, [sp, #136]
	mov	r0, #1
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	lr, #0
	mov	r0, #512
	str	lr, [sp, #68]
	str	r0, [sp, #64]
	mov	r0, #9
	str	r0, [sp, #60]
	add	r2, sp, #56
	str	r0, [sp, #56]
	mov	r0, #0
	add	r1, sp, #64
	mov	r7, #175
	mov	r3, #8
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r6, r1]
	sub	r1, r1, #1
	bhi	.LBB0_61
@ %bb.62:
	cmn	r0, #1
	ble	.LBB0_64
@ %bb.63:
	add	r1, r1, #1
	b	.LBB0_65
.LBB0_64:
	mov	r0, #45
	strb	r0, [r6, r1]
.LBB0_65:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #4
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_103
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_26:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, r6, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	ldr	r1, [sp, #56]
	mov	r0, #10
	strb	r0, [sp, #167]
	mov	r0, #22
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_66:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r6, r0]
	sub	r0, r0, #1
	bhi	.LBB0_66
@ %bb.67:
	cmn	r1, #1
	ble	.LBB0_69
@ %bb.68:
	add	r0, r0, #1
	b	.LBB0_70
.LBB0_69:
	mov	r1, #45
	strb	r1, [r6, r0]
.LBB0_70:
	mov	r1, #1
	str	r9, [sp, #128]
	str	r1, [sp, #132]
	mov	r1, #3
	str	r1, [sp, #124]
	rsb	r1, r0, #24
	ldr	lr, .LCPI0_104
	add	r0, r6, r0
	str	r1, [sp, #140]
	add	r1, sp, #120
.LPC0_27:
	add	lr, pc, lr
	str	r0, [sp, #136]
	str	lr, [sp, #120]
	mov	r0, #1
	mov	r7, #146
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #20
	mov	r0, #0
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #37
	mov	r1, #10
	@APP
	svc	#0
	@NO_APP
	mov	r8, #10
	ldr	r1, .LCPI0_105
	mov	r0, #22
.LPC0_28:
	ldr	r1, [pc, r1]
	strb	r8, [sp, #167]
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_71:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r6, r0]
	sub	r0, r0, #1
	bhi	.LBB0_71
@ %bb.72:
	cmn	r1, #1
	ble	.LBB0_74
@ %bb.73:
	add	r0, r0, #1
	b	.LBB0_75
.LBB0_74:
	mov	r1, #45
	strb	r1, [r6, r0]
.LBB0_75:
	mov	r1, #1
	str	r9, [sp, #128]
	str	r1, [sp, #132]
	mov	r1, #4
	str	r1, [sp, #124]
	mov	r7, #146
	ldr	r1, .LCPI0_106
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_29:
	add	r1, pc, r1
	str	r1, [sp, #120]
	rsb	r1, r0, #24
	add	r0, r6, r0
	str	r1, [sp, #140]
	add	r1, sp, #120
	str	r0, [sp, #136]
	mov	r0, #1
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #64
	mov	r0, #1
	add	r2, sp, #56
	mov	r7, #175
	mov	r3, #8
	@APP
	svc	#0
	@NO_APP
	ldr	r1, [sp, #56]
	mov	r0, #10
	strb	r0, [sp, #167]
	mov	r0, #22
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_76:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r6, r0]
	sub	r0, r0, #1
	bhi	.LBB0_76
@ %bb.77:
	cmn	r1, #1
	ble	.LBB0_79
@ %bb.78:
	add	r0, r0, #1
	b	.LBB0_80
.LBB0_79:
	mov	r1, #45
	strb	r1, [r6, r0]
.LBB0_80:
	mov	r1, #1
	str	r9, [sp, #128]
	str	r1, [sp, #132]
	mov	r1, #3
	str	r1, [sp, #124]
	rsb	r1, r0, #24
	add	r0, r6, r0
	str	r1, [sp, #140]
	str	r0, [sp, #136]
	mov	r0, #1
	str	lr, [sp, #120]
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	ldr	r1, .LCPI0_107
	mov	r0, #10
.LPC0_30:
	ldr	r1, [pc, r1]
	strb	r0, [sp, #167]
	mov	r0, #22
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_81:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [r6, r0]
	sub	r0, r0, #1
	bhi	.LBB0_81
@ %bb.82:
	cmn	r1, #1
	ble	.LBB0_84
@ %bb.83:
	add	r0, r0, #1
	b	.LBB0_85
.LBB0_84:
	mov	r1, #45
	strb	r1, [r6, r0]
.LBB0_85:
	mov	lr, #1
	mov	r1, #4
	str	lr, [sp, #132]
	mov	r7, #146
	str	r9, [sp, #128]
	mov	r2, #3
	str	r1, [sp, #124]
	mov	r3, #0
	ldr	r1, .LCPI0_108
	mov	r4, #0
	mov	r5, #0
.LPC0_31:
	add	r1, pc, r1
	str	r1, [sp, #120]
	rsb	r1, r0, #24
	add	r0, r6, r0
	str	r1, [sp, #140]
	add	r1, sp, #120
	str	r0, [sp, #136]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	str	lr, [sp, #144]
	str	r6, [sp, #160]
	mov	r3, #8
	str	r6, [sp, #156]
	mov	r0, #12
	str	r6, [sp, #152]
	add	r1, sp, #144
	str	r6, [sp, #148]
	mov	r7, #174
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r3, r0
	mov	r2, #10
	rsbmi	r3, r0, #0
	strb	r2, [sp, #167]
	mov	r2, #22
.LBB0_86:                               @ =>This Inner Loop Header: Depth=1
	umull	r6, r4, r3, r10
	cmp	r3, #9
	lsr	r6, r4, #3
	add	r4, r6, r6, lsl #2
	sub	r4, r3, r4, lsl #1
	mov	r3, r6
	orr	r4, r4, #48
	strb	r4, [r1, r2]
	sub	r2, r2, #1
	bhi	.LBB0_86
@ %bb.87:
	cmn	r0, #1
	ble	.LBB0_92
@ %bb.88:
	add	r2, r2, #1
	b	.LBB0_93
	.p2align	2
@ %bb.89:
.LCPI0_77:
	.long	.L.str.37-(.LPC0_0+8)
	.p2align	2
@ %bb.90:
.LCPI0_78:
	.long	.L.str-(.LPC0_1+8)
	.p2align	2
@ %bb.91:
.LCPI0_79:
	.long	big-(.LPC0_2+8)
	.p2align	2
.LBB0_92:
	mov	r0, #45
	strb	r0, [r1, r2]
.LBB0_93:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #6
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_109
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
.LPC0_32:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r2, #24
	str	r0, [sp, #140]
	add	r0, r1, r2
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
	mov	r7, #20
	mov	r0, #0
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	mov	r7, #37
	mov	r1, #12
	@APP
	svc	#0
	@NO_APP
	add	lr, sp, #144
	str	r6, [sp, #160]
	str	r6, [sp, #156]
	mov	r0, #9
	str	r6, [sp, #152]
	mov	r7, #174
	str	r6, [sp, #148]
	mov	r1, lr
	str	r11, [sp, #144]
	mov	r3, #8
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_94:                               @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_94
@ %bb.95:
	cmn	r0, #1
	ble	.LBB0_98
@ %bb.96:
	add	r1, r1, #1
	b	.LBB0_99
	.p2align	2
@ %bb.97:
.LCPI0_80:
	.long	.L.str.1-(.LPC0_3+8)
	.p2align	2
.LBB0_98:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_99:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #3
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_110
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_33:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #20
	mov	r0, #0
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #37
	mov	r1, #99
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_100:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_100
@ %bb.101:
	cmn	r0, #1
	ble	.LBB0_104
@ %bb.102:
	add	r1, r1, #1
	b	.LBB0_105
	.p2align	2
@ %bb.103:
.LCPI0_81:
	.long	.L.str.2-(.LPC0_4+8)
	.p2align	2
.LBB0_104:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_105:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #6
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_111
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_34:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r2, #0
	movw	r0, #57599
	mov	r7, #37
	movt	r0, #1525
	mov	r1, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_106:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_106
@ %bb.107:
	cmn	r0, #1
	ble	.LBB0_115
@ %bb.108:
	add	r1, r1, #1
	b	.LBB0_116
	.p2align	2
@ %bb.109:
.LCPI0_82:
	.long	.L__const.main.w-(.LPC0_5+8)
	.p2align	2
@ %bb.110:
.LCPI0_83:
	.long	.L__const.main.w-(.LPC0_6+8)
	.p2align	2
@ %bb.111:
.LCPI0_84:
	.long	.L.str.37-(.LPC0_7+8)
	.p2align	2
@ %bb.112:
.LCPI0_85:
	.long	.L.str.5-(.LPC0_8+8)
	.p2align	2
@ %bb.113:
.LCPI0_86:
	.long	.L.str.6-(.LPC0_9+8)
	.p2align	2
@ %bb.114:
.LCPI0_87:
	.long	.L.str.37-(.LPC0_10+8)
	.p2align	2
.LBB0_115:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_116:
	mov	r6, #1
	mov	r8, #4
	str	r6, [sp, #132]
	mov	r7, #146
	str	r9, [sp, #128]
	mov	r2, #3
	str	r8, [sp, #124]
	mov	r3, #0
	ldr	r0, .LCPI0_112
	mov	r4, #0
	mov	r5, #0
	mov	r12, #2
.LPC0_35:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	@APP
	svc	#0
	@NO_APP
	mov	r7, #2
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	bne	.LBB0_118
@ %bb.117:
	mov	r1, #16384
	str	r0, [sp, #4]                    @ 4-byte Spill
	str	r1, [sp, #64]
	mov	r0, #0
	add	r1, sp, #64
	mov	r7, #175
	mov	r3, #8
	@APP
	svc	#0
	@NO_APP
	mov	r7, #20
	mov	r0, #0
	mov	r1, #0
	mov	r3, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #37
	mov	r1, #15
	@APP
	svc	#0
	@NO_APP
	add	r11, sp, #166
	movw	r0, #2609
	add	r9, lr, #22
	strh	r0, [r11]
	add	r1, sp, #120
	str	r12, [sp, #140]
	mov	r7, #146
	str	r9, [sp, #136]
	mov	r2, #3
	str	r6, [sp, #132]
	ldr	r0, .LCPI0_113
	str	r8, [sp, #124]
.LPC0_36:
	add	r0, pc, r0
	str	r0, [sp, #128]
	ldr	r0, .LCPI0_114
.LPC0_37:
	add	r0, pc, r0
	str	r0, [sp, #120]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #175
	add	r1, sp, #64
	mov	r0, #1
	mov	r2, #0
	mov	r3, #8
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #120
	mov	r0, #2608
	mov	r7, #146
	strh	r0, [r11]
	add	r0, sp, #132
	stm	r0, {r6, r9, r12}
	mov	r2, #3
	mov	r3, #0
	ldr	r0, .LCPI0_115
.LPC0_38:
	add	r0, pc, r0
	str	r0, [sp, #128]
	mov	r0, #8
	str	r0, [sp, #124]
	ldr	r0, .LCPI0_116
.LPC0_39:
	add	r0, pc, r0
	str	r0, [sp, #120]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #4]                    @ 4-byte Reload
.LBB0_118:
	add	r1, sp, #92
	mov	r7, #114
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	ldr	r1, [sp, #92]
	mov	r0, #10
	strb	r0, [sp, #167]
	mov	r0, #22
	cmp	r1, #0
	mov	r2, r1
	rsbmi	r2, r1, #0
.LBB0_119:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [lr, r0]
	sub	r0, r0, #1
	bhi	.LBB0_119
@ %bb.120:
	cmn	r1, #1
	ble	.LBB0_125
@ %bb.121:
	add	r0, r0, #1
	b	.LBB0_126
	.p2align	2
@ %bb.122:
.LCPI0_88:
	.long	.L.str.7-(.LPC0_11+8)
	.p2align	2
@ %bb.123:
.LCPI0_89:
	.long	.L.str.37-(.LPC0_12+8)
	.p2align	2
@ %bb.124:
.LCPI0_90:
	.long	.L.str.8-(.LPC0_13+8)
	.p2align	2
.LBB0_125:
	mov	r1, #45
	strb	r1, [lr, r0]
.LBB0_126:
	mov	r12, #1
	mov	r1, #9
	str	r12, [sp, #132]
	mov	r7, #146
	ldr	r9, .LCPI0_40
	mov	r2, #3
	str	r1, [sp, #124]
	mov	r3, #0
.LPC0_40:
	add	r9, pc, r9
	str	r9, [sp, #128]
	ldr	r1, .LCPI0_41
	mov	r4, #0
	mov	r5, #0
	mov	r6, #10
.LPC0_41:
	add	r1, pc, r1
	str	r1, [sp, #120]
	rsb	r1, r0, #24
	add	r0, lr, r0
	str	r1, [sp, #140]
	add	r1, sp, #120
	str	r0, [sp, #136]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r7, #322
	movw	r2, #578
	ldr	r1, .LCPI0_42
	mvn	r0, #99
	mov	r3, #384
.LPC0_42:
	add	r1, pc, r1
	@APP
	svc	#0
	@NO_APP
	mov	r11, r0
	cmp	r0, #2
	mov	r0, #0
	movwgt	r0, #1
	strb	r6, [sp, #167]
	orr	r0, r0, #48
	strb	r0, [sp, #166]
	mov	r0, #2
	str	r12, [sp, #132]
	str	r0, [sp, #140]
	add	r0, lr, #22
	str	r0, [sp, #4]                    @ 4-byte Spill
	add	r1, sp, #120
	str	r0, [sp, #136]
	mov	r7, #146
	str	r9, [sp, #128]
	mov	r2, #3
	ldr	r0, .LCPI0_43
	mov	r3, #0
	mov	r8, r11
.LPC0_43:
	add	r0, pc, r0
	str	r0, [sp, #120]
	mov	r0, #4
	str	r0, [sp, #124]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #181
	mov	r2, #8
	ldr	r1, .LCPI0_44
	mov	r0, r11
	mov	r4, #4
.LPC0_44:
	add	r1, pc, r1
	@APP
	svc	#0
	@NO_APP
	strb	r6, [sp, #167]
	ldr	r12, .LCPI0_45
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #22
	rsbmi	r2, r0, #0
.LPC0_45:
	add	r12, pc, r12
.LBB0_127:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_127
@ %bb.128:
	cmn	r0, #1
	ble	.LBB0_131
@ %bb.129:
	add	r1, r1, #1
	b	.LBB0_132
	.p2align	2
@ %bb.130:
.LCPI0_91:
	.long	.L.str.37-(.LPC0_14+8)
	.p2align	2
.LBB0_131:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_132:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r7, #146
	ldr	r0, .LCPI0_46
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_46:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #6
	add	r1, sp, #120
	str	r0, [sp, #124]
	mov	r0, #1
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	add	r9, sp, #72
	mov	r2, #4
	mov	r0, r8
	mov	r7, #180
	mov	r1, r9
	mov	r4, #6
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_133:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_133
@ %bb.134:
	cmn	r0, #1
	ble	.LBB0_145
@ %bb.135:
	add	r1, r1, #1
	b	.LBB0_146
	.p2align	2
@ %bb.136:
.LCPI0_92:
	.long	.L.str.9-(.LPC0_15+8)
	.p2align	2
@ %bb.137:
.LCPI0_93:
	.long	.L.str.37-(.LPC0_16+8)
	.p2align	2
@ %bb.138:
.LCPI0_94:
	.long	.L.str.10-(.LPC0_17+8)
	.p2align	2
@ %bb.139:
.LCPI0_95:
	.long	.L.str.37-(.LPC0_18+8)
	.p2align	2
@ %bb.140:
.LCPI0_96:
	.long	.L.str.11-(.LPC0_19+8)
	.p2align	2
@ %bb.141:
.LCPI0_97:
	.long	on-(.LPC0_20+8)
	.p2align	2
@ %bb.142:
.LCPI0_98:
	.long	.L.str.12-(.LPC0_21+8)
	.p2align	2
@ %bb.143:
.LCPI0_99:
	.long	hits-(.LPC0_22+8)
	.p2align	2
@ %bb.144:
.LCPI0_100:
	.long	.L.str.13-(.LPC0_23+8)
	.p2align	2
.LBB0_145:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_146:
	mov	r0, #1
	mov	r7, #146
	str	r0, [sp, #132]
	mov	r2, #3
	ldr	r0, .LCPI0_47
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
.LPC0_47:
	add	r0, pc, r0
	str	r0, [sp, #128]
	mov	r0, #5
	mov	r6, #0
	str	r0, [sp, #124]
	ldr	r0, .LCPI0_48
.LPC0_48:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	add	r1, sp, #120
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #166
	strb	r6, [sp, #76]
	mov	r0, #2608
	strb	r6, [sp, #74]
	strh	r0, [r1]
	str	r9, [sp, #120]
.LBB0_147:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r0, [r9, r6]
	add	r6, r6, #1
	cmp	r0, #0
	bne	.LBB0_147
@ %bb.148:
	mov	r0, #2
	mov	r9, #1
	str	r0, [sp, #140]
	add	r1, sp, #120
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	mov	r7, #146
	str	r0, [sp, #136]
	mov	r2, #3
	str	r9, [sp, #132]
	mov	r3, #0
	ldr	r0, .LCPI0_49
	mov	r4, #0
	mov	r5, #0
.LPC0_49:
	add	r0, pc, r0
	str	r0, [sp, #128]
	sub	r0, r6, #1
	str	r0, [sp, #124]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #197
	mov	r1, r12
	mov	r0, r8
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	ldr	r11, .LCPI0_50
	ldreq	r0, [r12, #48]
.LPC0_50:
	add	r11, pc, r11
	cmpeq	r0, #12
	beq	.LBB0_150
@ %bb.149:
	movw	r0, #13107
	str	r9, [sp, #132]
	movt	r0, #2615
	add	r1, sp, #120
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, lr, #20
	str	r0, [sp, #136]
	mov	r7, #146
	ldr	r0, .LCPI0_51
	mov	r2, #3
	str	r11, [sp, #120]
.LPC0_51:
	add	r0, pc, r0
	str	r0, [sp, #128]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
.LBB0_150:
	ldr	r0, [r12, #16]
	movw	r1, #33152
	ldr	r9, .LCPI0_52
	cmp	r0, r1
.LPC0_52:
	add	r9, pc, r9
	beq	.LBB0_152
@ %bb.151:
	movw	r0, #13363
	str	r9, [sp, #128]
	movt	r0, #2609
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, lr, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_152:
	ldr	r1, .LCPI0_53
	mvn	r0, #99
	movw	r7, #327
	mov	r2, r12
.LPC0_53:
	add	r1, pc, r1
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	ldreq	r0, [r12, #48]
	cmpeq	r0, #12
	beq	.LBB0_154
@ %bb.153:
	movw	r0, #13363
	str	r9, [sp, #128]
	movt	r0, #2611
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, lr, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_154:
	ldr	r1, .LCPI0_54
	mvn	r0, #99
	ldr	r2, .LCPI0_55
	movw	r7, #327
.LPC0_54:
	add	r1, pc, r1
.LPC0_55:
	add	r2, pc, r2
	@APP
	svc	#0
	@NO_APP
	cmn	r0, #2
	beq	.LBB0_156
@ %bb.155:
	movw	r0, #13363
	str	r9, [sp, #128]
	movt	r0, #2612
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, lr, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_156:
	ldr	r0, .LCPI0_56
	mov	r7, #78
	mov	r1, #0
	mov	r2, #0
.LPC0_56:
	add	r0, pc, r0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	bne	.LBB0_158
@ %bb.157:
	ldr	r0, .LCPI0_57
	movw	r1, #4096
	movt	r1, #24414
.LPC0_57:
	ldr	r0, [pc, r0]
	cmp	r0, r1
	bhi	.LBB0_159
.LBB0_158:
	movw	r0, #13363
	str	r9, [sp, #128]
	movt	r0, #2613
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, lr, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_159:
	ldr	r2, .LCPI0_58
	mov	r0, r8
	mov	r7, #54
	movw	r1, #21505
.LPC0_58:
	add	r2, pc, r2
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_160:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_160
@ %bb.161:
	cmn	r0, #1
	ble	.LBB0_165
@ %bb.162:
	add	r1, r1, #1
	b	.LBB0_166
	.p2align	2
@ %bb.163:
.LCPI0_101:
	.long	last-(.LPC0_24+8)
	.p2align	2
@ %bb.164:
.LCPI0_102:
	.long	.L.str.14-(.LPC0_25+8)
	.p2align	2
.LBB0_165:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_166:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #5
	str	r0, [sp, #124]
	rsb	r0, r1, #24
	ldr	r6, .LCPI0_59
	mov	r7, #146
	str	r0, [sp, #140]
	add	r0, lr, r1
.LPC0_59:
	add	r6, pc, r6
	str	r0, [sp, #136]
	str	r6, [sp, #120]
	mov	r0, #1
	add	r1, sp, #120
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #54
	ldr	r2, .LCPI0_60
	mov	r0, #77
	movw	r1, #21505
.LPC0_60:
	add	r2, pc, r2
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_167:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r4, r2, r10
	cmp	r2, #9
	lsr	r3, r4, #3
	add	r4, r3, r3, lsl #2
	sub	r4, r2, r4, lsl #1
	mov	r2, r3
	orr	r4, r4, #48
	strb	r4, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_167
@ %bb.168:
	cmn	r0, #1
	ble	.LBB0_171
@ %bb.169:
	add	r1, r1, #1
	b	.LBB0_172
	.p2align	2
@ %bb.170:
.LCPI0_103:
	.long	.L.str.15-(.LPC0_26+8)
	.p2align	2
.LBB0_171:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_172:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #5
	str	r0, [sp, #124]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	str	r6, [sp, #120]
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r2, #0
	mov	r0, r8
	mov	r7, #143
	mov	r1, #2
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_173:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_173
@ %bb.174:
	cmn	r0, #1
	ble	.LBB0_177
@ %bb.175:
	add	r1, r1, #1
	b	.LBB0_178
	.p2align	2
@ %bb.176:
.LCPI0_104:
	.long	.L.str.16-(.LPC0_27+8)
	.p2align	2
.LBB0_177:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_178:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #4
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_61
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_61:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r2, #0
	ldr	r0, .LCPI0_62
	movw	r7, #338
	mov	r1, #12
.LPC0_62:
	add	r0, pc, r0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_179:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_179
@ %bb.180:
	cmn	r0, #1
	ble	.LBB0_184
@ %bb.181:
	add	r1, r1, #1
	b	.LBB0_185
	.p2align	2
@ %bb.182:
.LCPI0_105:
	.long	hits-(.LPC0_28+8)
	.p2align	2
@ %bb.183:
.LCPI0_106:
	.long	.L.str.17-(.LPC0_29+8)
	.p2align	2
.LBB0_184:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_185:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #6
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_63
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_63:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #328
	ldr	r1, .LCPI0_64
	mvn	r0, #99
	mov	r2, #0
.LPC0_64:
	add	r1, pc, r1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #116
	ldr	r0, .LCPI0_65
	mov	r1, #0
.LPC0_65:
	add	r0, pc, r0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_186:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_186
@ %bb.187:
	cmn	r0, #1
	ble	.LBB0_190
@ %bb.188:
	add	r1, r1, #1
	b	.LBB0_191
	.p2align	2
@ %bb.189:
.LCPI0_107:
	.long	hits-(.LPC0_30+8)
	.p2align	2
.LBB0_190:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_191:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #7
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_66
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_66:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r2, #0
	ldr	r1, .LCPI0_67
	mov	r0, #0
	mov	r7, #77
.LPC0_67:
	add	r1, pc, r1
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_192:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_192
@ %bb.193:
	cmn	r0, #1
	ble	.LBB0_196
@ %bb.194:
	add	r1, r1, #1
	b	.LBB0_197
	.p2align	2
@ %bb.195:
.LCPI0_108:
	.long	.L.str.18-(.LPC0_31+8)
	.p2align	2
.LBB0_196:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_197:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #5
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_68
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_68:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r2, #0
	ldr	r1, .LCPI0_69
	mov	r0, #1
	mov	r7, #264
.LPC0_69:
	add	r1, pc, r1
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_198:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_198
@ %bb.199:
	cmn	r0, #1
	ble	.LBB0_202
@ %bb.200:
	add	r1, r1, #1
	b	.LBB0_203
	.p2align	2
@ %bb.201:
.LCPI0_109:
	.long	.L.str.19-(.LPC0_32+8)
	.p2align	2
.LBB0_202:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_203:
	mov	r0, #1
	str	r9, [sp, #128]
	str	r0, [sp, #132]
	mov	r0, #3
	str	r0, [sp, #124]
	mov	r7, #146
	ldr	r0, .LCPI0_70
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
.LPC0_70:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	mov	r2, #0
	ldr	r3, .LCPI0_71
	mov	r0, #0
	movw	r7, #369
	mov	r1, #7
.LPC0_71:
	add	r3, pc, r3
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	mov	r2, r0
	mov	r1, #10
	rsbmi	r2, r0, #0
	strb	r1, [sp, #167]
	mov	r1, #22
.LBB0_204:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r6, r2, r10
	cmp	r2, #9
	lsr	r3, r6, #3
	add	r6, r3, r3, lsl #2
	sub	r6, r2, r6, lsl #1
	mov	r2, r3
	orr	r6, r6, #48
	strb	r6, [lr, r1]
	sub	r1, r1, #1
	bhi	.LBB0_204
@ %bb.205:
	cmn	r0, #1
	ble	.LBB0_214
@ %bb.206:
	add	r1, r1, #1
	b	.LBB0_215
	.p2align	2
@ %bb.207:
.LCPI0_110:
	.long	.L.str.20-(.LPC0_33+8)
	.p2align	2
@ %bb.208:
.LCPI0_111:
	.long	.L.str.21-(.LPC0_34+8)
	.p2align	2
@ %bb.209:
.LCPI0_112:
	.long	.L.str.22-(.LPC0_35+8)
	.p2align	2
@ %bb.210:
.LCPI0_113:
	.long	.L.str.37-(.LPC0_36+8)
	.p2align	2
@ %bb.211:
.LCPI0_114:
	.long	.L.str.23-(.LPC0_37+8)
	.p2align	2
@ %bb.212:
.LCPI0_115:
	.long	.L.str.37-(.LPC0_38+8)
	.p2align	2
@ %bb.213:
.LCPI0_116:
	.long	.L.str.10-(.LPC0_39+8)
	.p2align	2
.LBB0_214:
	mov	r0, #45
	strb	r0, [lr, r1]
.LBB0_215:
	mov	r8, #1
	mov	r12, #5
	str	r8, [sp, #132]
	mov	r7, #146
	str	r9, [sp, #128]
	mov	r2, #3
	str	r12, [sp, #124]
	mov	r3, #0
	ldr	r0, .LCPI0_72
	mov	r4, #0
	mov	r5, #0
	mov	r6, #0
.LPC0_72:
	add	r0, pc, r0
	str	r0, [sp, #120]
	rsb	r0, r1, #24
	str	r0, [sp, #140]
	add	r0, lr, r1
	str	r0, [sp, #136]
	mov	r0, #1
	add	r1, sp, #120
	@APP
	svc	#0
	@NO_APP
	mov	lr, #4
	str	r12, [sp, #32]
	movw	r0, #20000
	str	r6, [sp, #48]
	str	r0, [sp, #52]
	add	r12, sp, #144
	str	r6, [sp, #44]
	mov	r7, #174
	str	r6, [sp, #40]
	mov	r1, r12
	str	r6, [sp, #36]
	mov	r2, #0
	str	r6, [sp, #28]
	mov	r3, #8
	str	r6, [sp, #24]
	str	r6, [sp, #160]
	str	r6, [sp, #156]
	str	r6, [sp, #152]
	str	lr, [sp, #148]
	ldr	r0, .LCPI0_73
.LPC0_73:
	add	r0, pc, r0
	str	r0, [sp, #144]
	mov	r0, #14
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #40
	mov	r7, #104
	ldr	r0, .LCPI0_74
	mov	r3, #0
.LPC0_74:
	add	r0, pc, r0
	str	r6, [r0]
	mov	r0, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	beq	.LBB0_217
@ %bb.216:
	movw	r0, #13875
	str	lr, [sp, #140]
	movt	r0, #2608
	str	r8, [sp, #132]
	str	r0, [sp, #164]
	add	r0, r12, #20
	str	r0, [sp, #136]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	str	r9, [sp, #128]
	add	r1, sp, #120
	str	r11, [sp, #120]
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_217:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_75
.LPC0_75:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	beq	.LBB0_217
@ %bb.218:
	ldr	r0, .LCPI0_76
.LPC0_76:
	ldr	r0, [pc, r0]
	cmp	r0, #14
	beq	.LBB0_220
@ %bb.219:
	movw	r0, #13875
	str	r9, [sp, #128]
	movt	r0, #2611
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, r12, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
.LBB0_220:
	mov	r0, #0
	add	r1, sp, #24
	mov	r7, #104
	mov	r2, #0
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #8
	mov	r0, #0
	mov	r7, #105
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	ldr	r0, [sp, #16]
	bic	r0, r0, #1
	cmp	r0, #4
	beq	.LBB0_222
@ %bb.221:
	movw	r0, #13875
	str	r9, [sp, #128]
	movt	r0, #2614
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, r12, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_222:
	str	r6, [sp, #32]
	mov	r0, #0
	add	r1, sp, #24
	add	r2, sp, #8
	mov	r7, #104
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	mov	r1, r2
	mov	r7, #105
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #16]
	ldr	r1, [sp, #20]
	orrs	r0, r0, r1
	beq	.LBB0_224
@ %bb.223:
	movw	r0, #14131
	str	r9, [sp, #128]
	movt	r0, #2608
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, r12, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_224:
	mov	r0, #0
	add	r1, sp, #40
	mov	r7, #104
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, #29
	mov	r1, #0
	mov	r0, #0
	@APP
	svc	#0
	@NO_APP
	cmn	r0, #4
	beq	.LBB0_226
@ %bb.225:
	movw	r0, #14131
	str	r9, [sp, #128]
	movt	r0, #2611
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, r12, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_226:
	mov	r0, #0
	mov	r7, #2
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	cmp	r0, #0
	beq	.LBB0_230
@ %bb.227:
	add	r1, sp, #92
	mov	r7, #114
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #92]
	cmp	r0, #14
	beq	.LBB0_229
@ %bb.228:
	movw	r0, #14387
	str	r9, [sp, #128]
	movt	r0, #2611
	str	r11, [sp, #120]
	str	r0, [sp, #164]
	mov	r0, #4
	str	r0, [sp, #140]
	add	r0, r12, #20
	str	r0, [sp, #136]
	mov	r0, #1
	str	r0, [sp, #132]
	mov	r0, #13
	str	r0, [sp, #124]
	mov	r0, #1
	add	r1, sp, #120
	mov	r7, #146
	mov	r2, #3
	@APP
	svc	#0
	@NO_APP
.LBB0_229:
	mov	r0, #3
	add	sp, sp, #172
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_230:
	str	r6, [sp, #160]
	mov	r0, #14
	str	r6, [sp, #156]
	add	r1, sp, #144
	str	r6, [sp, #152]
	mov	r7, #174
	str	r6, [sp, #148]
	mov	r3, #8
	str	r6, [sp, #144]
	@APP
	svc	#0
	@NO_APP
	add	r1, sp, #40
	mov	r7, #104
	mov	r0, #0
	mov	r3, #0
	@APP
	svc	#0
	@NO_APP
.LBB0_231:                              @ =>This Inner Loop Header: Depth=1
	b	.LBB0_231
	.p2align	2
@ %bb.232:
.LCPI0_40:
	.long	.L.str.37-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.11-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.24-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.25-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.27-(.LPC0_44+8)
.LCPI0_45:
	.long	big-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.26-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.37-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.28-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.37-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.38-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.37-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.37-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.24-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.29-(.LPC0_54+8)
.LCPI0_55:
	.long	big-(.LPC0_55+8)
.LCPI0_56:
	.long	big-(.LPC0_56+8)
.LCPI0_57:
	.long	big-(.LPC0_57+8)
.LCPI0_58:
	.long	big-(.LPC0_58+8)
.LCPI0_59:
	.long	.L.str.30-(.LPC0_59+8)
.LCPI0_60:
	.long	big-(.LPC0_60+8)
.LCPI0_61:
	.long	.L.str.31-(.LPC0_61+8)
.LCPI0_62:
	.long	big-(.LPC0_62+8)
.LCPI0_63:
	.long	.L.str.32-(.LPC0_63+8)
.LCPI0_64:
	.long	.L.str.24-(.LPC0_64+8)
.LCPI0_65:
	.long	big-(.LPC0_65+8)
.LCPI0_66:
	.long	.L.str.33-(.LPC0_66+8)
.LCPI0_67:
	.long	big-(.LPC0_67+8)
.LCPI0_68:
	.long	.L.str.34-(.LPC0_68+8)
.LCPI0_69:
	.long	big-(.LPC0_69+8)
.LCPI0_70:
	.long	.L.str.35-(.LPC0_70+8)
.LCPI0_71:
	.long	big-(.LPC0_71+8)
.LCPI0_72:
	.long	.L.str.36-(.LPC0_72+8)
.LCPI0_73:
	.long	on-(.LPC0_73+8)
.LCPI0_74:
	.long	hits-(.LPC0_74+8)
.LCPI0_75:
	.long	hits-(.LPC0_75+8)
.LCPI0_76:
	.long	last-(.LPC0_76+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function on
	.type	on,%function
	.code	32                              @ @on
on:
	.fnstart
@ %bb.0:
	ldr	r2, .LCPI1_0
.LPC1_0:
	ldr	r2, [pc, r2]
	ldr	r3, .LCPI1_1
	add	r2, r2, #1
.LPC1_1:
	add	r3, pc, r3
	str	r2, [r3]
	ldr	r2, .LCPI1_2
.LPC1_2:
	add	r2, pc, r2
	str	r0, [r2]
	ldr	r1, [r1]
	cmp	r1, r0
	mvnne	r0, #0
	strne	r0, [r2]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	hits-(.LPC1_0+8)
.LCPI1_1:
	.long	hits-(.LPC1_1+8)
.LCPI1_2:
	.long	last-(.LPC1_2+8)
.Lfunc_end1:
	.size	on, .Lfunc_end1-on
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"uid is number"
	.size	.L.str, 14

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"uname"
	.size	.L.str.1, 6

	.type	big,%object                     @ @big
	.local	big
	.comm	big,512,4
	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"pipe"
	.size	.L.str.2, 5

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"from "
	.size	.L.str.3, 6

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"child"
	.size	.L.str.4, 6

	.type	.L__const.main.w,%object        @ @__const.main.w
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.L__const.main.w:
	.long	.L.str.3
	.long	5                               @ 0x5
	.long	.L.str.4
	.long	5                               @ 0x5
	.size	.L__const.main.w, 16

	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"child writes"
	.size	.L.str.5, 13

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"wait"
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"status"
	.size	.L.str.7, 7

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"readv"
	.size	.L.str.8, 6

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"end"
	.size	.L.str.9, 4

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"not here"
	.size	.L.str.10, 9

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"killed by"
	.size	.L.str.11, 10

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"sigaction"
	.size	.L.str.12, 10

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"hits"
	.size	.L.str.13, 5

	.type	hits,%object                    @ @hits
	.local	hits
	.comm	hits,4,4
	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"last"
	.size	.L.str.14, 5

	.type	last,%object                    @ @last
	.local	last
	.comm	last,4,4
	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"mask"
	.size	.L.str.15, 5

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"old"
	.size	.L.str.16, 4

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"kept"
	.size	.L.str.17, 5

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"then"
	.size	.L.str.18, 5

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"ignore"
	.size	.L.str.19, 7

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"bad"
	.size	.L.str.20, 4

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"badsig"
	.size	.L.str.21, 7

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"none"
	.size	.L.str.22, 5

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"held"
	.size	.L.str.23, 5

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"raw.tmp"
	.size	.L.str.24, 8

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"open"
	.size	.L.str.25, 5

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"pwrite"
	.size	.L.str.26, 7

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"abcdefgh"
	.size	.L.str.27, 9

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"pread"
	.size	.L.str.28, 6

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"nope"
	.size	.L.str.29, 5

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"ioctl"
	.size	.L.str.30, 6

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"lock"
	.size	.L.str.31, 5

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"robust"
	.size	.L.str.32, 7

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"sysinfo"
	.size	.L.str.33, 8

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"usage"
	.size	.L.str.34, 6

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"res"
	.size	.L.str.35, 4

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"limit"
	.size	.L.str.36, 6

	.type	.L__const.main.t,%object        @ @__const.main.t
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	3, 0x0
.L__const.main.t:
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	20000                           @ 0x4e20
	.size	.L__const.main.t, 16

	.type	.L__const.main.t2,%object       @ @__const.main.t2
	.p2align	3, 0x0
.L__const.main.t2:
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	5                               @ 0x5
	.long	0                               @ 0x0
	.size	.L__const.main.t2, 16

	.type	.L.str.37,%object               @ @.str.37
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.37:
	.asciz	" "
	.size	.L.str.37, 2

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"wrong at line"
	.size	.L.str.38, 14

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym on
	.addrsig_sym big
	.addrsig_sym hits
	.addrsig_sym last
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
