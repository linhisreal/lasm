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
	.file	"switch.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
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
	movs	r0, #8
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	cmp	r0, #1
	blt	.LBB0_8
@ %bb.1:
	movw	r9, #52429
	add.w	lr, sp, #12
	add.w	r0, lr, #23
	mov.w	r11, #0
	movt	r9, #52428
	mov.w	r12, #-858993460
	mov.w	r10, #0
	movs	r2, #0
	str	r0, [sp]                        @ 4-byte Spill
.LBB0_2:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_6 Depth 2
	cmp.w	r10, #6
	bhi	.LBB0_4
@ %bb.3:                                @   in Loop: Header=BB0_2 Depth=1
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc
	ldr.w	r0, [r0, r10, lsl #2]
	b	.LBB0_5
.LBB0_4:                                @   in Loop: Header=BB0_2 Depth=1
	mov.w	r0, #-1
.LBB0_5:                                @   in Loop: Header=BB0_2 Depth=1
	add	r2, r0
	movs	r1, #10
	strb.w	r1, [sp, #35]
	asr.w	r1, r2, #31
	movs	r0, #0
	str	r2, [sp, #4]                    @ 4-byte Spill
.LBB0_6:                                @   Parent Loop BB0_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr.w	r7, r2, #1
	lsr.w	r6, r1, #1
	orr.w	r7, r7, r1, lsl #31
	add.w	r5, lr, r0
	subs	r0, #1
	adds.w	r4, r7, r1, lsr #1
	adc	r4, r4, #0
	umull	r3, r8, r4, r9
	bic	r3, r8, #3
	add.w	r3, r3, r8, lsr #2
	subs	r3, r4, r3
	subs	r3, r7, r3
	umull	r4, r7, r3, r9
	sbc	r6, r6, #0
	mla	r3, r3, r12, r7
	add.w	r7, r4, r4, lsl #2
	sub.w	r7, r2, r7, lsl #1
	rsbs.w	r2, r2, #9
	sbcs.w	r1, r11, r1
	mla	r3, r6, r9, r3
	orr	r7, r7, #48
	mov	r2, r4
	strb	r7, [r5, #22]
	mov	r1, r3
	blo	.LBB0_6
@ %bb.7:                                @   in Loop: Header=BB0_2 Depth=1
	ldr	r1, [sp]                        @ 4-byte Reload
	rsb.w	r2, r0, #1
	movs	r7, #4
	add.w	r10, r10, #1
	add	r1, r0
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #8]
	ldr	r2, [sp, #4]                    @ 4-byte Reload
	cmp	r10, r0
	blt	.LBB0_2
.LBB0_8:
	movs	r0, #0
	add	sp, #36
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.9:
.LCPI0_0:
	.long	.Lswitch.table.main-(.LPC0_0+4)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.Lswitch.table.main,%object     @ @switch.table.main
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
.Lswitch.table.main:
	.long	11                              @ 0xb
	.long	23                              @ 0x17
	.long	37                              @ 0x25
	.long	41                              @ 0x29
	.long	59                              @ 0x3b
	.long	67                              @ 0x43
	.long	73                              @ 0x49
	.size	.Lswitch.table.main, 28

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
