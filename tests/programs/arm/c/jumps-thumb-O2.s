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
	.file	"jumps.c"
	.globl	main                            @ -- Begin function main
	.p2align	1
	.type	main,%function
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#36
	sub	sp, #36
	movs	r0, #80
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	cmp	r0, #1
	blt	.LBB0_7
@ %bb.1:
	movw	r4, #61681
	movw	r11, #52429
	add	r7, sp, #12
	mov.w	r12, #1
	add.w	r0, r7, #23
	mov.w	r8, #0
	movt	r4, #61680
	movt	r11, #52428
	mov.w	r10, #-858993460
	mov.w	r9, #0
	str	r0, [sp, #4]                    @ 4-byte Spill
	b	.LBB0_3
.LBB0_2:                                @   in Loop: Header=BB0_3 Depth=1
	ldr	r0, [sp, #8]
	add.w	r9, r9, #1
	cmp	r9, r0
	bge	.LBB0_7
.LBB0_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_5 Depth 2
	umull	r0, r1, r9, r4
	lsrs	r0, r1, #4
	mov	r1, r12
	add.w	r0, r0, r0, lsl #4
	sub.w	r0, r9, r0
	bl	step
	mov	r12, r0
	and	r0, r9, #7
	cmp	r0, #7
	bne	.LBB0_2
@ %bb.4:                                @   in Loop: Header=BB0_3 Depth=1
	movs	r0, #10
	mov	r1, r12
	strb.w	r0, [sp, #35]
	movs	r0, #0
	movs	r2, #0
.LBB0_5:                                @   Parent Loop BB0_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr.w	r3, r1, #1
	orr.w	r3, r3, r2, lsl #31
	adds.w	r6, r3, r2, lsr #1
	adc	r6, r6, #0
	umull	r4, r5, r6, r11
	bic	r4, r5, #3
	add.w	r5, r4, r5, lsr #2
	lsr.w	r4, r2, #1
	subs	r6, r6, r5
	subs	r3, r3, r6
	umull	r6, r5, r3, r11
	sbc	r4, r4, #0
	mla	lr, r3, r10, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	add.w	r3, r7, r0
	mla	r4, r4, r11, lr
	sbcs.w	r1, r8, r2
	orr	r5, r5, #48
	sub.w	r0, r0, #1
	mov	r1, r6
	strb	r5, [r3, #22]
	mov	r2, r4
	blo	.LBB0_5
@ %bb.6:                                @   in Loop: Header=BB0_3 Depth=1
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	movw	r4, #61681
	mov	r3, r7
	rsb.w	r2, r0, #1
	add	r1, r0
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, r3
	movt	r4, #61680
	b	.LBB0_2
.LBB0_7:
	movs	r0, #0
	add	sp, #36
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function step
	.type	step,%function
	.code	16                              @ @step
	.thumb_func
step:
	.fnstart
@ %bb.0:
	cmp	r0, #15
	bhi	.LBB1_11
@ %bb.1:
.LCPI1_0:
	tbb	[pc, r0]
@ %bb.2:
.LJTI1_0:
	.byte	(.LBB1_3-(.LCPI1_0+4))/2
	.byte	(.LBB1_14-(.LCPI1_0+4))/2
	.byte	(.LBB1_9-(.LCPI1_0+4))/2
	.byte	(.LBB1_12-(.LCPI1_0+4))/2
	.byte	(.LBB1_6-(.LCPI1_0+4))/2
	.byte	(.LBB1_15-(.LCPI1_0+4))/2
	.byte	(.LBB1_17-(.LCPI1_0+4))/2
	.byte	(.LBB1_13-(.LCPI1_0+4))/2
	.byte	(.LBB1_19-(.LCPI1_0+4))/2
	.byte	(.LBB1_8-(.LCPI1_0+4))/2
	.byte	(.LBB1_18-(.LCPI1_0+4))/2
	.byte	(.LBB1_5-(.LCPI1_0+4))/2
	.byte	(.LBB1_7-(.LCPI1_0+4))/2
	.byte	(.LBB1_16-(.LCPI1_0+4))/2
	.byte	(.LBB1_4-(.LCPI1_0+4))/2
	.byte	(.LBB1_10-(.LCPI1_0+4))/2
	.p2align	1
.LBB1_3:
	adds	r0, r1, #7
	bx	lr
.LBB1_4:
	rsb	r0, r1, r1, lsl #3
	bx	lr
.LBB1_5:
	bfc	r1, #12, #20
	mov	r0, r1
	bx	lr
.LBB1_6:
	sub.w	r0, r1, #11
	bx	lr
.LBB1_7:
	addw	r0, r1, #1234
	bx	lr
.LBB1_8:
	orr	r0, r1, #256
	bx	lr
.LBB1_9:
	eor	r0, r1, #85
	bx	lr
.LBB1_10:
	sub.w	r1, r1, r1, lsr #4
.LBB1_11:
	mov	r0, r1
	bx	lr
.LBB1_12:
	lsrs	r0, r1, #1
	bx	lr
.LBB1_13:
	movw	r0, #19923
	movt	r0, #4194
	umull	r0, r2, r1, r0
	lsrs	r0, r2, #6
	mov.w	r2, #1000
	mls	r0, r0, r2, r1
	bx	lr
.LBB1_14:
	add.w	r0, r1, r1, lsl #1
	bx	lr
.LBB1_15:
	lsls	r0, r1, #2
	bx	lr
.LBB1_16:
	movs	r0, #99
	add.w	r0, r0, r1, lsr #2
	bx	lr
.LBB1_17:
	mvns	r0, r1
	uxth	r0, r0
	bx	lr
.LBB1_18:
	add.w	r0, r1, r1, lsl #2
	adds	r0, #1
	bx	lr
.LBB1_19:
	add.w	r0, r1, r1, lsr #3
	bx	lr
.Lfunc_end1:
	.size	step, .Lfunc_end1-step
	.cantunwind
	.fnend
                                        @ -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
