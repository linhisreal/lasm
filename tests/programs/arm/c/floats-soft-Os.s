# exit: 0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.cpu	cortex-a15
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.eabi_attribute	42, 1	@ Tag_MPextension_use
	.eabi_attribute	44, 2	@ Tag_DIV_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	68, 3	@ Tag_Virtualization_use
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
	.file	"floats.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#124
	sub	sp, sp, #124
	ldr	r6, .LCPI0_15
.LPC0_0:
	add	r6, pc, r6
	ldrd	r4, r5, [r6]
	ldrd	r8, r9, [r6, #8]
	ldrd	r0, r1, [r6, #16]
	strd	r0, r1, [sp, #72]               @ 8-byte Spill
	ldrd	r0, r1, [r6, #24]
	mov	r2, r0
	mov	r3, r1
	strd	r0, r1, [sp, #24]               @ 8-byte Spill
	bl	__aeabi_dmul
	mov	r10, r0
	mov	r11, r1
	ldrd	r0, r1, [r6, #32]
	mov	r2, r8
	mov	r3, r9
	strd	r0, r1, [sp, #40]               @ 8-byte Spill
	ldrd	r0, r1, [r6, #40]
	strd	r0, r1, [sp, #32]               @ 8-byte Spill
	ldr	r0, .LCPI0_16
.LPC0_1:
	ldr	r0, [pc, r0]
	str	r0, [sp, #64]                   @ 4-byte Spill
	ldr	r1, .LCPI0_17
.LPC0_2:
	add	r1, pc, r1
	ldr	r0, [r1, #4]
	str	r0, [sp, #68]                   @ 4-byte Spill
	ldr	r0, [r1, #8]
	str	r0, [sp, #52]                   @ 4-byte Spill
	ldr	r0, [r1, #12]
	str	r0, [sp, #20]                   @ 4-byte Spill
	strd	r10, r11, [sp, #88]
	ldrd	r0, r1, [sp, #88]
	strd	r0, r1, [sp]                    @ 8-byte Spill
	ldrd	r0, r1, [sp, #88]
	strd	r4, r5, [sp, #80]               @ 8-byte Spill
	strd	r0, r1, [sp, #8]                @ 8-byte Spill
	mov	r0, #10
	mov	r1, r5
	strb	r0, [sp, #123]
	mov	r0, r4
	strd	r8, r9, [sp, #56]               @ 8-byte Spill
	bl	__aeabi_dadd
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
	add	r8, sp, #100
	b	.LBB0_6
	.p2align	2
@ %bb.1:
.LCPI0_15:
	.long	vd-(.LPC0_0+8)
	.p2align	2
@ %bb.2:
.LCPI0_16:
	.long	vf-(.LPC0_1+8)
	.p2align	2
@ %bb.3:
.LCPI0_17:
	.long	vf-(.LPC0_2+8)
	.p2align	2
@ %bb.4:
.LCPI0_18:
	.long	vl-(.LPC0_3+8)
	.p2align	2
@ %bb.5:
.LCPI0_19:
	.long	vu-(.LPC0_4+8)
	.p2align	2
.LBB0_6:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_6
@ %bb.7:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #80]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #72]               @ 8-byte Reload
	bl	__aeabi_dsub
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_8:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_8
@ %bb.9:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #80]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #72]               @ 8-byte Reload
	bl	__aeabi_dmul
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_10:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_10
@ %bb.11:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #72]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #32]               @ 8-byte Reload
	bl	__aeabi_ddiv
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_12:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_12
@ %bb.13:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #80]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #56]               @ 8-byte Reload
	bl	__aeabi_dmul
	ldrd	r2, r3, [sp, #72]               @ 8-byte Reload
	bl	__aeabi_dadd
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_14:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_14
@ %bb.15:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldrd	r2, r3, [sp, #80]               @ 8-byte Reload
	strb	r0, [sp, #123]
	eor	r1, r3, #-2147483648
	mov	r0, r2
	ldrd	r2, r3, [sp, #56]               @ 8-byte Reload
	bl	__aeabi_dmul
	ldrd	r2, r3, [sp, #72]               @ 8-byte Reload
	bl	__aeabi_dsub
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_16:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_16
@ %bb.17:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #32]               @ 8-byte Reload
	bl	sqrt
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_18:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_18
@ %bb.19:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r6, #0
	ldrd	r0, r1, [sp, #56]               @ 8-byte Reload
	bic	r4, r1, #-2147483648
	mov	r5, r0
.LBB0_20:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_20
@ %bb.21:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r6, #0
	ldrd	r0, r1, [sp, #40]               @ 8-byte Reload
	eor	r4, r1, #-2147483648
	mov	r5, r0
.LBB0_22:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_22
@ %bb.23:
	sub	r0, r8, r6
	mov	r4, #0
	add	r1, r0, #23
	add	r2, r6, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
.LBB0_24:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r10
	mov	r1, r11
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r4
	add	r4, r4, #1
	sub	r2, r10, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r10, #9
	rscs	r2, r11, #0
	mov	r10, r0
	mov	r11, r1
	blo	.LBB0_24
@ %bb.25:
	sub	r0, r8, r4
	add	r2, r4, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp]                    @ 8-byte Reload
	ldrd	r2, r3, [sp, #8]                @ 8-byte Reload
	bl	__aeabi_dsub
	mov	r9, r0
	mov	r5, r1
	mov	r6, #0
	mov	r4, r0
	str	r1, [sp, #32]                   @ 4-byte Spill
.LBB0_26:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_26
@ %bb.27:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldr	r11, [sp, #68]                  @ 4-byte Reload
	strb	r0, [sp, #123]
	ldr	r0, [sp, #64]                   @ 4-byte Reload
	mov	r1, r11
	bl	__aeabi_fadd
	ldr	r10, [sp, #52]                  @ 4-byte Reload
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_28:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_28
@ %bb.29:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r1, r10
	ldr	r0, [sp, #64]                   @ 4-byte Reload
	bl	__aeabi_fmul
	mov	r1, r11
	bl	__aeabi_fsub
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_30:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_30
@ %bb.31:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r1, #0
	mov	r0, #10
	movt	r1, #16448
	strb	r0, [sp, #123]
	mov	r0, r10
	bl	__aeabi_fdiv
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_32:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_32
@ %bb.33:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	movw	r1, #0
	movt	r1, #16672
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	bl	__aeabi_fmul
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_34:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_34
@ %bb.35:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r0, r10
	bl	sqrtf
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_36:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_36
@ %bb.37:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r0, r10
	bl	__aeabi_f2d
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_38:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_38
@ %bb.39:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #72]               @ 8-byte Reload
	bl	__aeabi_d2f
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_40:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_40
@ %bb.41:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #24]               @ 8-byte Reload
	bl	__aeabi_d2f
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_42:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_42
@ %bb.43:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r11, .LCPI0_18
.LPC0_3:
	add	r11, pc, r11
	ldrd	r0, r1, [r11]
	strb	r2, [sp, #123]
	bl	__aeabi_l2d
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_44:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_44
@ %bb.45:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r11, #8]
	strb	r2, [sp, #123]
	bl	__aeabi_l2d
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_46:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_46
@ %bb.47:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r11, #8]
	strb	r2, [sp, #123]
	bl	__aeabi_l2f
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_48:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_48
@ %bb.49:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r6, .LCPI0_19
.LPC0_4:
	add	r6, pc, r6
	ldrd	r0, r1, [r6]
	strb	r2, [sp, #123]
	bl	__aeabi_ul2d
	mov	r4, r0
	mov	r5, r1
	mov	r7, #0
.LBB0_50:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r7
	add	r7, r7, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_50
@ %bb.51:
	sub	r0, r8, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r6, #8]
	strb	r2, [sp, #123]
	bl	__aeabi_ul2d
	mov	r4, r0
	mov	r5, r1
	mov	r7, #0
.LBB0_52:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r7
	add	r7, r7, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_52
@ %bb.53:
	sub	r0, r8, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r6, #8]
	strb	r2, [sp, #123]
	bl	__aeabi_ul2f
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_54:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_54
@ %bb.55:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r11, #16]
                                        @ kill: def $r0 killed $r0 killed $r0_r1
	strb	r2, [sp, #123]
	bl	__aeabi_ui2d
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_56:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_56
@ %bb.57:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r11]
                                        @ kill: def $r0 killed $r0 killed $r0_r1
	strb	r2, [sp, #123]
	bl	__aeabi_i2f
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_58:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_58
@ %bb.59:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldrd	r10, r11, [sp, #56]             @ 8-byte Reload
	strb	r0, [sp, #123]
	mov	r0, r10
	mov	r1, r11
	bl	__aeabi_d2lz
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_60:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_60
@ %bb.61:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #56]
	strb	r2, [sp, #123]
	bl	__aeabi_d2iz
	asr	r5, r0, #31
	mov	r4, r0
	mov	r6, #0
.LBB0_62:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_62
@ %bb.63:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #64]
	strb	r2, [sp, #123]
	bl	__aeabi_d2lz
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_64:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_64
@ %bb.65:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #72]
	strb	r2, [sp, #123]
	bl	__aeabi_d2lz
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_66:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_66
@ %bb.67:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #64]
	strb	r2, [sp, #123]
	bl	__aeabi_d2ulz
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_68:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_68
@ %bb.69:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_9
.LPC0_9:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #80]
	strb	r2, [sp, #123]
	bl	__aeabi_d2uiz
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_70:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_70
@ %bb.71:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #68]                   @ 4-byte Reload
	bl	__aeabi_f2iz
	asr	r5, r0, #31
	mov	r4, r0
	mov	r6, #0
.LBB0_72:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_72
@ %bb.73:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	ldr	r0, [r0, #28]
	strb	r1, [sp, #123]
	bl	__aeabi_f2lz
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_74:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_74
@ %bb.75:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #48]
	strb	r2, [sp, #123]
	bl	llround
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_76:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_76
@ %bb.77:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #56]
	strb	r2, [sp, #123]
	bl	llround
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_78:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_78
@ %bb.79:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r0, r10
	mov	r1, r11
	bl	floor
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_80:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_80
@ %bb.81:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r0, r10
	mov	r1, r11
	bl	ceil
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_82:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_82
@ %bb.83:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r0, r10
	mov	r1, r11
	bl	trunc
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_84:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_84
@ %bb.85:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #48]
	strb	r2, [sp, #123]
	bl	round
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_86:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_86
@ %bb.87:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldr	r0, .LCPI0_14
.LPC0_14:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #48]
	strb	r2, [sp, #123]
	bl	rint
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_88:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_88
@ %bb.89:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #68]                   @ 4-byte Reload
	bl	floorf
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_90:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_90
@ %bb.91:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r2, r10
	mov	r3, r11
	ldrd	r0, r1, [sp, #80]               @ 8-byte Reload
	bl	fmin
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_92:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_92
@ %bb.93:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	mov	r2, r10
	strb	r0, [sp, #123]
	mov	r0, r9
	mov	r3, r11
	bl	fmax
	mov	r4, r0
	mov	r5, r1
	mov	r6, #0
.LBB0_94:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_94
@ %bb.95:
	sub	r0, r8, r6
	str	r9, [sp, #24]                   @ 4-byte Spill
	add	r1, r0, #23
	add	r2, r6, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #64]                   @ 4-byte Reload
	ldr	r1, [sp, #68]                   @ 4-byte Reload
	bl	fminf
	mov	r4, r0
	mov	r6, #0
	mov	r5, #0
.LBB0_96:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_96
@ %bb.97:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldrd	r4, r5, [sp, #56]               @ 8-byte Reload
	ldrd	r10, r11, [sp, #80]             @ 8-byte Reload
	mov	r2, r4
	mov	r3, r5
	strb	r0, [sp, #123]
	mov	r0, r10
	mov	r1, r11
	bl	__aeabi_dcmplt
	mov	r7, r0
	cmp	r0, #0
	mov	r0, r10
	mov	r1, r11
	mov	r2, r10
	mov	r3, r11
	movwne	r7, #1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r0, r10
	mov	r1, r11
	mov	r2, r4
	mov	r3, r5
	orreq	r7, r7, #20
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	mov	r0, r10
	mov	r1, r11
	mov	r2, r4
	mov	r3, r5
	orrne	r7, r7, #2
	bl	__aeabi_dcmpge
	cmp	r0, #0
	mov	r0, r10
	mov	r1, r11
	mov	r2, r4
	mov	r3, r5
	orrne	r7, r7, #8
	bl	__aeabi_dcmpeq
	cmp	r0, #0
	ldrd	r0, r1, [sp, #40]               @ 8-byte Reload
	mov	r2, #0
	mov	r3, #0
	orreq	r7, r7, #32
	mov	r5, #0
	bl	__aeabi_dcmpeq
	ldr	r9, [sp, #68]                   @ 4-byte Reload
	cmp	r0, #0
	ldr	r4, [sp, #64]                   @ 4-byte Reload
	orrne	r7, r7, #8192
	mov	r1, r9
	mov	r0, r4
	bl	__aeabi_fcmplt
	cmp	r0, #0
	mov	r0, r9
	mov	r1, r4
	orrne	r7, r7, #2048
	bl	__aeabi_fcmple
	ldr	r6, [sp, #32]                   @ 4-byte Reload
	cmp	r0, #0
	ldr	r4, [sp, #24]                   @ 4-byte Reload
	mov	r2, r10
	mov	r3, r11
	orrne	r7, r7, #4096
	mov	r1, r6
	mov	r0, r4
	bl	__aeabi_dcmplt
	cmp	r0, #0
	mov	r0, r4
	mov	r1, r6
	mov	r2, r10
	mov	r3, r11
	orrne	r7, r7, #64
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	mov	r0, r4
	mov	r1, r6
	mov	r2, r4
	mov	r3, r6
	orrne	r7, r7, #128
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r0, r4
	mov	r1, r6
	mov	r2, r4
	mov	r3, r6
	orreq	r7, r7, #256
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r0, r4
	mov	r1, r6
	mov	r2, r10
	mov	r3, r11
	orrne	r7, r7, #512
	bl	__aeabi_dcmpge
	cmp	r0, #0
	ldr	r0, [sp, #64]                   @ 4-byte Reload
	mov	r1, r9
	orreq	r7, r7, #1024
	bl	__aeabi_fcmplt
	cmp	r0, #0
	mov	r4, #0
	movwne	r0, #1
	str	r0, [sp, #56]                   @ 4-byte Spill
.LBB0_98:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r7
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r5
	add	r5, r5, #1
	sub	r2, r7, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r7, #9
	rscs	r2, r4, #0
	mov	r7, r0
	mov	r4, r1
	blo	.LBB0_98
@ %bb.99:
	sub	r0, r8, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r11, #0
	ldr	r9, [sp, #52]                   @ 4-byte Reload
	mov	r5, #1
	mov	r6, #0
	movt	r11, #16368
	mov	r7, #0
	mov	r4, #0
.LBB0_100:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, #0
	mov	r1, r11
	bl	__aeabi_ddiv
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r4
	bl	__aeabi_dadd
	mov	r7, r0
	mov	r0, r5
	mov	r4, r1
	bl	__aeabi_i2f
	mov	r1, r0
	mov	r0, r9
	bl	__aeabi_fmul
	mov	r1, r6
	bl	__aeabi_fadd
	add	r5, r5, #1
	mov	r6, r0
	cmp	r5, #101
	bne	.LBB0_100
@ %bb.101:
	mov	r0, #10
	mov	r5, #0
	strb	r0, [sp, #123]
.LBB0_102:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r7
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r5
	add	r5, r5, #1
	sub	r2, r7, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r7, #9
	rscs	r2, r4, #0
	mov	r7, r0
	mov	r4, r1
	blo	.LBB0_102
@ %bb.103:
	sub	r0, r8, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldr	r9, [sp, #68]                   @ 4-byte Reload
	mov	r5, #0
	mov	r4, #0
	strb	r0, [sp, #123]
.LBB0_104:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_104
@ %bb.105:
	sub	r0, r8, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldrd	r10, r11, [sp, #72]             @ 8-byte Reload
	ldrd	r6, r7, [sp, #80]               @ 8-byte Reload
	mov	r2, r10
	mov	r3, r11
	strb	r0, [sp, #123]
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	mov	r4, #0
	moveq	r7, r11
	movne	r10, r6
.LBB0_106:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r10
	mov	r1, r7
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r4
	add	r4, r4, #1
	sub	r2, r10, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r10, #9
	rscs	r2, r7, #0
	mov	r10, r0
	mov	r7, r1
	blo	.LBB0_106
@ %bb.107:
	sub	r0, r8, r4
	add	r2, r4, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r5, #0
	mov	r4, #0
	ldr	r0, [sp, #56]                   @ 4-byte Reload
	cmp	r0, #0
	ldr	r0, [sp, #64]                   @ 4-byte Reload
	movne	r9, r0
.LBB0_108:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r9
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r5
	add	r5, r5, #1
	sub	r2, r9, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r9, #9
	rscs	r2, r4, #0
	mov	r9, r0
	mov	r4, r1
	blo	.LBB0_108
@ %bb.109:
	sub	r0, r8, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #124
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.110:
.LCPI0_5:
	.long	vd-(.LPC0_5+8)
.LCPI0_6:
	.long	vd-(.LPC0_6+8)
.LCPI0_7:
	.long	vd-(.LPC0_7+8)
.LCPI0_8:
	.long	vd-(.LPC0_8+8)
.LCPI0_9:
	.long	vd-(.LPC0_9+8)
.LCPI0_10:
	.long	vf-(.LPC0_10+8)
.LCPI0_11:
	.long	vd-(.LPC0_11+8)
.LCPI0_12:
	.long	vd-(.LPC0_12+8)
.LCPI0_13:
	.long	vd-(.LPC0_13+8)
.LCPI0_14:
	.long	vd-(.LPC0_14+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	vd,%object                      @ @vd
	.data
	.p2align	3, 0x0
vd:
	.long	0                               @ double 1.5
	.long	1073217536
	.long	0                               @ double -2.25
	.long	3221356544
	.long	2576980378                      @ double 0.10000000000000001
	.long	1069128089
	.long	2281731484                      @ double 1.0000000000000001E+300
	.long	2117592124
	.long	0                               @ double -0
	.long	2147483648
	.long	0                               @ double 3
	.long	1074266112
	.long	0                               @ double 2.5
	.long	1074003968
	.long	0                               @ double -2.5
	.long	3221487616
	.long	1620131072                      @ double 1.0E+19
	.long	1138841828
	.long	1620131072                      @ double -1.0E+19
	.long	3286325476
	.long	0                               @ double 4.0E+9
	.long	1106103653
	.size	vd, 88

	.type	vf,%object                      @ @vf
	.p2align	2, 0x0
vf:
	.long	0x3fc00000                      @ float 1.5
	.long	0xc0100000                      @ float -2.25
	.long	0x3dcccccd                      @ float 0.100000001
	.long	0x7f61b1e6                      @ float 3.00000001E+38
	.long	0x80000000                      @ float -0
	.long	0x40400000                      @ float 3
	.long	0x40200000                      @ float 2.5
	.long	0xc0f80000                      @ float -7.75
	.size	vf, 32

	.type	vl,%object                      @ @vl
	.p2align	3, 0x0
vl:
	.long	4294967291                      @ 0xfffffffffffffffb
	.long	4294967295
	.long	1                               @ 0x20000000000001
	.long	2097152
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.size	vl, 24

	.type	vu,%object                      @ @vu
	.p2align	3, 0x0
vu:
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	1                               @ 0x8000000000000001
	.long	2147483648
	.size	vu, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym vd
	.addrsig_sym vf
	.addrsig_sym vl
	.addrsig_sym vu
	.eabi_attribute	30, 3	@ Tag_ABI_optimization_goals
