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
	.pad	#28
	sub	sp, #28
	movs	r0, #8
	str	r0, [sp]
	ldr	r0, [sp]
	cmp	r0, #1
	blt	.LBB0_8
@ %bb.1:
	add.w	r9, sp, #4
	movs	r6, #0
	add.w	r8, r9, #23
	mov.w	r11, #0
	mov.w	r10, #0
.LBB0_2:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_6 Depth 2
	cmp.w	r11, #6
	bhi	.LBB0_4
@ %bb.3:                                @   in Loop: Header=BB0_2 Depth=1
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc
	ldr.w	r0, [r0, r11, lsl #2]
	b	.LBB0_5
.LBB0_4:                                @   in Loop: Header=BB0_2 Depth=1
	mov.w	r0, #-1
.LBB0_5:                                @   in Loop: Header=BB0_2 Depth=1
	add	r10, r0
	movs	r1, #10
	asr.w	r4, r10, #31
	movs	r7, #0
	mov	r5, r10
	strb.w	r1, [sp, #27]
.LBB0_6:                                @   Parent Loop BB0_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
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
	blo	.LBB0_6
@ %bb.7:                                @   in Loop: Header=BB0_2 Depth=1
	add.w	r1, r8, r7
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add.w	r11, r11, #1
	ldr	r0, [sp]
	cmp	r11, r0
	blt	.LBB0_2
.LBB0_8:
	movs	r0, #0
	add	sp, #28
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
	.eabi_attribute	30, 3	@ Tag_ABI_optimization_goals
