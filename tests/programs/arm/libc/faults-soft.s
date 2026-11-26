# exit: 7
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"faults.cpp"
	.globl	_Z4loadPV1N                     @ -- Begin function _Z4loadPV1N
	.p2align	2
	.type	_Z4loadPV1N,%function
	.code	32                              @ @_Z4loadPV1N
_Z4loadPV1N:
	.fnstart
@ %bb.0:
	ldr	r0, [r0, #16]
	bx	lr
.Lfunc_end0:
	.size	_Z4loadPV1N, .Lfunc_end0-_Z4loadPV1N
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	_Z4deepP1Ni                     @ -- Begin function _Z4deepP1Ni
	.p2align	2
	.type	_Z4deepP1Ni,%function
	.code	32                              @ @_Z4deepP1Ni
_Z4deepP1Ni:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#304
	sub	sp, sp, #304
	mov	r5, sp
	mov	r6, r0
	mov	r0, r5
	mov	r2, #300
	mov	r4, r1
	bl	memset
	cmp	r4, #0
	beq	.LBB1_2
@ %bb.1:
	sub	r1, r4, #1
	mov	r0, r6
	bl	_Z4deepP1Ni
	ldrb	r1, [r5, r4]
	add	r0, r0, r1
	add	sp, sp, #304
	pop	{r4, r5, r6, r7, r8, pc}
.LBB1_2:
	mov	r0, r6
	add	sp, sp, #304
	pop	{r4, r5, r6, r7, r8, lr}
	b	_Z4loadPV1N
.Lfunc_end1:
	.size	_Z4deepP1Ni, .Lfunc_end1-_Z4deepP1Ni
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#152
	sub	sp, sp, #152
	add	r4, sp, #12
	mov	r5, #0
	add	r0, r4, #4
	mov	r2, #136
	mov	r1, r5
	bl	memset
	mov	r6, #4
	mov	r1, r4
	str	r6, [sp, #144]
	mov	r2, r5
	ldr	r0, .LCPI2_0
.LPC2_0:
	add	r0, pc, r0
	str	r0, [sp, #12]
	mov	r0, #11
	bl	sigaction
	mov	r0, r6
	mov	r1, r4
	mov	r2, r5
	bl	sigaction
	mov	r0, #5
	mov	r1, r4
	mov	r2, r5
	bl	sigaction
	mov	r0, #8
	mov	r1, r4
	mov	r2, r5
	bl	sigaction
	ldr	r0, .LCPI2_1
	mov	r1, #1
.LPC2_1:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB2_2
@ %bb.1:
	ldr	r0, .LCPI2_3
	mov	r1, #5
.LPC2_3:
	add	r0, pc, r0
	b	.LBB2_3
.LBB2_2:
	bl	_Z4loadPV1N.specialized.1
	mov	r1, r0
	ldr	r0, .LCPI2_2
.LPC2_2:
	add	r0, pc, r0
.LBB2_3:
	bl	printf
	ldr	r0, .LCPI2_4
	mov	r1, #1
.LPC2_4:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB2_5
@ %bb.4:
	ldr	r0, .LCPI2_6
.LPC2_6:
	add	r0, pc, r0
	bl	puts
	b	.LBB2_6
.LBB2_5:
	mov	r0, #0
	mov	r1, #9
	bl	_Z4deepP1Ni
	mov	r1, r0
	ldr	r0, .LCPI2_5
.LPC2_5:
	add	r0, pc, r0
	bl	printf
.LBB2_6:
	ldr	r0, .LCPI2_7
	mov	r1, #1
.LPC2_7:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB2_8
@ %bb.7:
	ldr	r0, .LCPI2_8
.LPC2_8:
	add	r0, pc, r0
	bl	puts
	b	.LBB2_9
.LBB2_8:
	mov	r0, #16
	blx	r0
.LBB2_9:
	mov	r4, #300
	b	.LBB2_11
.LBB2_10:                               @   in Loop: Header=BB2_11 Depth=1
	subs	r4, r4, #1
	beq	.LBB2_13
.LBB2_11:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI2_9
	mov	r1, #1
.LPC2_9:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	bne	.LBB2_10
@ %bb.12:                               @   in Loop: Header=BB2_11 Depth=1
	ldr	r1, .LCPI2_10
	mov	r0, #11
.LPC2_10:
	add	r1, pc, r1
	bl	signal
	bl	_Z4loadPV1N.specialized.1
	b	.LBB2_10
.LBB2_13:
	ldr	r1, .LCPI2_11
.LPC2_11:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI2_12
.LPC2_12:
	add	r0, pc, r0
	bl	printf
	mov	r4, #65536
	mov	r0, r4
	bl	malloc
	str	r4, [sp, #8]
	mov	r4, #0
	str	r0, [sp]
	mov	r0, sp
	mov	r1, r4
	str	r4, [sp, #4]
	bl	sigaltstack
	movw	r0, #4
	add	r1, sp, #12
	movt	r0, #2048
	mov	r2, r4
	str	r0, [sp, #144]
	ldr	r0, .LCPI2_13
.LPC2_13:
	add	r0, pc, r0
	str	r0, [sp, #12]
	mov	r0, #11
	bl	sigaction
	ldr	r0, .LCPI2_14
	mov	r1, #1
.LPC2_14:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	bleq	_Z4loadPV1N.specialized.1
	ldr	r1, .LCPI2_15
	mov	r0, #6
.LPC2_15:
	add	r1, pc, r1
	bl	signal
	ldr	r1, .LCPI2_16
	mov	r0, #11
.LPC2_16:
	add	r1, pc, r1
	bl	signal
	bl	_Z4loadPV1N.specialized.1
	ldr	r0, .LCPI2_17
.LPC2_17:
	add	r0, pc, r0
	bl	puts
	mov	r0, #0
	add	sp, sp, #152
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.14:
.LCPI2_0:
	.long	_ZL4telliP9siginfo_tPv-(.LPC2_0+8)
.LCPI2_1:
	.long	_ZL4back-(.LPC2_1+8)
.LCPI2_2:
	.long	.L.str-(.LPC2_2+8)
.LCPI2_3:
	.long	.L.str.1-(.LPC2_3+8)
.LCPI2_4:
	.long	_ZL4back-(.LPC2_4+8)
.LCPI2_5:
	.long	.L.str-(.LPC2_5+8)
.LCPI2_6:
	.long	.L.str.2-(.LPC2_6+8)
.LCPI2_7:
	.long	_ZL4back-(.LPC2_7+8)
.LCPI2_8:
	.long	.L.str.3-(.LPC2_8+8)
.LCPI2_9:
	.long	_ZL4back-(.LPC2_9+8)
.LCPI2_10:
	.long	_ZZ4mainEN3$_08__invokeEi-(.LPC2_10+8)
.LCPI2_11:
	.long	_ZL5count-(.LPC2_11+8)
.LCPI2_12:
	.long	.L.str-(.LPC2_12+8)
.LCPI2_13:
	.long	_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv-(.LPC2_13+8)
.LCPI2_14:
	.long	_ZL4back-(.LPC2_14+8)
.LCPI2_15:
	.long	_ZL4lasti-(.LPC2_15+8)
.LCPI2_16:
	.long	_ZZ4mainEN3$_28__invokeEi-(.LPC2_16+8)
.LCPI2_17:
	.long	.L.str.4-(.LPC2_17+8)
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4telliP9siginfo_tPv
	.type	_ZL4telliP9siginfo_tPv,%function
	.code	32                              @ @_ZL4telliP9siginfo_tPv
_ZL4telliP9siginfo_tPv:
	.fnstart
@ %bb.0:
	ldr	r2, [r1, #8]
	mov	r4, r0
	cmp	r0, #11
	bne	.LBB3_2
@ %bb.1:
	ldr	r0, [r1, #12]
	ldr	r1, .LCPI3_1
	ldr	r3, .LCPI3_2
	cmp	r0, #16
.LPC3_1:
	add	r1, pc, r1
.LPC3_2:
	add	r3, pc, r3
	moveq	r3, r1
	b	.LBB3_3
.LBB3_2:
	ldr	r3, .LCPI3_0
.LPC3_0:
	add	r3, pc, r3
.LBB3_3:
	ldr	r0, .LCPI3_3
	mov	r1, r4
.LPC3_3:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI3_4
.LPC3_4:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI3_5
	add	r0, r0, #1
.LPC3_5:
	add	r1, pc, r1
	str	r0, [r1]
	mov	r1, r4
	ldr	r0, .LCPI3_6
.LPC3_6:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.4:
.LCPI3_0:
	.long	.L.str.8-(.LPC3_0+8)
.LCPI3_1:
	.long	.L.str.6-(.LPC3_1+8)
.LCPI3_2:
	.long	.L.str.7-(.LPC3_2+8)
.LCPI3_3:
	.long	.L.str.5-(.LPC3_3+8)
.LCPI3_4:
	.long	_ZL5count-(.LPC3_4+8)
.LCPI3_5:
	.long	_ZL5count-(.LPC3_5+8)
.LCPI3_6:
	.long	_ZL4back-(.LPC3_6+8)
.Lfunc_end3:
	.size	_ZL4telliP9siginfo_tPv, .Lfunc_end3-_ZL4telliP9siginfo_tPv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4lasti
	.type	_ZL4lasti,%function
	.code	32                              @ @_ZL4lasti
_ZL4lasti:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	bl	puts
	ldr	r0, .LCPI4_1
.LPC4_1:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	mov	r0, #7
	bl	_Exit
	.p2align	2
@ %bb.1:
.LCPI4_0:
	.long	.L.str.10-(.LPC4_0+8)
.LCPI4_1:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC4_1+8)-.Ltmp0)
.Lfunc_end4:
	.size	_ZL4lasti, .Lfunc_end4-_ZL4lasti
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainEN3$_08__invokeEi
	.type	_ZZ4mainEN3$_08__invokeEi,%function
	.code	32                              @ @"_ZZ4mainEN3$_08__invokeEi"
_ZZ4mainEN3$_08__invokeEi:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI5_0
.LPC5_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI5_1
	add	r0, r0, #1
.LPC5_1:
	add	r1, pc, r1
	str	r0, [r1]
	mov	r1, #1
	ldr	r0, .LCPI5_2
.LPC5_2:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.1:
.LCPI5_0:
	.long	_ZL5count-(.LPC5_0+8)
.LCPI5_1:
	.long	_ZL5count-(.LPC5_1+8)
.LCPI5_2:
	.long	_ZL4back-(.LPC5_2+8)
.Lfunc_end5:
	.size	_ZZ4mainEN3$_08__invokeEi, .Lfunc_end5-_ZZ4mainEN3$_08__invokeEi
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	.type	_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv,%function
	.code	32                              @ @"_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv"
_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv:
	.fnstart
@ %bb.0:
	mov	r1, r0
	ldr	r0, .LCPI6_0
.LPC6_0:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI6_1
	mov	r1, #2
.LPC6_1:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.1:
.LCPI6_0:
	.long	.L.str.9-(.LPC6_0+8)
.LCPI6_1:
	.long	_ZL4back-(.LPC6_1+8)
.Lfunc_end6:
	.size	_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv, .Lfunc_end6-_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainEN3$_28__invokeEi
	.type	_ZZ4mainEN3$_28__invokeEi,%function
	.code	32                              @ @"_ZZ4mainEN3$_28__invokeEi"
_ZZ4mainEN3$_28__invokeEi:
	.fnstart
@ %bb.0:
	bl	abort
.Lfunc_end7:
	.size	_ZZ4mainEN3$_28__invokeEi, .Lfunc_end7-_ZZ4mainEN3$_28__invokeEi
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _Z4loadPV1N.specialized.1
	.type	_Z4loadPV1N.specialized.1,%function
	.code	32                              @ @_Z4loadPV1N.specialized.1
_Z4loadPV1N.specialized.1:
	.fnstart
@ %bb.0:
	mov	r0, #16
	ldr	r0, [r0]
	bx	lr
.Lfunc_end8:
	.size	_Z4loadPV1N.specialized.1, .Lfunc_end8-_Z4loadPV1N.specialized.1
	.cantunwind
	.fnend
                                        @ -- End function
	.type	_ZL4back,%object                @ @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,392,8
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"back %d\n"
	.size	.L.str.1, 9

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"deep"
	.size	.L.str.2, 5

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"jump"
	.size	.L.str.3, 5

	.type	_ZL5count,%object               @ @_ZL5count
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"no"
	.size	.L.str.4, 3

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"signal %d code %d %s\n"
	.size	.L.str.5, 22

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"16"
	.size	.L.str.6, 3

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"other"
	.size	.L.str.7, 6

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"-"
	.size	.L.str.8, 2

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"own %d\n"
	.size	.L.str.9, 8

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"bye"
	.size	.L.str.10, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL4telliP9siginfo_tPv
	.addrsig_sym _ZL4lasti
	.addrsig_sym _ZZ4mainEN3$_08__invokeEi
	.addrsig_sym _ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	.addrsig_sym _ZZ4mainEN3$_28__invokeEi
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5count
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
