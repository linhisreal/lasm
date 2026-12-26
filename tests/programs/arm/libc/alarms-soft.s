# exit: 0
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
	.file	"alarms.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#144
	sub	sp, sp, #144
	add	r0, sp, #136
	bl	pipe
	bl	fork
	cmp	r0, #0
	beq	.LBB0_21
@ %bb.1:
	mov	r1, r0
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	cmp	r0, #0
	beq	.LBB0_17
@ %bb.2:
	mov	r1, r0
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	cmp	r0, #0
	beq	.LBB0_18
@ %bb.3:
	mov	r1, r0
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	cmp	r0, #0
	beq	.LBB0_19
@ %bb.4:
	mov	r1, r0
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	cmp	r0, #0
	beq	.LBB0_20
@ %bb.5:
	mov	r1, r0
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	mov	r4, r0
	cmp	r0, #0
	bne	.LBB0_7
@ %bb.6:
	movw	r0, #20000
	mov	r1, #0
	bl	ualarm
	ldr	r0, .LCPI0_6
	mov	r3, #0
	ldr	r1, .LCPI0_7
	ldr	r2, .LCPI0_8
.LPC0_6:
	add	r0, pc, r0
.LPC0_7:
	add	r1, pc, r1
.LPC0_8:
	add	r2, pc, r2
	bl	execl
.LBB0_7:
	ldr	r0, .LCPI0_9
	mov	r1, r4
.LPC0_9:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	mov	r4, r0
	cmp	r0, #0
	bne	.LBB0_9
