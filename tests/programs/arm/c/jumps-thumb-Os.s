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
	movw	r11, #61681
	add.w	r10, sp, #12
	add.w	r0, r10, #23
	mov.w	r8, #1
	movs	r4, #0
	movt	r11, #61680
	mov.w	r9, #0
	str	r0, [sp, #4]                    @ 4-byte Spill
.LBB0_2:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_4 Depth 2
	umull	r0, r1, r9, r11
	lsrs	r0, r1, #4
	mov	r1, r8
	add.w	r0, r0, r0, lsl #4
	sub.w	r0, r9, r0
	bl	step
	mov	r8, r0
	and	r0, r9, #7
	cmp	r0, #7
	bne	.LBB0_6
@ %bb.3:                                @   in Loop: Header=BB0_2 Depth=1
	movs	r0, #10
	movs	r7, #0
	mov	r5, r8
	movs	r6, #0
	strb.w	r0, [sp, #35]
.LBB0_4:                                @   Parent Loop BB0_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r5
	mov	r1, r6
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r10, r7
	subs	r7, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r4, r6
	mov	r5, r0
	mov	r6, r1
	blo	.LBB0_4
@ %bb.5:                                @   in Loop: Header=BB0_2 Depth=1
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	rsb.w	r2, r7, #1
	adds	r1, r0, r7
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
.LBB0_6:                                @   in Loop: Header=BB0_2 Depth=1
	ldr	r0, [sp, #8]
	add.w	r9, r9, #1
	cmp	r9, r0
	blt	.LBB0_2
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
	bhi	.LBB1_19
@ %bb.1:
.LCPI1_0:
	tbb	[pc, r0]
@ %bb.2:
.LJTI1_0:
	.byte	(.LBB1_3-(.LCPI1_0+4))/2
	.byte	(.LBB1_13-(.LCPI1_0+4))/2
	.byte	(.LBB1_9-(.LCPI1_0+4))/2
	.byte	(.LBB1_11-(.LCPI1_0+4))/2
	.byte	(.LBB1_6-(.LCPI1_0+4))/2
	.byte	(.LBB1_14-(.LCPI1_0+4))/2
	.byte	(.LBB1_16-(.LCPI1_0+4))/2
	.byte	(.LBB1_12-(.LCPI1_0+4))/2
	.byte	(.LBB1_18-(.LCPI1_0+4))/2
	.byte	(.LBB1_8-(.LCPI1_0+4))/2
	.byte	(.LBB1_17-(.LCPI1_0+4))/2
	.byte	(.LBB1_5-(.LCPI1_0+4))/2
	.byte	(.LBB1_7-(.LCPI1_0+4))/2
	.byte	(.LBB1_15-(.LCPI1_0+4))/2
	.byte	(.LBB1_4-(.LCPI1_0+4))/2
	.byte	(.LBB1_10-(.LCPI1_0+4))/2
	.p2align	1
.LBB1_3:
	adds	r1, #7
	b	.LBB1_19
.LBB1_4:
	rsb	r1, r1, r1, lsl #3
	b	.LBB1_19
.LBB1_5:
	bfc	r1, #12, #20
	b	.LBB1_19
.LBB1_6:
	subs	r1, #11
	b	.LBB1_19
.LBB1_7:
	addw	r1, r1, #1234
	b	.LBB1_19
.LBB1_8:
	orr	r1, r1, #256
	b	.LBB1_19
.LBB1_9:
	eor	r1, r1, #85
	b	.LBB1_19
.LBB1_10:
	sub.w	r1, r1, r1, lsr #4
	b	.LBB1_19
.LBB1_11:
	lsrs	r1, r1, #1
	b	.LBB1_19
.LBB1_12:
	movw	r0, #19923
	movt	r0, #4194
	umull	r0, r2, r1, r0
	lsrs	r0, r2, #6
	mov.w	r2, #1000
	mls	r1, r0, r2, r1
	b	.LBB1_19
.LBB1_13:
	add.w	r1, r1, r1, lsl #1
	b	.LBB1_19
.LBB1_14:
	lsls	r1, r1, #2
	b	.LBB1_19
.LBB1_15:
	movs	r0, #99
	add.w	r1, r0, r1, lsr #2
	b	.LBB1_19
.LBB1_16:
	mvns	r0, r1
	uxth	r1, r0
	b	.LBB1_19
.LBB1_17:
	add.w	r0, r1, r1, lsl #2
	adds	r1, r0, #1
	b	.LBB1_19
.LBB1_18:
	add.w	r1, r1, r1, lsr #3
.LBB1_19:
	mov	r0, r1
	bx	lr
.Lfunc_end1:
	.size	step, .Lfunc_end1-step
	.cantunwind
	.fnend
                                        @ -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 3	@ Tag_ABI_optimization_goals
