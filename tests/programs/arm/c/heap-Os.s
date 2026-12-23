	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.cpu	cortex-a15
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	neon-vfpv4
	.eabi_attribute	36, 1	@ Tag_FP_HP_extension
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
	.eabi_attribute	28, 1	@ Tag_ABI_VFP_args
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"heap.c"
	.globl	main                            @ -- Begin function main
	.p2align	3
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#84
	sub	sp, sp, #84
	mvn	r1, #0
	mov	r0, #34
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, #0
	mov	r2, #12288
	mov	r3, #3
	mov	r6, #0
	bl	sys6
	mov	r10, r0
	mov	r0, #10
	mov	r5, r10
	add	r7, sp, #24
	bfc	r5, #12, #20
	mov	r4, #0
	strb	r0, [sp, #47]
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r7, r6
	add	r6, r6, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_1
@ %bb.2:
	sub	r0, r7, r6
	movw	r3, #49152
	add	r1, r0, #23
	add	r2, r6, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	movt	r3, #65534
	mov	r5, #0
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r10, -r0]
	rsb	r1, r5, r5, lsl #5
	sub	r0, r0, #1
	add	r5, r1, r2
	add	r1, r3, #69632
	cmp	r0, r1
	bne	.LBB0_3
@ %bb.4:
	mov	r0, #10
	mov	r6, #0
	mov	r4, #0
	add	r7, sp, #24
	str	r1, [sp, #16]                   @ 4-byte Spill
	strb	r0, [sp, #47]
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r7, r6
	add	r6, r6, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_5
@ %bb.6:
	adr	r0, .LCPI0_4
	vmov.i8	q9, #0x7
	vld1.64	{d16, d17}, [r0]
	sub	r0, r7, r6
	vmov.i8	q10, #0x10
	add	r1, r0, #23
	add	r2, r6, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	b	.LBB0_8
	.p2align	3
@ %bb.7:
.LCPI0_4:
	.byte	0                               @ 0x0
	.byte	1                               @ 0x1
	.byte	2                               @ 0x2
	.byte	3                               @ 0x3
	.byte	4                               @ 0x4
	.byte	5                               @ 0x5
	.byte	6                               @ 0x6
	.byte	7                               @ 0x7
	.byte	8                               @ 0x8
	.byte	9                               @ 0x9
	.byte	10                              @ 0xa
	.byte	11                              @ 0xb
	.byte	12                              @ 0xc
	.byte	13                              @ 0xd
	.byte	14                              @ 0xe
	.byte	15                              @ 0xf
	.p2align	2
.LBB0_8:                                @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x1
	add	r1, r10, r0
	vmla.i8	q11, q8, q9
	add	r0, r0, #16
	cmp	r0, #12288
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r1]
	bne	.LBB0_8
@ %bb.9:
	add	r8, r10, #4096
	mov	r7, #91
	mov	r1, #1
	mov	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	mov	r6, r0
	asr	r4, r6, #31
	mov	r0, #10
	mov	r5, #0
	strb	r0, [sp, #47]
	add	r9, sp, #24
.LBB0_10:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_10
@ %bb.11:
	sub	r0, r9, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #50
	mov	r2, #4096
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, r8
	mov	r3, #3
	bl	sys6
	sub	r4, r0, r10
	mov	r1, #10
	asr	r6, r4, #31
	mov	r5, #0
	strb	r1, [sp, #47]
.LBB0_12:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r5
	add	r5, r5, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_12
@ %bb.13:
	sub	r0, r9, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	ldr	r3, [sp, #16]                   @ 4-byte Reload
	mov	r6, #0
.LBB0_14:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r10, -r0]
	rsb	r1, r6, r6, lsl #5
	sub	r0, r0, #1
	cmp	r0, r3
	add	r6, r1, r2
	bne	.LBB0_14
@ %bb.15:
	mov	r0, #10
	mov	r5, #0
	mov	r4, #0
	add	r9, sp, #24
	strb	r0, [sp, #47]
.LBB0_16:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_16
@ %bb.17:
	sub	r0, r9, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #34
	mvn	r1, #0
	movt	r0, #16
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, r8
	mov	r2, #4096
	mov	r3, #3
	bl	sys6
	rsb	r4, r0, #0
	mov	r1, #10
	asr	r5, r4, #31
	mov	r6, #0
	strb	r1, [sp, #47]
.LBB0_18:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r6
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
	sub	r0, r9, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #50
	add	r5, r10, #1
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, r5
	mov	r2, #4096
	mov	r3, #3
	bl	sys6
	rsb	r4, r0, #0
	mov	r1, #10
	asr	r6, r4, #31
	mov	r7, #0
	strb	r1, [sp, #47]
.LBB0_20:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r7
	add	r7, r7, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_20
@ %bb.21:
	sub	r0, r9, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #34
	mov	r2, #0
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, #0
	mov	r3, #3
	mov	r7, #0
	bl	sys6
	rsb	r4, r0, #0
	mov	r1, #10
	asr	r6, r4, #31
	strb	r1, [sp, #47]
.LBB0_22:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r7
	add	r7, r7, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_22
@ %bb.23:
	sub	r0, r9, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #32
	mov	r2, #4096
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, #0
	mov	r3, #3
	mov	r7, #0
	bl	sys6
	rsb	r4, r0, #0
	mov	r1, #10
	asr	r6, r4, #31
	strb	r1, [sp, #47]
.LBB0_24:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r7
	add	r7, r7, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_24
@ %bb.25:
	sub	r0, r9, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #2
	mov	r2, #4096
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, #0
	mov	r3, #3
	mov	r7, #0
	bl	sys6
	rsb	r4, r0, #0
	mov	r1, #10
	asr	r6, r4, #31
	strb	r1, [sp, #47]
.LBB0_26:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r7
	add	r7, r7, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_26
@ %bb.27:
	sub	r0, r9, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #91
	mov	r1, #4096
	mov	r2, #0
	mov	r0, r5
	@APP
	svc	#0
	@NO_APP
	rsb	r4, r0, #0
	asr	r5, r4, #31
	mov	r6, #0
	mov	r1, #10
	strb	r1, [sp, #47]
.LBB0_28:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r6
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
	sub	r0, r9, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #91
	mov	r1, #0
	mov	r2, #0
	mov	r0, r10
	@APP
	svc	#0
	@NO_APP
	rsb	r4, r0, #0
	asr	r5, r4, #31
	mov	r6, #0
	mov	r1, #10
	strb	r1, [sp, #47]
.LBB0_30:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r6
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
	sub	r0, r9, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #125
	mov	r1, #4096
	mov	r2, #1
	mov	r0, r10
	@APP
	svc	#0
	@NO_APP
	mov	r5, r0
	asr	r4, r5, #31
	mov	r0, #10
	mov	r6, #0
	strb	r0, [sp, #47]
.LBB0_32:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r6
	add	r6, r6, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_32
@ %bb.33:
	sub	r0, r9, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #125
	mov	r1, #4096
	mov	r2, #3
	mov	r0, r10
	@APP
	svc	#0
	@NO_APP
	mov	r5, r0
	asr	r4, r5, #31
	mov	r0, #10
	mov	r6, #0
	strb	r0, [sp, #47]
.LBB0_34:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r6
	add	r6, r6, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_34
@ %bb.35:
	sub	r0, r9, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, #0
	@APP
	svc	#0
	@NO_APP
	mov	r8, r0
	mov	r6, r8
	mov	r0, #10
	bfc	r6, #12, #20
	mov	r5, #0
	mov	r4, #0
	strb	r0, [sp, #47]
.LBB0_36:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_36
@ %bb.37:
	sub	r0, r9, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #10000
	add	r0, r8, r0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	sub	r4, r0, r8
	mov	r1, #10
	asr	r6, r4, #31
	mov	r5, #0
	strb	r1, [sp, #47]
.LBB0_38:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r5
	add	r5, r5, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_38
@ %bb.39:
	sub	r0, r9, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	movw	r0, #10000
	mov	r1, r8
.LBB0_40:                               @ =>This Inner Loop Header: Depth=1
	rsb	r2, r6, r6, lsl #5
	ldrb	r3, [r1], #1
	subs	r0, r0, #1
	add	r6, r2, r3
	bne	.LBB0_40
@ %bb.41:
	mov	r0, #10
	mov	r5, #0
	mov	r4, #0
	add	r7, sp, #24
	strb	r0, [sp, #47]
.LBB0_42:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r7, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_42
@ %bb.43:
	adr	r0, .LCPI0_5
	vmov.i8	q9, #0x7
	vld1.64	{d16, d17}, [r0]
	sub	r0, r7, r5
	vmov.i8	q10, #0x10
	add	r1, r0, #23
	add	r2, r5, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #10000
	mov	r1, r8
	b	.LBB0_45
	.p2align	3
@ %bb.44:
.LCPI0_5:
	.byte	0                               @ 0x0
	.byte	1                               @ 0x1
	.byte	2                               @ 0x2
	.byte	3                               @ 0x3
	.byte	4                               @ 0x4
	.byte	5                               @ 0x5
	.byte	6                               @ 0x6
	.byte	7                               @ 0x7
	.byte	8                               @ 0x8
	.byte	9                               @ 0x9
	.byte	10                              @ 0xa
	.byte	11                              @ 0xb
	.byte	12                              @ 0xc
	.byte	13                              @ 0xd
	.byte	14                              @ 0xe
	.byte	15                              @ 0xf
	.p2align	2
.LBB0_45:                               @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x3
	subs	r0, r0, #16
	vmla.i8	q11, q8, q9
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r1]!
	bne	.LBB0_45
@ %bb.46:
	mov	r6, #0
	movw	r0, #10000
	mov	r1, r8
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	rsb	r2, r6, r6, lsl #5
	ldrb	r3, [r1], #1
	subs	r0, r0, #1
	add	r6, r2, r3
	bne	.LBB0_47
@ %bb.48:
	mov	r0, #10
	mov	r5, #0
	mov	r4, #0
	add	r9, sp, #24
	strb	r0, [sp, #47]
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_49
@ %bb.50:
	sub	r0, r9, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #5000
	add	r0, r8, r0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	sub	r4, r0, r8
	mov	r1, #10
	asr	r6, r4, #31
	mov	r5, #0
	strb	r1, [sp, #47]
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r5
	add	r5, r5, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_51
@ %bb.52:
	sub	r0, r9, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #20000
	add	r0, r8, r0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	sub	r4, r0, r8
	mov	r1, #10
	asr	r6, r4, #31
	mov	r5, #0
	strb	r1, [sp, #47]
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r9, r5
	add	r5, r5, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_53
@ %bb.54:
	sub	r0, r9, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	movw	r0, #5000
	mov	r1, r8
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	rsb	r2, r6, r6, lsl #5
	ldrb	r3, [r1], #1
	subs	r0, r0, #1
	add	r6, r2, r3
	bne	.LBB0_55
@ %bb.56:
	mov	r0, #10
	mov	r5, #0
	mov	r4, #0
	add	r7, sp, #24
	strb	r0, [sp, #47]
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r7, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_57
@ %bb.58:
	sub	r0, r7, r5
	str	r10, [sp, #12]                  @ 4-byte Spill
	add	r1, r0, #23
	add	r2, r5, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r0, r8, #8192
	mov	r6, #0
	movw	r1, #11808
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	rsb	r2, r6, r6, lsl #5
	ldrb	r3, [r0], #1
	subs	r1, r1, #1
	add	r6, r2, r3
	bne	.LBB0_59
@ %bb.60:
	mov	r0, #10
	mov	r5, #0
	mov	r4, #0
	add	r10, sp, #24
	strb	r0, [sp, #47]
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r10, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_61
@ %bb.62:
	sub	r0, r10, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, #4096
	@APP
	svc	#0
	@NO_APP
	sub	r4, r0, r8
	asr	r6, r4, #31
	mov	r5, #0
	mov	r1, #10
	strb	r1, [sp, #47]
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r10, r5
	add	r5, r5, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_63
@ %bb.64:
	sub	r0, r10, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	sub	r4, r0, r8
	asr	r5, r4, #31
	mov	r6, #0
	mov	r1, #10
	strb	r1, [sp, #47]
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r10, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_65
@ %bb.66:
	vmov.i32	q8, #0x0
	sub	r0, r10, r6
	add	r1, r0, #23
	add	r2, r6, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r10
	mov	r9, #0
	vst1.64	{d16, d17}, [r0]!
	mov	r3, #40
	vst1.64	{d16, d17}, [r0]
	mov	r7, #37
	ldr	r8, .LCPI0_1
	mov	r5, #0
	mov	lr, #0
	mov	r6, r10
.LPC0_0:
	add	r8, pc, r8
.LBB0_67:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_68 Depth 2
                                        @     Child Loop BB0_73 Depth 2
                                        @     Child Loop BB0_75 Depth 2
	add	r0, lr, lr, lsl #2
	uxth	r2, r9
	movw	r4, #8389
	lsr	r2, r2, #2
	and	r10, r0, #7
	ldr	r0, [r6, r10, lsl #2]
	smulbb	r2, r2, r4
	cmp	r0, #0
	ldrne	r1, .LCPI0_2
.LPC0_1:
	ldrne	r1, [pc, r1]
	strne	r1, [r0, #-8]!
	strne	r0, [r8]
	mul	r0, lr, r7
	uxth	r1, r0
	lsr	r1, r1, #2
	smulbb	r1, r1, r4
	mov	r4, #500
	lsr	r1, r1, #20
	mls	r0, r1, r4, r0
	lsr	r1, r2, #20
	mls	r1, r1, r4, r3
	add	r0, r0, #40
	uxth	r0, r0
	uxth	r11, r1
	add	r0, r0, #15
	and	r4, r0, #2032
.LBB0_68:                               @   Parent Loop BB0_67 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r8
	ldr	r8, [r8]
	cmp	r8, #0
	beq	.LBB0_71
@ %bb.69:                               @   in Loop: Header=BB0_68 Depth=2
	ldr	r1, [r8, #4]
	cmp	r1, r4
	blt	.LBB0_68
@ %bb.70:                               @   in Loop: Header=BB0_67 Depth=1
	ldr	r1, [r8], #8
	str	r1, [r0]
	b	.LBB0_72
.LBB0_71:                               @   in Loop: Header=BB0_67 Depth=1
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, #0
	@APP
	svc	#0
	@NO_APP
	mov	r12, r0
	add	r0, r0, #8
	str	r0, [sp, #20]                   @ 4-byte Spill
	add	r6, r0, r4
	mov	r0, r6
	@APP
	svc	#0
	@NO_APP
	cmp	r6, r0
	mov	r8, #0
	ldreq	r8, [sp, #20]                   @ 4-byte Reload
	mov	r7, #37
	add	r6, sp, #24
	streq	r4, [r12, #4]
.LBB0_72:                               @   in Loop: Header=BB0_67 Depth=1
	mov	r0, lr
	mov	r1, r8
	mov	r2, r11
	str	r8, [r6, r10, lsl #2]
.LBB0_73:                               @   Parent Loop BB0_67 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strb	r0, [r1], #1
	add	r0, r0, #7
	subs	r2, r2, #1
	bne	.LBB0_73
@ %bb.74:                               @   in Loop: Header=BB0_67 Depth=1
	mov	r0, #0
.LBB0_75:                               @   Parent Loop BB0_67 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r0, r0, r0, lsl #5
	ldrb	r1, [r8], #1
	subs	r11, r11, #1
	add	r0, r0, r1
	bne	.LBB0_75
@ %bb.76:                               @   in Loop: Header=BB0_67 Depth=1
	ldr	r8, .LCPI0_3
	add	lr, lr, #1
	add	r5, r0, r5
	add	r9, r9, #37
	add	r3, r3, #37
	cmp	lr, #400
.LPC0_2:
	add	r8, pc, r8
	bne	.LBB0_67
@ %bb.77:
	mov	r0, #10
	mov	r6, #0
	add	r7, sp, #60
	mov	r4, #0
	strb	r0, [sp, #83]
.LBB0_78:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r7, r6
	add	r6, r6, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	subs	r2, r5, #10
	sbcs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	bhs	.LBB0_78
@ %bb.79:
	sub	r0, r7, r6
	movw	r8, #64536
	add	r1, r0, #23
	add	r2, r6, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r0, sp, #24
	mov	r6, #0
	add	r0, r0, #23
	movt	r8, #65535
	mov	r10, #0
	str	r0, [sp, #20]                   @ 4-byte Spill
.LBB0_80:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_81 Depth 2
                                        @     Child Loop BB0_83 Depth 2
                                        @     Child Loop BB0_85 Depth 2
                                        @     Child Loop BB0_87 Depth 2
                                        @     Child Loop BB0_89 Depth 2
                                        @     Child Loop BB0_91 Depth 2
	movw	r2, #34464
	mov	r1, #33
	mvn	r0, #0
	str	r1, [sp]
	str	r0, [sp, #4]
	mov	r0, #192
	mov	r1, #0
	movt	r2, #1
	mov	r3, #3
	bl	sys6
	mov	r1, #0
	mov	r3, #0
.LBB0_81:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r2, r3, r3, lsl #5
	ldrb	r3, [r0, -r1]
	sub	r1, r1, #1
	cmn	r1, #100
	add	r3, r2, r3
	bne	.LBB0_81
@ %bb.82:                               @   in Loop: Header=BB0_80 Depth=1
	movw	r1, #33464
	mov	r2, #0
	movt	r1, #1
	mov	r5, #0
	add	r1, r0, r1
.LBB0_83:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r7, r5, r5, lsl #5
	ldrb	r5, [r1, -r2]
	sub	r2, r2, #1
	cmp	r2, r8
	add	r5, r7, r5
	bne	.LBB0_83
@ %bb.84:                               @   in Loop: Header=BB0_80 Depth=1
	mov	r2, #0
	mov	r7, r0
.LBB0_85:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	add	r4, r10, r2
	add	r2, r2, #7
	strb	r4, [r7], #1
	cmp	r2, #700
	bne	.LBB0_85
@ %bb.86:                               @   in Loop: Header=BB0_80 Depth=1
	mov	r2, #0
	mov	r7, r10
.LBB0_87:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strb	r7, [r1, -r2]
	sub	r2, r2, #1
	add	r7, r7, #7
	cmp	r2, r8
	bne	.LBB0_87
@ %bb.88:                               @   in Loop: Header=BB0_80 Depth=1
	movw	r2, #34464
	mov	r11, #0
	mov	r1, r0
	movt	r2, #1
.LBB0_89:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r7, r11, r11, lsl #5
	ldrb	r4, [r1], #1
	subs	r2, r2, #1
	add	r11, r7, r4
	bne	.LBB0_89
@ %bb.90:                               @   in Loop: Header=BB0_80 Depth=1
	movw	r1, #34464
	mov	r7, #91
	movt	r1, #1
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, r0
	mov	r0, #10
	strb	r0, [sp, #47]
	add	r0, r3, r6
	asr	r4, r7, #31
	mov	r9, #0
	add	r5, r0, r5
	add	r6, sp, #24
.LBB0_91:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r7
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r6, r9
	add	r9, r9, #1
	sub	r2, r7, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r7, #9
	rscs	r2, r4, #0
	mov	r7, r0
	mov	r4, r1
	blo	.LBB0_91
@ %bb.92:                               @   in Loop: Header=BB0_80 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	add	r10, r10, #1
	add	r6, r5, r11
	cmp	r10, #40
	sub	r1, r0, r9
	add	r2, r9, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	bne	.LBB0_80
@ %bb.93:
	mov	r0, #10
	mov	r5, #0
	mov	r4, #0
	add	r7, sp, #24
	strb	r0, [sp, #47]
.LBB0_94:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r7, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_94
@ %bb.95:
	sub	r0, r7, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #34
	mov	r2, #8192
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, #0
	mov	r3, #3
	mov	r4, #0
	bl	sys6
	mov	r1, r0
	adr	r0, .LCPI0_0
	vld1.64	{d16, d17}, [r0]
	vmov.i8	q9, #0x7
	vmov.i8	q10, #0x10
	ldr	r9, [sp, #12]                   @ 4-byte Reload
.LBB0_96:                               @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x9
	add	r0, r1, r4
	vmla.i8	q11, q8, q9
	add	r4, r4, #16
	cmp	r4, #8192
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r0]
	bne	.LBB0_96
@ %bb.97:
	mov	r0, #0
	mov	r4, #0
.LBB0_98:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r1, r0]
	rsb	r2, r4, r4, lsl #5
	add	r0, r0, #1
	cmp	r0, #8192
	add	r4, r2, r3
	bne	.LBB0_98
@ %bb.99:
	mov	r7, #0
	mov	r6, #1
	mov	r0, #163
	mov	r2, #8192
	mov	r3, #81920
	strd	r6, r7, [sp]
	bl	sys6
	mov	r5, r0
	mov	r0, #0
.LBB0_100:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r5, r7]
	rsb	r0, r0, r0, lsl #5
	add	r7, r7, #1
	cmp	r7, #8192
	add	r0, r0, r1
	bne	.LBB0_100
@ %bb.101:
	sub	r0, r0, r4
	movw	r3, #49152
	clz	r0, r0
	mov	r1, #10
	lsr	r0, r0, #5
	strb	r1, [sp, #47]
	movt	r3, #65534
	orr	r0, r0, #48
	mov	r7, #4
	strb	r0, [sp, #46]
	add	r0, sp, #24
	add	r1, r0, #22
	mov	r2, #2
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r0, r3, #73728
	mov	r6, #0
.LBB0_102:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r5, -r0]
	rsb	r1, r6, r6, lsl #5
	sub	r0, r0, #1
	cmp	r0, r3
	add	r6, r1, r2
	bne	.LBB0_102
@ %bb.103:
	mov	r0, #10
	mov	r7, #0
	mov	r4, #0
	add	r8, sp, #24
	strb	r0, [sp, #47]
.LBB0_104:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r7
	add	r7, r7, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_104
@ %bb.105:
	sub	r0, r8, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	mov	r0, #163
	mov	r1, r5
	mov	r2, #81920
	mov	r3, #4096
	str	r7, [sp]
	str	r7, [sp, #4]
	bl	sys6
	sub	r4, r0, r5
	mov	r1, #10
	asr	r6, r4, #31
	strb	r1, [sp, #47]
.LBB0_106:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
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
	rscs	r2, r6, #0
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_106
@ %bb.107:
	sub	r0, r8, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	mov	r6, #0
.LBB0_108:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r5, r0]
	rsb	r1, r6, r6, lsl #5
	add	r0, r0, #1
	cmp	r0, #4096
	add	r6, r1, r2
	bne	.LBB0_108
@ %bb.109:
	mov	r0, #10
	mov	r5, #0
	mov	r4, #0
	add	r7, sp, #24
	strb	r0, [sp, #47]
.LBB0_110:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r7, r5
	add	r5, r5, #1
	sub	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r6, #9
	rscs	r2, r4, #0
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_110
@ %bb.111:
	sub	r0, r7, r5
	add	r2, r5, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	ldr	r3, [sp, #16]                   @ 4-byte Reload
	mov	r5, #0
.LBB0_112:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r9, -r0]
	rsb	r1, r5, r5, lsl #5
	sub	r0, r0, #1
	cmp	r0, r3
	add	r5, r1, r2
	bne	.LBB0_112
@ %bb.113:
	mov	r0, #10
	mov	r6, #0
	mov	r4, #0
	add	r7, sp, #24
	strb	r0, [sp, #47]
.LBB0_114:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r7, r6
	add	r6, r6, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_114
@ %bb.115:
	sub	r0, r7, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #84
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	3
@ %bb.116:
.LCPI0_0:
	.byte	0                               @ 0x0
	.byte	1                               @ 0x1
	.byte	2                               @ 0x2
	.byte	3                               @ 0x3
	.byte	4                               @ 0x4
	.byte	5                               @ 0x5
	.byte	6                               @ 0x6
	.byte	7                               @ 0x7
	.byte	8                               @ 0x8
	.byte	9                               @ 0x9
	.byte	10                              @ 0xa
	.byte	11                              @ 0xb
	.byte	12                              @ 0xc
	.byte	13                              @ 0xd
	.byte	14                              @ 0xe
	.byte	15                              @ 0xf
.LCPI0_1:
	.long	unused-(.LPC0_0+8)
.LCPI0_2:
	.long	unused-(.LPC0_1+8)
.LCPI0_3:
	.long	unused-(.LPC0_2+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function sys6
	.type	sys6,%function
	.code	32                              @ @sys6
sys6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	mov	lr, r3
	mov	r12, r1
	mov	r7, r0
	mov	r1, r2
	ldr	r3, [sp, #16]
	mov	r2, lr
	ldr	r4, [sp, #20]
	mov	r5, #0
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	pop	{r4, r5, r7, pc}
.Lfunc_end1:
	.size	sys6, .Lfunc_end1-sys6
	.cantunwind
	.fnend
                                        @ -- End function
	.type	unused,%object                  @ @unused
	.local	unused
	.comm	unused,4,4
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 3	@ Tag_ABI_optimization_goals
