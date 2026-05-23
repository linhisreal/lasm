# exit: 0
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
	.file	"bigcopy.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#340
	sub	sp, sp, #340
	ldr	r8, .LCPI0_0
	add	r5, sp, #152
	mov	r0, r5
	mov	r2, #156
.LPC0_0:
	add	r8, pc, r8
	mov	r1, r8
	bl	memcpy
	mov	r0, #7
	add	r3, sp, #152
	str	r0, [sp, #308]
	add	r12, r5, #16
	ldm	r3, {r0, r1, r2, r3}
	movw	r5, #144
	mov	r4, sp
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r12], #4
	subs	r5, r5, #4
	str	r6, [r4], #4
	bne	.LBB0_1
@ %bb.2:
	bl	ends
	movw	r11, #52429
	movw	r9, #52428
	asr	r3, r0, #31
	mov	r1, #10
	mov	r12, #0
	strb	r1, [sp, #339]
	movt	r11, #52428
	movt	r9, #52428
	add	r10, sp, #316
	mov	r2, #0
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r3, lsl #31
	adds	r4, r6, r3, lsr #1
	adc	r4, r4, #0
	umull	r1, r5, r4, r11
	bic	r1, r5, #3
	add	r1, r1, r5, lsr #2
	sub	r1, r4, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r11
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r1, r4, r11, r1
	rscs	r0, r3, #0
	sub	r4, r10, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_3
@ %bb.4:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r0, r8, #16
	ldmib	r8, {r1, r2, r3}
	movw	r4, #144
	mov	r6, sp
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r5, [r0], #4
	subs	r4, r4, #4
	str	r5, [r6], #4
	bne	.LBB0_5
@ %bb.6:
	ldr	r0, .LCPI0_1
.LPC0_1:
	ldr	r0, [pc, r0]
	bl	ends
	asr	r3, r0, #31
	mov	r1, #10
	mov	r12, #0
	strb	r1, [sp, #339]
	mov	r2, #0
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r11
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r11
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r1, r4, r11, r1
	rscs	r0, r3, #0
	sub	r4, r10, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_7
@ %bb.8:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #340
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.9:
.LCPI0_0:
	.long	g-(.LPC0_0+8)
.LCPI0_1:
	.long	g-(.LPC0_1+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function ends
	.type	ends,%function
	.code	32                              @ @ends
ends:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, sp, #16
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r12, [sp, #92]
	mov	r4, #100
	mul	r5, r0, r4
	str	r0, [sp, #16]
	ldr	lr, [sp, #172]
	add	r4, r12, r12, lsl #2
	add	r12, sp, #20
	stm	r12, {r1, r2, r3}
	add	r0, r5, r4, lsl #1
	add	r0, r0, lr
	pop	{r4, r5, r11, lr}
	add	sp, sp, #16
	bx	lr
.Lfunc_end1:
	.size	ends, .Lfunc_end1-ends
	.cantunwind
	.fnend
                                        @ -- End function
	.type	g,%object                       @ @g
	.data
	.p2align	3, 0x0
g:
	.long	3                               @ 0x3
	.long	1                               @ 0x1
	.long	4                               @ 0x4
	.long	1                               @ 0x1
	.long	5                               @ 0x5
	.long	9                               @ 0x9
	.long	2                               @ 0x2
	.long	6                               @ 0x6
	.long	5                               @ 0x5
	.long	3                               @ 0x3
	.long	5                               @ 0x5
	.long	8                               @ 0x8
	.long	9                               @ 0x9
	.long	7                               @ 0x7
	.long	9                               @ 0x9
	.long	3                               @ 0x3
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.long	8                               @ 0x8
	.long	4                               @ 0x4
	.zero	80
	.size	g, 160

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym g
	.eabi_attribute	30, 2	@ Tag_ABI_optimization_goals
