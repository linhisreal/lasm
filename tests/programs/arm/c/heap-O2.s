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
	.p2align	4
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	.vsave	{d8, d9, d10, d11, d12, d13}
	vpush	{d8, d9, d10, d11, d12, d13}
	.pad	#88
	sub	sp, sp, #88
	mvn	r1, #0
	mov	r0, #34
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, #0
	mov	r2, #12288
	mov	r3, #3
	mov	r4, #0
	bl	sys6
	mov	r10, r0
	mov	r0, #10
	strb	r0, [sp, #55]
	mov	r0, r10
	movw	r11, #52429
	movw	lr, #52428
	bfc	r0, #12, #20
	movt	r11, #52428
	movt	lr, #52428
	add	r12, sp, #32
	mov	r2, #0
	mov	r1, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r1, lsl #31
	adds	r7, r3, r1, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r11
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r11
	rsc	r5, r4, r1, lsr #1
	mla	r3, r3, lr, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r0, r6, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r5, r11, r3
	rscs	r0, r1, #0
	sub	r5, r12, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r7
	mov	r1, r3
	strb	r6, [r5, #22]
	blo	.LBB0_1
@ %bb.2:
	sub	r0, r12, r2
	movw	r3, #53248
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	movt	r3, #65535
	mov	r0, #0
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r10, -r1]
	rsb	r0, r0, r0, lsl #5
	sub	r1, r1, #1
	cmp	r1, r3
	add	r0, r0, r2
	bne	.LBB0_3
@ %bb.4:
	mov	r1, #10
	mov	r2, #0
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r3, #0
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, lr, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r7, r4, r11, r7
	rscs	r0, r3, #0
	sub	r4, r12, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_5
@ %bb.6:
	adr	r0, .LCPI0_18
	vmov.i8	q9, #0x7
	vld1.64	{d16, d17}, [r0:128]
	sub	r0, r12, r2
	vmov.i8	q10, #0x20
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	b	.LBB0_8
	.p2align	4
@ %bb.7:
.LCPI0_18:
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
	vmov.i8	q12, #0x71
	add	r0, r0, #32
	vmla.i8	q11, q8, q9
	cmp	r0, #12288
	vmla.i8	q12, q8, q9
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r1]!
	vst1.8	{d24, d25}, [r1]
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
	mov	r1, #10
	movw	r9, #52428
	strb	r1, [sp, #55]
	asr	r1, r0, #31
	mov	r3, #0
	movt	r9, #52428
.LBB0_10:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r4, r5, r6, r11
	bic	r4, r5, #3
	add	r5, r4, r5, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r3, r1, lsr #1
	mla	r7, r7, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r7, r4, r11, r7
	rscs	r0, r1, #0
	sub	r4, r12, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r7
	strb	r5, [r4, #22]
	blo	.LBB0_10
@ %bb.11:
	sub	r0, r12, r2
	add	r2, r2, #1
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
	sub	r2, r0, r10
	mov	r1, #10
	asr	r3, r2, #31
	strb	r1, [sp, #55]
	add	r12, sp, #32
	mov	r1, #0
	mov	r0, #0
.LBB0_12:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r7, r4, r11, r7
	rscs	r2, r3, #0
	sub	r4, r12, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_12
@ %bb.13:
	sub	r1, r12, r0
	movw	r3, #53248
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	mov	r0, #0
	movt	r3, #65535
.LBB0_14:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r10, -r1]
	rsb	r0, r0, r0, lsl #5
	sub	r1, r1, #1
	cmp	r1, r3
	add	r0, r0, r2
	bne	.LBB0_14
@ %bb.15:
	movw	r9, #52428
	mov	r1, #10
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	movt	r9, #52428
.LBB0_16:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r7, r4, r11, r7
	rscs	r0, r3, #0
	sub	r4, r12, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_16
@ %bb.17:
	sub	r0, r12, r2
	str	r10, [sp, #8]                   @ 4-byte Spill
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #34
	mvn	r1, #0
	movt	r0, #16
	mov	r2, #4096
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, r8
	mov	r3, #3
	bl	sys6
	rsb	r2, r0, #0
	mov	r1, #10
	asr	r3, r2, #31
	strb	r1, [sp, #55]
	add	r12, sp, #32
	mov	r1, #0
	mov	r0, #0
.LBB0_18:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r7, r4, r11, r7
	rscs	r2, r3, #0
	sub	r4, r12, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_18
@ %bb.19:
	sub	r1, r12, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #50
	mov	r2, #4096
	strd	r0, r1, [sp]
	mov	r3, #3
	mov	r10, r9
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add	r8, r0, #1
	mov	r0, #192
	mov	r1, r8
	bl	sys6
	rsb	r2, r0, #0
	mov	r1, #10
	asr	r3, r2, #31
	strb	r1, [sp, #55]
	add	r12, sp, #32
	mov	r1, #0
	mov	r0, #0
.LBB0_20:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r4, r5, r6, r11
	bic	r4, r5, #3
	add	r5, r4, r5, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r7, r4, r11, r7
	rscs	r2, r3, #0
	sub	r4, r12, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_20
@ %bb.21:
	sub	r1, r12, r0
	add	r2, r0, #1
	add	r1, r1, #23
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
	mov	r9, #0
	bl	sys6
	mov	r1, #10
	add	r4, sp, #32
	strb	r1, [sp, #55]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_22:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r11
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r11
	rsc	r5, r9, r2, lsr #1
	mla	r3, r3, r10, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r1, r6, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r5, r11, r3
	rscs	r1, r2, #0
	sub	r5, r4, r0
	orr	r6, r6, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r6, [r5, #22]
	blo	.LBB0_22
@ %bb.23:
	sub	r1, r4, r0
	add	r2, r0, #1
	add	r1, r1, #23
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
	mov	r9, #0
	bl	sys6
	mov	r1, #10
	add	r4, sp, #32
	strb	r1, [sp, #55]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_24:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r11
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r11
	rsc	r5, r9, r2, lsr #1
	mla	r3, r3, r10, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r1, r6, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r5, r11, r3
	rscs	r1, r2, #0
	sub	r5, r4, r0
	orr	r6, r6, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r6, [r5, #22]
	blo	.LBB0_24
@ %bb.25:
	sub	r1, r4, r0
	add	r2, r0, #1
	add	r1, r1, #23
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
	mov	r4, #0
	bl	sys6
	mov	r1, #10
	add	lr, sp, #32
	strb	r1, [sp, #55]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_26:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r11
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r11
	rsc	r5, r4, r2, lsr #1
	mla	r3, r3, r10, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r1, r6, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r5, r11, r3
	rscs	r1, r2, #0
	sub	r5, lr, r0
	orr	r6, r6, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r6, [r5, #22]
	blo	.LBB0_26
@ %bb.27:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r8
	mov	r7, #91
	mov	r1, #4096
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #55]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r3, #0
	mov	r0, #0
	mov	r8, r10
.LBB0_28:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r1, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r3, r2, lsr #1
	mla	r7, r7, r8, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r7, r4, r11, r7
	rscs	r1, r2, #0
	sub	r4, lr, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r6
	mov	r2, r7
	strb	r5, [r4, #22]
	blo	.LBB0_28
@ %bb.29:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #91
	ldr	r12, [sp, #8]                   @ 4-byte Reload
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #55]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_30:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r1, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r3, r2, lsr #1
	mla	r7, r7, r8, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r7, r4, r11, r7
	rscs	r1, r2, #0
	sub	r4, lr, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r6
	mov	r2, r7
	strb	r5, [r4, #22]
	blo	.LBB0_30
@ %bb.31:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #125
	mov	r1, #4096
	mov	r2, #1
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	asr	r3, r0, #31
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r2, #0
.LBB0_32:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r8, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r7, r4, r11, r7
	rscs	r0, r3, #0
	sub	r4, lr, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_32
@ %bb.33:
	sub	r0, lr, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #125
	mov	r1, #4096
	mov	r2, #3
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	asr	r3, r0, #31
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r2, #0
.LBB0_34:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r8, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r7, r4, r11, r7
	rscs	r0, r3, #0
	sub	r4, lr, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_34
@ %bb.35:
	sub	r0, lr, r2
	add	r2, r2, #1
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
	mov	r12, r0
	mov	r1, r12
	mov	r0, #10
	bfc	r1, #12, #20
	strb	r0, [sp, #55]
	mov	r6, #0
	mov	r0, #0
.LBB0_36:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r1, #1
	orr	r7, r7, r2, lsl #31
	adds	r5, r7, r2, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r11
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r7, r3
	umull	r7, r5, r3, r11
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r11, r3
	rscs	r1, r2, #0
	sub	r4, lr, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r5, [r4, #22]
	blo	.LBB0_36
@ %bb.37:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #10000
	add	r0, r12, r0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	mov	r6, #0
	strb	r1, [sp, #55]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_38:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r11, r3
	rscs	r1, r2, #0
	sub	r4, lr, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r5, [r4, #22]
	blo	.LBB0_38
@ %bb.39:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	movw	r1, #10000
	mov	r2, r12
.LBB0_40:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r3, [r2], #1
	subs	r1, r1, #1
	add	r0, r0, r3
	bne	.LBB0_40
@ %bb.41:
	mov	r1, #10
	mov	r2, #0
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r6, #0
.LBB0_42:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r6, lsl #31
	adds	r7, r3, r6, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r1, r6, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r11, r3
	rscs	r0, r6, #0
	sub	r4, lr, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r7
	mov	r6, r3
	strb	r5, [r4, #22]
	blo	.LBB0_42
@ %bb.43:
	adr	r0, .LCPI0_19
	vmov.i8	q9, #0x7
	vld1.64	{d16, d17}, [r0:128]
	sub	r0, lr, r2
	vmov.i8	q10, #0x20
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	b	.LBB0_47
	.p2align	4
@ %bb.44:
.LCPI0_19:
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
	.p2align	3
@ %bb.45:
.LCPI0_20:
	.byte	3                               @ 0x3
	.byte	10                              @ 0xa
	.byte	17                              @ 0x11
	.byte	24                              @ 0x18
	.byte	31                              @ 0x1f
	.byte	38                              @ 0x26
	.byte	45                              @ 0x2d
	.byte	52                              @ 0x34
	.p2align	3
@ %bb.46:
.LCPI0_21:
	.byte	59                              @ 0x3b
	.byte	66                              @ 0x42
	.byte	73                              @ 0x49
	.byte	80                              @ 0x50
	.byte	87                              @ 0x57
	.byte	94                              @ 0x5e
	.byte	101                             @ 0x65
	.byte	108                             @ 0x6c
	.p2align	2
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x3
	add	r1, r12, r0
	vmov.i8	q12, #0x73
	add	r0, r0, #32
	vmla.i8	q11, q8, q9
	cmp	r0, #9984
	vmla.i8	q12, q8, q9
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r1]!
	vst1.8	{d24, d25}, [r1]
	bne	.LBB0_47
@ %bb.48:
	vldr	d16, .LCPI0_20
	add	r0, r12, #9984
	vldr	d17, .LCPI0_21
	movw	r1, #10000
	mov	r2, r12
	vst1.8	{d16}, [r0]!
	vst1.8	{d17}, [r0]
	mov	r0, #0
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r3, [r2], #1
	subs	r1, r1, #1
	add	r0, r0, r3
	bne	.LBB0_49
@ %bb.50:
	mov	r1, #10
	mov	r2, #0
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r6, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r6, lsl #31
	adds	r7, r3, r6, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r1, r6, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r11, r3
	rscs	r0, r6, #0
	sub	r4, lr, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r7
	mov	r6, r3
	strb	r5, [r4, #22]
	blo	.LBB0_51
@ %bb.52:
	sub	r0, lr, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #5000
	add	r0, r12, r0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	mov	r6, #0
	strb	r1, [sp, #55]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r11, r3
	rscs	r1, r2, #0
	sub	r4, lr, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r5, [r4, #22]
	blo	.LBB0_53
@ %bb.54:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #20000
	add	r0, r12, r0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	mov	r6, #0
	strb	r1, [sp, #55]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r11, r3
	rscs	r1, r2, #0
	sub	r4, lr, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r5, [r4, #22]
	blo	.LBB0_55
@ %bb.56:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	movw	r1, #5000
	mov	r2, r12
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r3, [r2], #1
	subs	r1, r1, #1
	add	r0, r0, r3
	bne	.LBB0_57
@ %bb.58:
	mov	r1, #10
	mov	r2, #0
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r6, #0
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r6, lsl #31
	adds	r7, r3, r6, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r1, r6, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r11, r3
	rscs	r0, r6, #0
	sub	r4, lr, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r7
	mov	r6, r3
	strb	r5, [r4, #22]
	blo	.LBB0_59
@ %bb.60:
	sub	r0, lr, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r1, r12, #8192
	mov	r0, #0
	movw	r2, #11808
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r3, [r1], #1
	subs	r2, r2, #1
	add	r0, r0, r3
	bne	.LBB0_61
@ %bb.62:
	mov	r1, #10
	mov	r2, #0
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r6, #0
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r6, lsl #31
	adds	r7, r3, r6, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r1, r6, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r11, r3
	rscs	r0, r6, #0
	sub	r4, lr, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r7
	mov	r6, r3
	strb	r5, [r4, #22]
	blo	.LBB0_63
@ %bb.64:
	sub	r0, lr, r2
	add	r2, r2, #1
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
	mov	r1, #10
	strb	r1, [sp, #55]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r6, #0
	mov	r0, #0
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r11, r3
	rscs	r1, r2, #0
	sub	r4, lr, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r5, [r4, #22]
	blo	.LBB0_65
@ %bb.66:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #55]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r6, #0
	mov	r0, #0
.LBB0_67:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r8, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r11, r3
	rscs	r1, r2, #0
	sub	r4, lr, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r5, [r4, #22]
	blo	.LBB0_67
@ %bb.68:
	vmov.i32	q8, #0x0
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, lr
	vmov.i32	q9, #0x8
	vst1.64	{d16, d17}, [r0]!
	mov	r5, #0
	vst1.64	{d16, d17}, [r0]
	mov	r7, #40
	ldr	r9, .LCPI0_15
	mov	lr, #0
	vmov.i32	q8, #0x7
	mov	r10, #0
	vmov.i32	q10, #0x10
.LPC0_0:
	add	r9, pc, r9
.LBB0_69:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_70 Depth 2
                                        @     Child Loop BB0_93 Depth 2
                                        @     Child Loop BB0_78 Depth 2
                                        @     Child Loop BB0_97 Depth 2
                                        @     Child Loop BB0_99 Depth 2
	add	r0, r10, r10, lsl #2
	uxth	r2, r5
	movw	r3, #8389
	lsr	r2, r2, #2
	and	r1, r0, #7
	add	r0, sp, #32
	str	r1, [sp, #28]                   @ 4-byte Spill
	ldr	r0, [r0, r1, lsl #2]
	smulbb	r2, r2, r3
	cmp	r0, #0
	ldrne	r1, .LCPI0_16
.LPC0_1:
	ldrne	r1, [pc, r1]
	strne	r1, [r0, #-8]!
	strne	r0, [r9]
	mov	r0, #37
	mul	r0, r10, r0
	uxth	r1, r0
	lsr	r1, r1, #2
	smulbb	r1, r1, r3
	mov	r3, #500
	lsr	r1, r1, #20
	mls	r0, r1, r3, r0
	lsr	r1, r2, #20
	mls	r1, r1, r3, r7
	add	r0, r0, #40
	uxth	r3, r0
	movw	r0, #65520
	and	r12, r1, r0
	movw	r0, #65528
	and	r2, r1, r0
	add	r0, r3, #15
	uxth	r8, r1
	and	r6, r0, #2032
.LBB0_70:                               @   Parent Loop BB0_69 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r9
	ldr	r9, [r9]
	cmp	r9, #0
	beq	.LBB0_73
@ %bb.71:                               @   in Loop: Header=BB0_70 Depth=2
	ldr	r1, [r9, #4]
	cmp	r1, r6
	blt	.LBB0_70
@ %bb.72:                               @   in Loop: Header=BB0_69 Depth=1
	ldr	r1, [r9], #8
	str	r1, [r0]
	b	.LBB0_75
.LBB0_73:                               @   in Loop: Header=BB0_69 Depth=1
	str	r7, [sp, #20]                   @ 4-byte Spill
	mov	r7, #45
	str	r2, [sp, #16]                   @ 4-byte Spill
	mov	r1, #0
	mov	r2, #0
	mov	r0, #0
	@APP
	svc	#0
	@NO_APP
	add	r4, r0, #8
	str	r5, [sp, #24]                   @ 4-byte Spill
	str	r0, [sp, #12]                   @ 4-byte Spill
	add	r5, r4, r6
	mov	r0, r5
	@APP
	svc	#0
	@NO_APP
	cmp	r5, r0
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	mov	r9, #0
	ldr	r7, [sp, #20]                   @ 4-byte Reload
	ldr	r5, [sp, #24]                   @ 4-byte Reload
	bne	.LBB0_75
@ %bb.74:                               @   in Loop: Header=BB0_69 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	mov	r9, r4
	str	r6, [r0, #4]
.LBB0_75:                               @   in Loop: Header=BB0_69 Depth=1
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	add	r0, sp, #32
	cmp	r3, #8
	str	r9, [r0, r1, lsl #2]
	mov	r0, #0
	blo	.LBB0_96
@ %bb.76:                               @   in Loop: Header=BB0_69 Depth=1
	cmp	r3, #16
	bhs	.LBB0_92
.LBB0_77:                               @   in Loop: Header=BB0_69 Depth=1
	adr	r1, .LCPI0_22
	vdup.32	q12, r0
	vld1.64	{d22, d23}, [r1:128]
	adr	r1, .LCPI0_23
	vld1.64	{d26, d27}, [r1:128]
	sub	r1, r0, r2
	vorr	q11, q12, q11
	add	r2, r9, r0
	vorr	q12, q12, q13
	bic	r0, r3, #7
	vdup.32	q13, r10
.LBB0_78:                               @   Parent Loop BB0_69 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	vorr	q14, q13, q13
	adds	r1, r1, #8
	vmla.i32	q14, q11, q8
	vorr	q15, q13, q13
	vmla.i32	q15, q12, q8
	vmovn.i32	d29, q14
	vadd.i32	q11, q11, q9
	vadd.i32	q12, q12, q9
	vmovn.i32	d28, q15
	vmovn.i16	d28, q14
	vst1.8	{d28}, [r2]!
	bne	.LBB0_78
@ %bb.79:                               @   in Loop: Header=BB0_69 Depth=1
	cmp	r0, r3
	bne	.LBB0_96
	b	.LBB0_98
	.p2align	4
@ %bb.80:
.LCPI0_22:
	.long	4                               @ 0x4
	.long	5                               @ 0x5
	.long	6                               @ 0x6
	.long	7                               @ 0x7
	.p2align	4
@ %bb.81:
.LCPI0_23:
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.p2align	4
@ %bb.82:
.LCPI0_24:
	.long	12                              @ 0xc
	.long	13                              @ 0xd
	.long	14                              @ 0xe
	.long	15                              @ 0xf
	.p2align	4
@ %bb.83:
.LCPI0_25:
	.long	8                               @ 0x8
	.long	9                               @ 0x9
	.long	10                              @ 0xa
	.long	11                              @ 0xb
	.p2align	3
@ %bb.84:
.LCPI0_26:
	.short	160                             @ 0xa0
	.short	167                             @ 0xa7
	.short	174                             @ 0xae
	.short	181                             @ 0xb5
	.p2align	3
@ %bb.85:
.LCPI0_27:
	.byte	32                              @ 0x20
	.byte	39                              @ 0x27
	.byte	46                              @ 0x2e
	.byte	53                              @ 0x35
	.byte	60                              @ 0x3c
	.byte	67                              @ 0x43
	.byte	74                              @ 0x4a
	.byte	81                              @ 0x51
	.p2align	4
@ %bb.86:
.LCPI0_28:
	.byte	224                             @ 0xe0
	.byte	231                             @ 0xe7
	.byte	238                             @ 0xee
	.byte	245                             @ 0xf5
	.byte	252                             @ 0xfc
	.byte	3                               @ 0x3
	.byte	10                              @ 0xa
	.byte	17                              @ 0x11
	.byte	24                              @ 0x18
	.byte	31                              @ 0x1f
	.byte	38                              @ 0x26
	.byte	45                              @ 0x2d
	.byte	52                              @ 0x34
	.byte	59                              @ 0x3b
	.byte	66                              @ 0x42
	.byte	73                              @ 0x49
	.p2align	4
@ %bb.87:
.LCPI0_29:
	.byte	80                              @ 0x50
	.byte	87                              @ 0x57
	.byte	94                              @ 0x5e
	.byte	101                             @ 0x65
	.byte	108                             @ 0x6c
	.byte	115                             @ 0x73
	.byte	122                             @ 0x7a
	.byte	129                             @ 0x81
	.byte	136                             @ 0x88
	.byte	143                             @ 0x8f
	.byte	150                             @ 0x96
	.byte	157                             @ 0x9d
	.byte	164                             @ 0xa4
	.byte	171                             @ 0xab
	.byte	178                             @ 0xb2
	.byte	185                             @ 0xb9
	.p2align	4
@ %bb.88:
.LCPI0_30:
	.byte	192                             @ 0xc0
	.byte	199                             @ 0xc7
	.byte	206                             @ 0xce
	.byte	213                             @ 0xd5
	.byte	220                             @ 0xdc
	.byte	227                             @ 0xe3
	.byte	234                             @ 0xea
	.byte	241                             @ 0xf1
	.byte	248                             @ 0xf8
	.byte	255                             @ 0xff
	.byte	6                               @ 0x6
	.byte	13                              @ 0xd
	.byte	20                              @ 0x14
	.byte	27                              @ 0x1b
	.byte	34                              @ 0x22
	.byte	41                              @ 0x29
	.p2align	4
@ %bb.89:
.LCPI0_31:
	.byte	48                              @ 0x30
	.byte	55                              @ 0x37
	.byte	62                              @ 0x3e
	.byte	69                              @ 0x45
	.byte	76                              @ 0x4c
	.byte	83                              @ 0x53
	.byte	90                              @ 0x5a
	.byte	97                              @ 0x61
	.byte	104                             @ 0x68
	.byte	111                             @ 0x6f
	.byte	118                             @ 0x76
	.byte	125                             @ 0x7d
	.byte	132                             @ 0x84
	.byte	139                             @ 0x8b
	.byte	146                             @ 0x92
	.byte	153                             @ 0x99
	.p2align	4
@ %bb.90:
.LCPI0_32:
	.byte	0                               @ 0x0
	.byte	7                               @ 0x7
	.byte	14                              @ 0xe
	.byte	21                              @ 0x15
	.byte	28                              @ 0x1c
	.byte	35                              @ 0x23
	.byte	42                              @ 0x2a
	.byte	49                              @ 0x31
	.byte	56                              @ 0x38
	.byte	63                              @ 0x3f
	.byte	70                              @ 0x46
	.byte	77                              @ 0x4d
	.byte	84                              @ 0x54
	.byte	91                              @ 0x5b
	.byte	98                              @ 0x62
	.byte	105                             @ 0x69
	.p2align	4
@ %bb.91:
.LCPI0_33:
	.byte	112                             @ 0x70
	.byte	119                             @ 0x77
	.byte	126                             @ 0x7e
	.byte	133                             @ 0x85
	.byte	140                             @ 0x8c
	.byte	147                             @ 0x93
	.byte	154                             @ 0x9a
	.byte	161                             @ 0xa1
	.byte	168                             @ 0xa8
	.byte	175                             @ 0xaf
	.byte	182                             @ 0xb6
	.byte	189                             @ 0xbd
	.byte	196                             @ 0xc4
	.byte	203                             @ 0xcb
	.byte	210                             @ 0xd2
	.byte	217                             @ 0xd9
	.p2align	2
.LBB0_92:                               @   in Loop: Header=BB0_69 Depth=1
	adr	r0, .LCPI0_22
	adr	r1, .LCPI0_24
	vld1.64	{d22, d23}, [r1:128]
	adr	r1, .LCPI0_25
	vld1.64	{d26, d27}, [r0:128]
	adr	r0, .LCPI0_23
	vld1.64	{d24, d25}, [r1:128]
	mov	r1, r9
	vld1.64	{d28, d29}, [r0:128]
	bic	r0, r3, #15
	vdup.32	q15, r10
.LBB0_93:                               @   Parent Loop BB0_69 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	vorr	q0, q15, q15
	subs	r12, r12, #16
	vmla.i32	q0, q13, q8
	vorr	q1, q15, q15
	vorr	q2, q15, q15
	vorr	q3, q15, q15
	vmla.i32	q1, q14, q8
	vmla.i32	q2, q12, q8
	vmla.i32	q3, q11, q8
	vmovn.i32	d1, q0
	vmovn.i32	d0, q1
	vmovn.i32	d2, q2
	vadd.i32	q13, q13, q10
	vmovn.i16	d0, q0
	vmovn.i32	d3, q3
	vadd.i32	q14, q14, q10
	vadd.i32	q12, q12, q10
	vmovn.i16	d1, q1
	vadd.i32	q11, q11, q10
	vst1.8	{d0, d1}, [r1]!
	bne	.LBB0_93
@ %bb.94:                               @   in Loop: Header=BB0_69 Depth=1
	cmp	r0, r3
	beq	.LBB0_98
@ %bb.95:                               @   in Loop: Header=BB0_69 Depth=1
	tst	r3, #8
	bne	.LBB0_77
.LBB0_96:                               @   in Loop: Header=BB0_69 Depth=1
	rsb	r2, r0, r0, lsl #3
	add	r1, r9, r0
	sub	r0, r0, r8
	add	r2, r10, r2
.LBB0_97:                               @   Parent Loop BB0_69 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strb	r2, [r1], #1
	add	r2, r2, #7
	adds	r0, r0, #1
	blo	.LBB0_97
.LBB0_98:                               @   in Loop: Header=BB0_69 Depth=1
	mov	r0, #0
.LBB0_99:                               @   Parent Loop BB0_69 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r0, r0, r0, lsl #5
	ldrb	r1, [r9], #1
	subs	r8, r8, #1
	add	r0, r0, r1
	bne	.LBB0_99
@ %bb.100:                              @   in Loop: Header=BB0_69 Depth=1
	ldr	r9, .LCPI0_17
	add	r10, r10, #1
	add	lr, r0, lr
	add	r5, r5, #37
	add	r7, r7, #37
	cmp	r10, #400
.LPC0_2:
	add	r9, pc, r9
	bne	.LBB0_69
@ %bb.101:
	movw	r1, #52428
	mov	r0, #10
	mov	r12, #0
	add	r8, sp, #64
	mov	r2, #0
	mov	r3, #0
	movt	r1, #52428
	strb	r0, [sp, #87]
.LBB0_102:                              @ =>This Inner Loop Header: Depth=1
	lsr	r7, lr, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r0, r6, r11
	bic	r5, r0, #3
	add	r0, r5, r0, lsr #2
	sub	r0, r6, r0
	subs	r0, r7, r0
	umull	r4, r5, r0, r11
	rsc	r6, r12, r3, lsr #1
	subs	r7, lr, #10
	sbcs	r3, r3, #0
	mla	r0, r0, r1, r5
	add	r5, r4, r4, lsl #2
	sub	r5, lr, r5, lsl #1
	mov	lr, r4
	mla	r0, r6, r11, r0
	sub	r6, r8, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	strb	r5, [r6, #22]
	mov	r3, r0
	bhs	.LBB0_102
@ %bb.103:
	sub	r0, r8, r2
	vmov.i32	q5, #0x7
	vmov.i32	q6, #0x10
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r0, sp, #32
	add	r0, r0, #23
	mov	r9, #0
	mov	r8, #0
	mov	r10, #0
	str	r0, [sp, #28]                   @ 4-byte Spill
	vldr	d8, .LCPI0_26
	vldr	d9, .LCPI0_27
.LBB0_104:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_105 Depth 2
                                        @     Child Loop BB0_107 Depth 2
                                        @     Child Loop BB0_109 Depth 2
                                        @     Child Loop BB0_111 Depth 2
                                        @     Child Loop BB0_113 Depth 2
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
.LBB0_105:                              @   Parent Loop BB0_104 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r2, r3, r3, lsl #5
	ldrb	r3, [r0, -r1]
	sub	r1, r1, #1
	cmn	r1, #100
	add	r3, r2, r3
	bne	.LBB0_105
@ %bb.106:                              @   in Loop: Header=BB0_104 Depth=1
	movw	r1, #33464
	mov	r2, #0
	movt	r1, #1
	mov	r5, #0
	add	r1, r0, r1
.LBB0_107:                              @   Parent Loop BB0_104 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r6, [r1, -r2]
	rsb	r7, r5, r5, lsl #5
	sub	r2, r2, #1
	cmn	r2, #1000
	add	r5, r7, r6
	bne	.LBB0_107
@ %bb.108:                              @   in Loop: Header=BB0_104 Depth=1
	vdup.16	d16, r10
	adr	r2, .LCPI0_28
	vadd.i16	d26, d16, d8
	add	lr, sp, #32
	vdup.32	q8, r10
	vmovn.i32	d18, q8
	vld1.64	{d22, d23}, [r2:128]
	adr	r2, .LCPI0_29
	vorr	d19, d18, d18
	vld1.64	{d20, d21}, [r2:128]
	adr	r2, .LCPI0_30
	vld1.64	{d24, d25}, [r2:128]
	adr	r2, .LCPI0_31
	vmovn.i16	d28, q9
	vld1.64	{d18, d19}, [r2:128]
	adr	r2, .LCPI0_32
	vorr	d29, d28, d28
	vld1.64	{d30, d31}, [r2:128]
	vuzp.8	d26, d27
	adr	r2, .LCPI0_24
	vadd.i8	q0, q14, q9
	vld1.64	{d18, d19}, [r2:128]
	adr	r2, .LCPI0_25
	vadd.i8	q1, q14, q12
	vadd.i8	q2, q14, q10
	vld1.64	{d20, d21}, [r2:128]
	adr	r2, .LCPI0_33
	vadd.i8	q12, q14, q15
	vadd.i8	q3, q14, q11
	vld1.64	{d22, d23}, [r2:128]
	adr	r2, .LCPI0_22
	vadd.i8	q14, q14, q11
	vld1.64	{d22, d23}, [r2:128]
	mov	r2, r0
	vst1.8	{d24, d25}, [r2]!
	adr	r7, .LCPI0_23
	vst1.8	{d28, d29}, [r2]!
	vld1.64	{d24, d25}, [r7:128]
	vst1.8	{d6, d7}, [r2]!
	vst1.8	{d4, d5}, [r2]!
	vst1.8	{d2, d3}, [r2]!
	vst1.8	{d0, d1}, [r2]!
	vst1.32	{d26[0]}, [r2]
	mov	r2, #0
.LBB0_109:                              @   Parent Loop BB0_104 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	vorr	q13, q8, q8
	add	r7, r1, r2
	vmla.i32	q13, q11, q5
	add	r2, r2, #16
	cmp	r2, #992
	vorr	q14, q8, q8
	vorr	q15, q8, q8
	vorr	q0, q8, q8
	vmla.i32	q14, q12, q5
	vmla.i32	q15, q10, q5
	vmla.i32	q0, q9, q5
	vmovn.i32	d27, q13
	vmovn.i32	d26, q14
	vmovn.i32	d28, q15
	vadd.i32	q11, q11, q6
	vmovn.i16	d26, q13
	vmovn.i32	d29, q0
	vadd.i32	q12, q12, q6
	vadd.i32	q10, q10, q6
	vmovn.i16	d27, q14
	vadd.i32	q9, q9, q6
	vst1.8	{d26, d27}, [r7]
	bne	.LBB0_109
@ %bb.110:                              @   in Loop: Header=BB0_104 Depth=1
	vdup.8	d16, r10
	movw	r1, #34456
	vadd.i8	d16, d16, d9
	movt	r1, #1
	movw	r2, #34464
	add	r1, r0, r1
	mov	r6, #0
	movt	r2, #1
	vst1.8	{d16}, [r1]
	mov	r1, r0
.LBB0_111:                              @   Parent Loop BB0_104 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r7, r6, r6, lsl #5
	ldrb	r6, [r1], #1
	subs	r2, r2, #1
	add	r6, r7, r6
	bne	.LBB0_111
@ %bb.112:                              @   in Loop: Header=BB0_104 Depth=1
	movw	r1, #34464
	mov	r7, #91
	movt	r1, #1
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	add	r2, r3, r8
	movw	r8, #52428
	strb	r1, [sp, #55]
	asr	r1, r0, #31
	mov	r4, #0
	add	r12, r2, r5
	movt	r8, #52428
.LBB0_113:                              @   Parent Loop BB0_104 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr	r2, r0, #1
	orr	r2, r2, r1, lsl #31
	adds	r7, r2, r1, lsr #1
	adc	r7, r7, #0
	umull	r5, r3, r7, r11
	bic	r5, r3, #3
	add	r3, r5, r3, lsr #2
	sub	r3, r7, r3
	subs	r2, r2, r3
	umull	r3, r7, r2, r11
	rsc	r5, r9, r1, lsr #1
	mla	r2, r2, r8, r7
	add	r7, r3, r3, lsl #2
	sub	r7, r0, r7, lsl #1
	rsbs	r0, r0, #9
	mla	r2, r5, r11, r2
	rscs	r0, r1, #0
	sub	r5, lr, r4
	orr	r7, r7, #48
	add	r4, r4, #1
	mov	r0, r3
	mov	r1, r2
	strb	r7, [r5, #22]
	blo	.LBB0_113
@ %bb.114:                              @   in Loop: Header=BB0_104 Depth=1
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	add	r10, r10, #1
	add	r8, r12, r6
	cmp	r10, #40
	sub	r1, r0, r4
	add	r2, r4, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	bne	.LBB0_104
@ %bb.115:
	movw	r4, #52428
	mov	r0, #10
	strb	r0, [sp, #55]
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
	movt	r4, #52428
.LBB0_116:                              @ =>This Inner Loop Header: Depth=1
	lsr	r3, r8, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r11
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r11
	rsc	r5, r1, r2, lsr #1
	mla	r3, r3, r4, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r8, r6, lsl #1
	mla	r3, r5, r11, r3
	sub	r5, lr, r0
	orr	r6, r6, #48
	strb	r6, [r5, #22]
	rsbs	r6, r8, #9
	rscs	r2, r2, #0
	add	r0, r0, #1
	mov	r8, r7
	mov	r2, r3
	blo	.LBB0_116
@ %bb.117:
	sub	r1, lr, r0
	add	r2, r0, #1
	add	r1, r1, #23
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
	vld1.64	{d16, d17}, [r0:128]
	vmov.i8	q9, #0x7
	vmov.i8	q10, #0x20
	ldr	r10, [sp, #8]                   @ 4-byte Reload
.LBB0_118:                              @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x9
	add	r0, r1, r4
	vmov.i8	q12, #0x79
	add	r4, r4, #32
	vmla.i8	q11, q8, q9
	cmp	r4, #8192
	vmla.i8	q12, q8, q9
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r0]!
	vst1.8	{d24, d25}, [r0]
	bne	.LBB0_118
@ %bb.119:
	movw	r8, #52428
	mov	r0, #0
	mov	r4, #0
	movt	r8, #52428
.LBB0_120:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r1, r0]
	rsb	r2, r4, r4, lsl #5
	add	r0, r0, #1
	cmp	r0, #8192
	add	r4, r2, r3
	bne	.LBB0_120
@ %bb.121:
	mov	r7, #0
	mov	r6, #1
	mov	r0, #163
	mov	r2, #8192
	mov	r3, #81920
	strd	r6, r7, [sp]
	bl	sys6
	mov	r5, r0
	mov	r0, #0
.LBB0_122:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r5, r7]
	rsb	r0, r0, r0, lsl #5
	add	r7, r7, #1
	cmp	r7, #8192
	add	r0, r0, r1
	bne	.LBB0_122
@ %bb.123:
	sub	r0, r0, r4
	movw	r3, #53248
	clz	r0, r0
	mov	r1, #10
	lsr	r0, r0, #5
	strb	r1, [sp, #55]
	add	lr, sp, #32
	orr	r0, r0, #48
	movt	r3, #65535
	strb	r0, [sp, #54]
	add	r1, lr, #22
	mov	r7, #4
	mov	r2, #2
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r1, r3, #4096
	mov	r0, #0
.LBB0_124:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r5, -r1]
	rsb	r0, r0, r0, lsl #5
	sub	r1, r1, #1
	add	r0, r0, r2
	sub	r2, r3, #69632
	cmp	r1, r2
	bne	.LBB0_124
@ %bb.125:
	mov	r1, #10
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
	strb	r1, [sp, #55]
.LBB0_126:                              @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r4, r1, r6, r11
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r6, r1
	subs	r1, r7, r1
	umull	r7, r6, r1, r11
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r8, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r0, r6, lsl #1
	rsbs	r0, r0, #9
	mla	r1, r4, r11, r1
	rscs	r0, r3, #0
	sub	r4, lr, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r7
	mov	r3, r1
	strb	r6, [r4, #22]
	blo	.LBB0_126
@ %bb.127:
	sub	r0, lr, r2
	mov	r9, r8
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r8, #0
	mov	r0, #163
	mov	r1, r5
	mov	r2, #81920
	mov	r3, #4096
	str	r8, [sp]
	str	r8, [sp, #4]
	bl	sys6
	mov	r1, #10
	add	r12, sp, #32
	strb	r1, [sp, #55]
	sub	r1, r0, r5
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_128:                              @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r4, r7, r11
	bic	r6, r4, #3
	add	r6, r6, r4, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r11
	rsc	r4, r8, r2, lsr #1
	mla	r3, r3, r9, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r1, r6, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r11, r3
	rscs	r1, r2, #0
	sub	r4, r12, r0
	orr	r6, r6, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r6, [r4, #22]
	blo	.LBB0_128
@ %bb.129:
	sub	r1, r12, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	mov	r0, #0
.LBB0_130:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r5, r1]
	rsb	r0, r0, r0, lsl #5
	add	r1, r1, #1
	cmp	r1, #4096
	add	r0, r0, r2
	bne	.LBB0_130
@ %bb.131:
	movw	lr, #52428
	mov	r1, #10
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	movt	lr, #52428
.LBB0_132:                              @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, lr, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r7, r4, r11, r7
	rscs	r0, r3, #0
	sub	r4, r12, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_132
@ %bb.133:
	sub	r0, r12, r2
	movw	r3, #53248
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	mov	r0, #0
	movt	r3, #65535
.LBB0_134:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r10, -r1]
	rsb	r0, r0, r0, lsl #5
	sub	r1, r1, #1
	cmp	r1, r3
	add	r0, r0, r2
	bne	.LBB0_134
@ %bb.135:
	mov	r1, #10
	mov	r2, #0
	strb	r1, [sp, #55]
	mov	r1, #0
	mov	r3, #0
.LBB0_136:                              @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, lr, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r7, r4, r11, r7
	rscs	r0, r3, #0
	sub	r4, r12, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r7
	strb	r5, [r4, #22]
	blo	.LBB0_136
@ %bb.137:
	sub	r0, r12, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #88
	vpop	{d8, d9, d10, d11, d12, d13}
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	4
@ %bb.138:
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
.LCPI0_15:
	.long	unused-(.LPC0_0+8)
.LCPI0_16:
	.long	unused-(.LPC0_1+8)
.LCPI0_17:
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
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
