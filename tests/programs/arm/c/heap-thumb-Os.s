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
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#76
	sub	sp, #76
	mov.w	r0, #-1
	movs	r1, #34
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	mov.w	r2, #12288
	movs	r3, #3
	mov.w	r8, #0
	bl	sys6
	mov	r9, r0
	movs	r0, #10
	mov	r5, r9
	add	r6, sp, #16
	bfc	r5, #12, #20
	movs	r7, #0
	movs	r4, #0
	strb.w	r0, [sp, #39]
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r8, r4
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_1
@ %bb.2:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	movs	r5, #0
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb.w	r1, [r9, r0]
	rsb	r2, r5, r5, lsl #5
	adds	r0, #1
	cmp.w	r0, #12288
	add.w	r5, r2, r1
	bne	.LBB0_3
@ %bb.4:
	movs	r0, #10
	mov.w	r8, #0
	movs	r6, #0
	movs	r4, #0
	add	r7, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r7, r6
	subs	r6, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r8, r4
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_5
@ %bb.6:
	adr.w	r0, .LCPI0_0
	vmov.i8	q9, #0x7
	vld1.64	{d16, d17}, [r0]
	adds	r0, r7, r6
	vmov.i8	q10, #0x10
	add.w	r1, r0, #23
	rsb.w	r2, r6, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x1
	add.w	r1, r9, r0
	vmla.i8	q11, q8, q9
	adds	r0, #16
	cmp.w	r0, #12288
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r1]
	bne	.LBB0_7
@ %bb.8:
	str.w	r9, [sp, #8]                    @ 4-byte Spill
	add.w	r8, r9, #4096
	mov	r0, r9
	movs	r7, #91
	movs	r1, #1
	movs	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	mov	r6, r0
	movs	r0, #10
	movs	r5, #0
	asr.w	r4, r6, #31
	movs	r7, #0
	add.w	r9, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r5, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_9
@ %bb.10:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #50
	mov.w	r2, #4096
	strd	r1, r0, [sp]
	movs	r0, #192
	mov	r1, r8
	movs	r3, #3
	bl	sys6
	movs	r1, #10
	movs	r4, #0
	strb.w	r1, [sp, #39]
	movs	r5, #0
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	subs	r6, r0, r1
	asrs	r7, r6, #31
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r4, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB0_11
@ %bb.12:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	ldr	r3, [sp, #8]                    @ 4-byte Reload
	movs	r6, #0
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r3, r0]
	rsb	r2, r6, r6, lsl #5
	adds	r0, #1
	cmp.w	r0, #12288
	add.w	r6, r2, r1
	bne	.LBB0_13
@ %bb.14:
	movs	r0, #10
	movs	r7, #0
	movs	r5, #0
	movs	r4, #0
	add.w	r9, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r7, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_15
@ %bb.16:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #34
	mov.w	r0, #-1
	movt	r1, #16
	strd	r1, r0, [sp]
	movs	r0, #192
	mov	r1, r8
	mov.w	r2, #4096
	movs	r3, #3
	bl	sys6
	rsbs	r5, r0, #0
	movs	r1, #10
	asr.w	r4, r5, #31
	movs	r6, #0
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r6, r4
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_17
@ %bb.18:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #50
	mov.w	r2, #4096
	strd	r1, r0, [sp]
	movs	r3, #3
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add.w	r8, r0, #1
	movs	r0, #192
	mov	r1, r8
	bl	sys6
	rsbs	r6, r0, #0
	movs	r1, #10
	asr.w	r4, r6, #31
	movs	r7, #0
	movs	r5, #0
	strb.w	r1, [sp, #39]
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r7, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_19
@ %bb.20:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #34
	movs	r2, #0
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	movs	r7, #0
	bl	sys6
	rsbs	r4, r0, #0
	movs	r1, #10
	asr.w	r6, r4, #31
	movs	r5, #0
	strb.w	r1, [sp, #39]
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r7, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_21
@ %bb.22:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #32
	mov.w	r2, #4096
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	movs	r7, #0
	bl	sys6
	rsbs	r4, r0, #0
	movs	r1, #10
	asr.w	r6, r4, #31
	movs	r5, #0
	strb.w	r1, [sp, #39]
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r7, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_23
@ %bb.24:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #2
	mov.w	r2, #4096
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	movs	r7, #0
	bl	sys6
	rsbs	r4, r0, #0
	movs	r1, #10
	asr.w	r6, r4, #31
	movs	r5, #0
	strb.w	r1, [sp, #39]
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r7, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_25
@ %bb.26:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #91
	mov.w	r1, #4096
	movs	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	rsbs	r4, r0, #0
	movs	r1, #10
	movs	r6, #0
	asr.w	r5, r4, #31
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_27:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r6, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_27
@ %bb.28:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #91
	movs	r1, #0
	movs	r2, #0
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	@APP
	svc	#0
	@NO_APP
	rsbs	r4, r0, #0
	movs	r1, #10
	movs	r6, #0
	asr.w	r5, r4, #31
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r6, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_29
@ %bb.30:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #125
	mov.w	r1, #4096
	movs	r2, #1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	@APP
	svc	#0
	@NO_APP
	mov	r5, r0
	movs	r0, #10
	asr.w	r4, r5, #31
	movs	r6, #0
	movs	r7, #0
	strb.w	r0, [sp, #39]
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r6, r4
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_31
@ %bb.32:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #125
	mov.w	r1, #4096
	movs	r2, #3
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	@APP
	svc	#0
	@NO_APP
	mov	r5, r0
	movs	r0, #10
	asr.w	r4, r5, #31
	movs	r6, #0
	movs	r7, #0
	strb.w	r0, [sp, #39]
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r6, r4
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_33
@ %bb.34:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	movs	r0, #0
	@APP
	svc	#0
	@NO_APP
	mov	r8, r0
	mov	r4, r8
	movs	r0, #10
	bfc	r4, #12, #20
	movs	r5, #0
	movs	r7, #0
	strb.w	r0, [sp, #39]
	movs	r6, #0
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r5, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_35
@ %bb.36:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #10000
	add	r0, r8
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	@APP
	svc	#0
	@NO_APP
	sub.w	r4, r0, r8
	movs	r1, #10
	movs	r5, #0
	asr.w	r6, r4, #31
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_37:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r5, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_37
@ %bb.38:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r6, #0
	movw	r0, #10000
	mov	r1, r8
.LBB0_39:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r1], #1
	rsb	r3, r6, r6, lsl #5
	subs	r0, #1
	add.w	r6, r3, r2
	bne	.LBB0_39
@ %bb.40:
	movs	r0, #10
	mov.w	r9, #0
	movs	r5, #0
	movs	r4, #0
	add	r7, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r7, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r9, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_41
@ %bb.42:
	adr.w	r0, .LCPI0_0
	vmov.i8	q9, #0x7
	vld1.64	{d16, d17}, [r0]
	adds	r0, r7, r5
	vmov.i8	q10, #0x10
	add.w	r1, r0, #23
	rsb.w	r2, r5, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #10000
	mov	r1, r8
.LBB0_43:                               @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x3
	subs	r0, #16
	vmla.i8	q11, q8, q9
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r1]!
	bne	.LBB0_43
@ %bb.44:
	movs	r6, #0
	movw	r0, #10000
	mov	r1, r8
.LBB0_45:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r1], #1
	rsb	r3, r6, r6, lsl #5
	subs	r0, #1
	add.w	r6, r3, r2
	bne	.LBB0_45
@ %bb.46:
	movs	r0, #10
	movs	r7, #0
	movs	r5, #0
	movs	r4, #0
	add.w	r9, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r7, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_47
@ %bb.48:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #5000
	add	r0, r8
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	@APP
	svc	#0
	@NO_APP
	sub.w	r4, r0, r8
	movs	r1, #10
	movs	r5, #0
	asr.w	r6, r4, #31
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r5, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_49
@ %bb.50:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #20000
	add	r0, r8
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	@APP
	svc	#0
	@NO_APP
	sub.w	r4, r0, r8
	movs	r1, #10
	movs	r5, #0
	asr.w	r6, r4, #31
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r5, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_51
@ %bb.52:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r6, #0
	movw	r0, #5000
	mov	r1, r8
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r1], #1
	rsb	r3, r6, r6, lsl #5
	subs	r0, #1
	add.w	r6, r3, r2
	bne	.LBB0_53
@ %bb.54:
	movs	r0, #10
	mov.w	r9, #0
	movs	r5, #0
	movs	r4, #0
	add	r7, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r7, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r9, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_55
@ %bb.56:
	adds	r0, r7, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add.w	r0, r8, #8192
	movs	r6, #0
	movw	r1, #11808
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r0], #1
	rsb	r3, r6, r6, lsl #5
	subs	r1, #1
	add.w	r6, r3, r2
	bne	.LBB0_57
@ %bb.58:
	movs	r0, #10
	movs	r7, #0
	movs	r5, #0
	movs	r4, #0
	add.w	r9, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r7, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_59
@ %bb.60:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	mov.w	r0, #4096
	@APP
	svc	#0
	@NO_APP
	sub.w	r4, r0, r8
	movs	r1, #10
	movs	r5, #0
	asr.w	r6, r4, #31
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r5, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_61
@ %bb.62:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	sub.w	r4, r0, r8
	movs	r1, #10
	movs	r6, #0
	asr.w	r5, r4, #31
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r6, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_63
@ %bb.64:
	vmov.i32	q8, #0x0
	add.w	r0, r9, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r9
	mov.w	r11, #0
	vst1.64	{d16, d17}, [r0]!
	mov.w	r8, #40
	movs	r7, #37
	movs	r5, #0
	movs	r4, #0
	vst1.64	{d16, d17}, [r0]
.LBB0_65:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_68 Depth 2
                                        @     Child Loop BB0_75 Depth 2
                                        @     Child Loop BB0_77 Depth 2
	add.w	r0, r4, r4, lsl #2
	and	r0, r0, #7
	str	r0, [sp, #12]                   @ 4-byte Spill
	ldr.w	r0, [r9, r0, lsl #2]
	cbz	r0, .LBB0_67
@ %bb.66:                               @   in Loop: Header=BB0_65 Depth=1
	ldr	r1, .LCPI0_3
.LPC0_0:
	add	r1, pc
	ldr	r2, [r1]
	str	r2, [r0, #-8]!
	str	r0, [r1]
.LBB0_67:                               @   in Loop: Header=BB0_65 Depth=1
	mul	r0, r4, r7
	movw	r3, #8389
	uxth.w	r2, r11
	lsrs	r2, r2, #2
	uxth	r1, r0
	muls	r2, r3, r2
	lsr.w	r1, r1, #2
	mul	r1, r3, r1
	mov.w	r3, #500
	lsr.w	r1, r1, #20
	mls	r0, r1, r3, r0
	lsrs	r1, r2, #20
	mls	r1, r1, r3, r8
	ldr	r3, .LCPI0_4
	adds	r0, #40
.LPC0_1:
	add	r3, pc
	uxth	r0, r0
	uxth.w	lr, r1
	adds	r0, #15
	and	r6, r0, #2032
.LBB0_68:                               @   Parent Loop BB0_65 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r3
	ldr	r3, [r3]
	cbz	r3, .LBB0_73
@ %bb.69:                               @   in Loop: Header=BB0_68 Depth=2
	ldr	r1, [r3, #4]
	cmp	r1, r6
	blt	.LBB0_68
@ %bb.70:                               @   in Loop: Header=BB0_65 Depth=1
	ldr	r1, [r3], #8
	str	r1, [r0]
	b	.LBB0_74
	.p2align	2
@ %bb.71:
.LCPI0_3:
	.long	unused-(.LPC0_0+4)
	.p2align	2
@ %bb.72:
.LCPI0_4:
	.long	unused-(.LPC0_1+4)
	.p2align	1
.LBB0_73:                               @   in Loop: Header=BB0_65 Depth=1
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	movs	r0, #0
	@APP
	svc	#0
	@NO_APP
	add.w	r10, r0, #8
	mov	r12, r0
	add.w	r9, r10, r6
	movs	r3, #0
	mov	r0, r9
	@APP
	svc	#0
	@NO_APP
	movs	r7, #37
	cmp	r9, r0
	itt	eq
	streq.w	r6, [r12, #4]
	moveq	r3, r10
.LBB0_74:                               @   in Loop: Header=BB0_65 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	add.w	r9, sp, #16
	mov	r1, r3
	mov	r2, lr
	str.w	r3, [r9, r0, lsl #2]
	mov	r0, r4
.LBB0_75:                               @   Parent Loop BB0_65 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strb	r0, [r1], #1
	adds	r0, #7
	subs	r2, #1
	bne	.LBB0_75
@ %bb.76:                               @   in Loop: Header=BB0_65 Depth=1
	movs	r0, #0
.LBB0_77:                               @   Parent Loop BB0_65 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r1, [r3], #1
	rsb	r0, r0, r0, lsl #5
	subs.w	lr, lr, #1
	add	r0, r1
	bne	.LBB0_77
@ %bb.78:                               @   in Loop: Header=BB0_65 Depth=1
	adds	r4, #1
	add	r5, r0
	add.w	r11, r11, #37
	add.w	r8, r8, #37
	cmp.w	r4, #400
	bne	.LBB0_65
@ %bb.79:
	movs	r0, #10
	movs	r6, #0
	add	r7, sp, #52
	movs	r4, #0
	strb.w	r0, [sp, #75]
.LBB0_80:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r7, r6
	subs	r6, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	subs.w	r2, r5, #10
	sbcs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	bhs	.LBB0_80
@ %bb.81:
	adds	r0, r7, r6
	rsb.w	r2, r6, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r0, sp, #16
	adds	r0, #23
	mov.w	r10, #0
	movs	r6, #0
	mov.w	r8, #0
	str	r0, [sp, #12]                   @ 4-byte Spill
.LBB0_82:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_83 Depth 2
                                        @     Child Loop BB0_85 Depth 2
                                        @     Child Loop BB0_87 Depth 2
                                        @     Child Loop BB0_89 Depth 2
                                        @     Child Loop BB0_91 Depth 2
                                        @     Child Loop BB0_93 Depth 2
	movw	r2, #34464
	mov.w	r0, #-1
	movs	r1, #33
	movt	r2, #1
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	movs	r4, #0
	bl	sys6
	movs	r3, #0
.LBB0_83:                               @   Parent Loop BB0_82 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r1, [r0, r4]
	rsb	r2, r3, r3, lsl #5
	adds	r4, #1
	cmp	r4, #100
	add.w	r3, r2, r1
	bne	.LBB0_83
@ %bb.84:                               @   in Loop: Header=BB0_82 Depth=1
	movw	r1, #33464
	movs	r2, #0
	movt	r1, #1
	movs	r5, #0
	add	r1, r0
.LBB0_85:                               @   Parent Loop BB0_82 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r7, [r1, r2]
	rsb	r5, r5, r5, lsl #5
	adds	r2, #1
	cmp.w	r2, #1000
	add	r5, r7
	bne	.LBB0_85
@ %bb.86:                               @   in Loop: Header=BB0_82 Depth=1
	movs	r2, #0
	mov	r7, r0
.LBB0_87:                               @   Parent Loop BB0_82 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	add.w	r4, r8, r2
	adds	r2, #7
	strb	r4, [r7], #1
	cmp.w	r2, #700
	bne	.LBB0_87
@ %bb.88:                               @   in Loop: Header=BB0_82 Depth=1
	movs	r2, #0
	mov	r7, r8
.LBB0_89:                               @   Parent Loop BB0_82 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strb	r7, [r1, r2]
	adds	r2, #1
	adds	r7, #7
	cmp.w	r2, #1000
	bne	.LBB0_89
@ %bb.90:                               @   in Loop: Header=BB0_82 Depth=1
	movw	r2, #34464
	mov.w	r11, #0
	mov	r1, r0
	movt	r2, #1
.LBB0_91:                               @   Parent Loop BB0_82 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r7, [r1], #1
	rsb	r4, r11, r11, lsl #5
	subs	r2, #1
	add.w	r11, r4, r7
	bne	.LBB0_91
@ %bb.92:                               @   in Loop: Header=BB0_82 Depth=1
	movw	r1, #34464
	movs	r7, #91
	movt	r1, #1
	movs	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r7, r0
	movs	r0, #10
	strb.w	r0, [sp, #39]
	adds	r0, r3, r6
	mov.w	r9, #0
	asr.w	r4, r7, #31
	add	r5, r0
	add	r6, sp, #16
.LBB0_93:                               @   Parent Loop BB0_82 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r7
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r6, r9
	sub.w	r9, r9, #1
	sub.w	r2, r7, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r7, #9
	sbcs.w	r2, r10, r4
	mov	r7, r0
	mov	r4, r1
	blo	.LBB0_93
@ %bb.94:                               @   in Loop: Header=BB0_82 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	add.w	r8, r8, #1
	add.w	r6, r5, r11
	cmp.w	r8, #40
	add.w	r1, r0, r9
	rsb.w	r2, r9, #1
	mov.w	r7, #4
	mov.w	r0, #1
	@APP
	svc	#0
	@NO_APP
	bne.w	.LBB0_82
@ %bb.95:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	movs	r4, #0
	add	r7, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_96:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r7, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_96
@ %bb.97:
	adds	r0, r7, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #34
	mov.w	r2, #8192
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	movs	r4, #0
	bl	sys6
	mov	r1, r0
	adr	r0, .LCPI0_0
	vld1.64	{d16, d17}, [r0]
	vmov.i8	q9, #0x7
	vmov.i8	q10, #0x10
.LBB0_98:                               @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x9
	adds	r0, r1, r4
	vmla.i8	q11, q8, q9
	adds	r4, #16
	cmp.w	r4, #8192
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r0]
	bne	.LBB0_98
@ %bb.99:
	movs	r0, #0
	movs	r4, #0
.LBB0_100:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r1, r0]
	rsb	r3, r4, r4, lsl #5
	adds	r0, #1
	cmp.w	r0, #8192
	add.w	r4, r3, r2
	bne	.LBB0_100
@ %bb.101:
	movs	r6, #0
	movs	r0, #1
	strd	r0, r6, [sp]
	movs	r0, #163
	mov.w	r2, #8192
	mov.w	r3, #81920
	bl	sys6
	mov	r5, r0
	movs	r0, #0
.LBB0_102:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r5, r6]
	rsb	r0, r0, r0, lsl #5
	adds	r6, #1
	cmp.w	r6, #8192
	add	r0, r1
	bne	.LBB0_102
@ %bb.103:
	subs	r0, r0, r4
	movs	r1, #10
	clz	r0, r0
	strb.w	r1, [sp, #39]
	lsr.w	r0, r0, #5
	movs	r7, #4
	adds	r0, #48
	movs	r2, #2
	strb.w	r0, [sp, #38]
	add	r0, sp, #16
	add.w	r1, r0, #22
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r6, #0
	mov.w	r0, #8192
.LBB0_104:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r5, r0]
	rsb	r2, r6, r6, lsl #5
	adds	r0, #1
	cmp.w	r0, #81920
	add.w	r6, r2, r1
	bne	.LBB0_104
@ %bb.105:
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	movs	r4, #0
	add.w	r9, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_106:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_106
@ %bb.107:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r8, #0
	movs	r0, #163
	mov	r1, r5
	mov.w	r2, #81920
	mov.w	r3, #4096
	strd	r8, r8, [sp]
	bl	sys6
	subs	r4, r0, r5
	movs	r1, #10
	asr.w	r6, r4, #31
	movs	r7, #0
	strb.w	r1, [sp, #39]
.LBB0_108:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r6
	mov	r4, r0
	mov	r6, r1
	blo	.LBB0_108
@ %bb.109:
	add.w	r0, r9, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	movs	r6, #0
.LBB0_110:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r5, r0]
	rsb	r2, r6, r6, lsl #5
	adds	r0, #1
	cmp.w	r0, #4096
	add.w	r6, r2, r1
	bne	.LBB0_110
@ %bb.111:
	ldr.w	r9, [sp, #8]                    @ 4-byte Reload
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	movs	r4, #0
	add	r7, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_112:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r7, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB0_112
@ %bb.113:
	adds	r0, r7, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	movs	r5, #0
.LBB0_114:                              @ =>This Inner Loop Header: Depth=1
	ldrb.w	r1, [r9, r0]
	rsb	r2, r5, r5, lsl #5
	adds	r0, #1
	cmp.w	r0, #12288
	add.w	r5, r2, r1
	bne	.LBB0_114
@ %bb.115:
	movs	r0, #10
	mov.w	r8, #0
	movs	r6, #0
	movs	r4, #0
	add	r7, sp, #16
	strb.w	r0, [sp, #39]
.LBB0_116:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r7, r6
	subs	r6, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r8, r4
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_116
@ %bb.117:
	adds	r0, r7, r6
	rsb.w	r2, r6, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	add	sp, #76
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	3
@ %bb.118:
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
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sys6
	.type	sys6,%function
	.code	16                              @ @sys6
	.thumb_func
sys6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	mov	lr, r3
	mov	r12, r1
	mov	r7, r0
	mov	r1, r2
	ldrd	r3, r4, [sp, #16]
	mov	r2, lr
	movs	r5, #0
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
