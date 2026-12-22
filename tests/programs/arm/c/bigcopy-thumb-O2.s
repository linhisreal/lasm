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
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#328
	sub	sp, #328
	ldr	r1, .LCPI0_0
	add	r5, sp, #144
	mov	r0, r5
	movs	r2, #156
.LPC0_0:
	add	r1, pc
	mov	r10, r1
	bl	memcpy
	movs	r0, #7
	add	r3, sp, #144
	str	r0, [sp, #300]
	add.w	r6, r5, #16
	ldm	r3, {r0, r1, r2, r3}
	movs	r5, #144
	mov	r4, sp
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r7, [r6], #4
	subs	r5, #4
	str	r7, [r4], #4
	bne	.LBB0_1
@ %bb.2:
	bl	ends
	movw	r9, #52429
	movs	r1, #10
	asr.w	r2, r0, #31
	mov.w	r12, #0
	movt	r9, #52428
	mov.w	lr, #-858993460
	add.w	r8, sp, #304
	movs	r3, #0
	strb.w	r1, [sp, #327]
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r5, r8, r3
	orr.w	r7, r7, r2, lsl #31
	subs	r3, #1
	adds.w	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r1, r4, r6, r9
	bic	r1, r4, #3
	add.w	r1, r1, r4, lsr #2
	subs	r1, r6, r1
	subs	r1, r7, r1
	lsr.w	r7, r2, #1
	umull	r4, r6, r1, r9
	sbc	r7, r7, #0
	mla	r1, r1, lr, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r2
	mla	r1, r7, r9, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r2, r1
	blo	.LBB0_3
@ %bb.4:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add.w	r12, r10, #16
	ldm.w	r10, {r0, r1, r2, r3}
	movs	r6, #144
	mov	r4, sp
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r5, [r12], #4
	subs	r6, #4
	str	r5, [r4], #4
	bne	.LBB0_5
@ %bb.6:
	bl	ends
	movs	r1, #10
	asr.w	r3, r0, #31
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	strb.w	r1, [sp, #327]
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r4, r8, r2
	orr.w	r7, r7, r3, lsl #31
	subs	r2, #1
	adds.w	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r1, r6, r9
	bic	r5, r1, #3
	add.w	r1, r5, r1, lsr #2
	lsr.w	r5, r3, #1
	subs	r1, r6, r1
	subs	r1, r7, r1
	umull	r7, r6, r1, r9
	sbc	r5, r5, #0
	mla	r1, r1, lr, r6
	add.w	r6, r7, r7, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r3
	mla	r1, r5, r9, r1
	orr	r6, r6, #48
	mov	r0, r7
	strb	r6, [r4, #22]
	mov	r3, r1
	blo	.LBB0_7
@ %bb.8:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	add	sp, #328
	pop.w	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.9:
.LCPI0_0:
	.long	g-(.LPC0_0+4)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function ends
	.type	ends,%function
	.code	16                              @ @ends
	.thumb_func
ends:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, #16
	.save	{r4, lr}
	push	{r4, lr}
	movs	r4, #100
	ldr.w	r12, [sp, #84]
	muls	r4, r0, r4
	str	r0, [sp, #8]
	ldr.w	lr, [sp, #164]
	add.w	r0, r12, r12, lsl #2
	str	r1, [sp, #12]
	str	r2, [sp, #16]
	add.w	r0, r4, r0, lsl #1
	str	r3, [sp, #20]
	add	r0, lr
	pop.w	{r4, lr}
	add	sp, #16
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
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
