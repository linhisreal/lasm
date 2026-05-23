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
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	mov	r0, #8
	str	r0, [sp]
	ldr	r0, [sp]
	cmp	r0, #1
	blt	.LBB0_5
@ %bb.1:
	add	r6, sp, #4
	mov	r9, #0
	add	r8, r6, #23
	mov	r11, #10
	mov	r10, #0
.LBB0_2:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_3 Depth 2
	cmp	r9, #6
	mvn	r0, #0
	ldrls	r0, .LCPI0_0
	mov	r7, #0
	strb	r11, [sp, #27]
.LPC0_0:
	addls	r0, pc, r0
	ldrls	r0, [r0, r9, lsl #2]
	add	r10, r0, r10
	asr	r4, r10, #31
	mov	r5, r10
.LBB0_3:                                @   Parent Loop BB0_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r5
	mov	r1, r4
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r6, r7
	add	r7, r7, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r4, #0
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_3
@ %bb.4:                                @   in Loop: Header=BB0_2 Depth=1
	sub	r1, r8, r7
	add	r2, r7, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r9, r9, #1
	ldr	r0, [sp]
	cmp	r9, r0
	blt	.LBB0_2
.LBB0_5:
	mov	r0, #0
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.6:
.LCPI0_0:
	.long	.Lswitch.table.main-(.LPC0_0+8)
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