@ %bb.8:
	ldr	r0, [sp, #136]
	mov	r1, #0
	bl	dup2
	movw	r0, #20000
	mov	r1, #0
	bl	ualarm
	ldr	r0, .LCPI0_10
	mov	r2, #0
	ldr	r1, .LCPI0_11
.LPC0_10:
	add	r0, pc, r0
.LPC0_11:
	add	r1, pc, r1
	bl	execl
.LBB0_9:
	ldr	r0, .LCPI0_12
	mov	r1, r4
.LPC0_12:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	mov	r4, r0
	cmp	r0, #0
	bne	.LBB0_11
@ %bb.10:
	movw	r0, #20000
	mov	r1, #0
	mov	r5, #0
	bl	ualarm
	str	r5, [sp]
	ldr	r0, .LCPI0_13
	ldr	r1, .LCPI0_14
	ldr	r2, .LCPI0_15
.LPC0_13:
	add	r0, pc, r0
	ldr	r3, .LCPI0_16
.LPC0_14:
	add	r1, pc, r1
.LPC0_15:
	add	r2, pc, r2
.LPC0_16:
	add	r3, pc, r3
	bl	execl
.LBB0_11:
	ldr	r0, .LCPI0_17
	mov	r1, r4
.LPC0_17:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	mov	r4, r0
	cmp	r0, #0
	bne	.LBB0_13
@ %bb.12:
	mov	r0, #14
	mov	r1, #1
	bl	signal
	movw	r0, #20000
	mov	r1, #0
	mov	r5, #0
	bl	ualarm
	str	r5, [sp]
	ldr	r0, .LCPI0_18
	ldr	r1, .LCPI0_19
	ldr	r2, .LCPI0_20
.LPC0_18:
	add	r0, pc, r0
	ldr	r3, .LCPI0_21
.LPC0_19:
	add	r1, pc, r1
.LPC0_20:
	add	r2, pc, r2
.LPC0_21:
	add	r3, pc, r3
	bl	execl
.LBB0_13:
	ldr	r0, .LCPI0_22
	mov	r1, r4
.LPC0_22:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	bl	fork
	mov	r4, r0
	cmp	r0, #0
	bne	.LBB0_15
@ %bb.14:
	movw	r0, #20000
	mov	r1, #0
	mov	r5, #0
	bl	ualarm
	str	r5, [sp]
	ldr	r0, .LCPI0_23
	ldr	r1, .LCPI0_24
	ldr	r2, .LCPI0_25
.LPC0_23:
	add	r0, pc, r0
	ldr	r3, .LCPI0_26
.LPC0_24:
	add	r1, pc, r1
.LPC0_25:
	add	r2, pc, r2
.LPC0_26:
	add	r3, pc, r3
	bl	execl
.LBB0_15:
	ldr	r0, .LCPI0_27
	mov	r1, r4
.LPC0_27:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	mov	r0, #100
	bl	alarm
	bl	fork
	cmp	r0, #0
	beq	.LBB0_22
@ %bb.16:
	mov	r1, r0
	ldr	r0, .LCPI0_28
.LPC0_28:
	add	r0, pc, r0
	bl	_ZL4tellPKci
	mov	r0, #0
	bl	alarm
	mov	r1, r0
	ldr	r0, .LCPI0_29
.LPC0_29:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #144
	pop	{r4, r5, r11, pc}
.LBB0_17:
	ldr	r1, .LCPI0_1
	mov	r0, #14
.LPC0_1:
	add	r1, pc, r1
	bl	signal
	b	.LBB0_21
.LBB0_18:
	movw	r0, #20000
	mov	r1, #0
	bl	ualarm
	ldr	r0, [sp, #136]
	add	r1, sp, #8
	mov	r2, #1
	bl	read
	mov	r0, #7
	bl	_exit
.LBB0_19:
	add	r4, sp, #8
	mov	r0, r4
	bl	sigemptyset
	ldr	r1, .LCPI0_30
	mov	r0, #14
.LPC0_30:
	add	r1, pc, r1
	bl	signal
	movw	r0, #20000
	mov	r1, #0
	bl	ualarm
	mov	r0, r4
	bl	sigsuspend
	bl	__errno_location
	ldr	r0, [r0]
	sub	r0, r0, #4
	clz	r0, r0
	lsr	r0, r0, #5
	bl	_exit
.LBB0_20:
	bl	fork
	cmp	r0, #0
	bne	.LBB0_23
.LBB0_21:
	movw	r0, #20000
	mov	r1, #0
	bl	ualarm
	bl	pause
	mov	r0, #7
	bl	_exit
.LBB0_22:
	mov	r0, #0
	bl	alarm
	bl	_exit
.LBB0_23:
	add	r0, sp, #8
	bl	wait
	ldr	r0, [sp, #8]
	and	r0, r0, #127
	bl	_exit
	.p2align	2
@ %bb.24:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	_ZL2oni-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.1-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.2-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.3-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.4-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.5-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.6-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.7-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.8-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.9-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.10-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.11-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.12-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.13-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.14-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.15-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.16-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.12-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.13-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.14-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.17-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.18-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.12-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.13-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.14-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.19-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.20-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.21-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.22-(.LPC0_29+8)
.LCPI0_30:
	.long	_ZL2oni-(.LPC0_30+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4tellPKci
	.type	_ZL4tellPKci,%function
	.code	32                              @ @_ZL4tellPKci
_ZL4tellPKci:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r0
	mvn	r0, #0
	mov	r4, r1
	str	r0, [sp, #4]
	bl	__errno_location
	mov	r6, r0
	mov	r0, #0
	add	r1, sp, #4
	str	r0, [r6]
	mov	r0, r4
	mov	r2, #0
	bl	waitpid
	sub	r0, r0, r4
	ldr	r3, [r6]
	clz	r0, r0
	mov	r1, r5
	lsr	r2, r0, #5
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #4]
	mov	r2, #16777216
	and	r1, r0, #127
	add	r2, r2, r1, lsl #24
	cmp	r2, #33554432
	blt	.LBB1_2
@ %bb.1:
	ldr	r0, .LCPI1_1
.LPC1_1:
	add	r0, pc, r0
	b	.LBB1_3
.LBB1_2:
	ubfx	r1, r0, #8, #8
	ldr	r0, .LCPI1_2
.LPC1_2:
	add	r0, pc, r0
.LBB1_3:
	bl	printf
	ldr	r0, .LCPI1_3
.LPC1_3:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.4:
.LCPI1_0:
	.long	.L.str.23-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.24-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.25-(.LPC1_2+8)
.LCPI1_3:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC1_3+8)-.Ltmp0)
.Lfunc_end1:
	.size	_ZL4tellPKci, .Lfunc_end1-_ZL4tellPKci
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL2oni
	.type	_ZL2oni,%function
	.code	32                              @ @_ZL2oni
_ZL2oni:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end2:
	.size	_ZL2oni, .Lfunc_end2-_ZL2oni
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"pause"
	.size	.L.str, 6

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"handled"
	.size	.L.str.1, 8

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"read"
	.size	.L.str.2, 5

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"sigsuspend"
	.size	.L.str.3, 11

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"grandchild"
	.size	.L.str.4, 11

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"/bin/sleep"
	.size	.L.str.5, 11

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"sleep"
	.size	.L.str.6, 6

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"20"
	.size	.L.str.7, 3

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"exec sleep"
	.size	.L.str.8, 11

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"/bin/cat"
	.size	.L.str.9, 9

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"cat"
	.size	.L.str.10, 4

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"exec cat"
	.size	.L.str.11, 9

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"/bin/sh"
	.size	.L.str.12, 8

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"sh"
	.size	.L.str.13, 3

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"-c"
	.size	.L.str.14, 3

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"trap 'echo trapped; exit 3' ALRM; sleep 0.1; echo late"
	.size	.L.str.15, 55

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"exec sh"
	.size	.L.str.16, 8

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"sleep 0.05; echo ignored"
	.size	.L.str.17, 25

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"ignored"
	.size	.L.str.18, 8

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"while :; do :; done"
	.size	.L.str.19, 20

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"exec loop"
	.size	.L.str.20, 10

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"not inherited"
	.size	.L.str.21, 14

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"left %d\n"
	.size	.L.str.22, 9

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"%s: %d %d "
	.size	.L.str.23, 11

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"signal %d\n"
	.size	.L.str.24, 11

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"exit %d\n"
	.size	.L.str.25, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL2oni
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
