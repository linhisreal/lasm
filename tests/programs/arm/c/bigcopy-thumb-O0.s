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
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#336
	sub	sp, #336
	ldr	r1, .LCPI0_0
.LPC0_0:
	add	r1, pc
	str	r1, [sp, #156]                  @ 4-byte Spill
	add	r0, sp, #176
	str	r0, [sp, #160]                  @ 4-byte Spill
	movs	r2, #160
	bl	memcpy
                                        @ kill: def $r1 killed $r0
	ldr	r0, [sp, #160]                  @ 4-byte Reload
	movs	r1, #7
	str	r1, [sp, #332]
	add.w	r1, r0, #16
	mov	r0, sp
	movs	r2, #144
	str	r2, [sp, #164]                  @ 4-byte Spill
	str	r1, [sp, #168]                  @ 4-byte Spill
	str	r0, [sp, #172]                  @ 4-byte Spill
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #172]                  @ 4-byte Reload
	ldr	r1, [sp, #168]                  @ 4-byte Reload
	ldr	r2, [sp, #164]                  @ 4-byte Reload
	ldr	r3, [r1], #4
	str	r3, [r0], #4
	subs	r2, #4
	str	r2, [sp, #164]                  @ 4-byte Spill
	str	r1, [sp, #168]                  @ 4-byte Spill
	str	r0, [sp, #172]                  @ 4-byte Spill
	bne	.LBB0_1
@ %bb.2:
	ldr	r0, [sp, #176]
	ldr	r1, [sp, #180]
	ldr	r2, [sp, #184]
	ldr	r3, [sp, #188]
	bl	ends
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #156]                  @ 4-byte Reload
	add.w	r1, r0, #16
	mov	r0, sp
	movs	r2, #144
	str	r2, [sp, #144]                  @ 4-byte Spill
	str	r1, [sp, #148]                  @ 4-byte Spill
	str	r0, [sp, #152]                  @ 4-byte Spill
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #152]                  @ 4-byte Reload
	ldr	r1, [sp, #148]                  @ 4-byte Reload
	ldr	r2, [sp, #144]                  @ 4-byte Reload
	ldr	r3, [r1], #4
	str	r3, [r0], #4
	subs	r2, #4
	str	r2, [sp, #144]                  @ 4-byte Spill
	str	r1, [sp, #148]                  @ 4-byte Spill
	str	r0, [sp, #152]                  @ 4-byte Spill
	bne	.LBB0_3
@ %bb.4:
	ldr	r3, [sp, #156]                  @ 4-byte Reload
	ldr	r0, [r3]
	ldr	r1, [r3, #4]
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #12]
	bl	ends
	asrs	r1, r0, #31
	bl	print_num
	movs	r0, #0
	add	sp, #336
	pop	{r7, pc}
	.p2align	2
@ %bb.5:
.LCPI0_0:
	.long	g-(.LPC0_0+4)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print_num
	.type	print_num,%function
	.code	16                              @ @print_num
	.thumb_func
print_num:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#40
	sub	sp, #40
                                        @ kill: def $r2 killed $r1
                                        @ kill: def $r2 killed $r0
	str	r1, [sp, #36]
	str	r0, [sp, #32]
	movs	r0, #23
	str	r0, [sp, #4]
	ldr	r2, [sp, #4]
	add	r1, sp, #8
	movs	r0, #10
	strb	r0, [r1, r2]
	b	.LBB1_1
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	ldr	r2, [sp, #36]
	lsrs	r1, r0, #1
	orr.w	r1, r1, r2, lsl #31
	adds.w	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add.w	r3, r3, r12, lsr #2
	subs	r1, r1, r3
	and	r0, r0, #1
	orr.w	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	subs	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r1, [sp, #32]
	ldr	r0, [sp, #36]
	lsr.w	r1, r1, #1
	orr.w	r1, r1, r0, lsl #31
	adds.w	r3, r1, r0, lsr #1
	adc	r3, r3, #0
	umull	r12, lr, r3, r2
	bic	r12, lr, #3
	add.w	r12, r12, lr, lsr #2
	sub.w	r3, r3, r12
	subs	r3, r1, r3
	umull	r1, lr, r3, r2
	mov.w	r12, #-858993460
	mla	r3, r3, r12, lr
	lsr.w	r0, r0, #1
	sbc	r0, r0, #0
	mla	r0, r0, r2, r3
	str	r1, [sp, #32]
	str	r0, [sp, #36]
	b	.LBB1_2
.LBB1_2:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	orrs	r0, r1
	cmp	r0, #0
	bne	.LBB1_1
	b	.LBB1_3
.LBB1_3:
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r0, r1
	rsb.w	r1, r1, #24
	bl	print
	add	sp, #40
	pop	{r7, pc}
.Lfunc_end1:
	.size	print_num, .Lfunc_end1-print_num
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
	str	r3, [sp, #12]
	str	r2, [sp, #8]
	str	r1, [sp, #4]
	str	r0, [sp]
	mov	r0, sp
	ldr	r0, [sp]
	ldr	r2, [sp, #76]
	ldr	r1, [sp, #156]
	movs	r3, #100
	muls	r0, r3, r0
	add.w	r2, r2, r2, lsl #2
	add.w	r0, r0, r2, lsl #1
	add	r0, r1
	add	sp, #16
	bx	lr
.Lfunc_end2:
	.size	ends, .Lfunc_end2-ends
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print
	.type	print,%function
	.code	16                              @ @print
	.thumb_func
print:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#8
	sub	sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movs	r0, #4
	movs	r1, #1
	bl	sys3
	add	sp, #8
	pop	{r7, pc}
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sys3
	.type	sys3,%function
	.code	16                              @ @sys3
	.thumb_func
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#32
	sub	sp, #32
	str	r0, [sp, #28]
	str	r1, [sp, #24]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [sp, #28]
	str	r0, [sp, #12]
	ldr	r0, [sp, #24]
	str	r0, [sp, #8]
	ldr	r0, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	str	r0, [sp]
	ldr	r0, [sp, #8]
	ldr	r7, [sp, #12]
	ldr	r1, [sp, #4]
	ldr	r2, [sp]
	@APP
	svc	#0
	@NO_APP
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	add	sp, #32
	pop	{r7, pc}
.Lfunc_end4:
	.size	sys3, .Lfunc_end4-sys3
	.cantunwind
	.fnend
                                        @ -- End function
	.type	g,%object                       @ @g
	.data
	.p2align	2, 0x0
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
	.addrsig_sym print_num
	.addrsig_sym ends
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym g
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals
