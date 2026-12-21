# exit: 142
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
	.file	"waits.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5}
	push	{r4, r5}
	.pad	#488
	sub	sp, sp, #488
	add	r0, sp, #480
	mov	r9, #0
	strb	r9, [sp, #479]
	bl	pipe
	ldr	r0, [sp, #480]
	add	r6, sp, #452
	str	r0, [sp, #452]
	movw	r0, #1
	movt	r0, #9
	ldr	r1, [sp, #484]
	str	r0, [sp, #472]
	mov	r0, #4
	str	r0, [sp, #464]
	mvn	r0, #0
	mov	r5, #1
	str	r1, [sp, #460]
	str	r0, [sp, #468]
	mov	r0, r6
	mov	r1, #3
	mov	r2, #0
	str	r5, [sp, #456]
	bl	poll
	ldr	r4, .LCPI0_0
	mov	r1, r0
.LPC0_0:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	add	lr, sp, #256
	ldrsh	r1, [lr, #202]
	ldrsh	r2, [lr, #210]
	ldrsh	r3, [lr, #218]
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	mov	r1, #1
	mov	r2, #20
	bl	poll
	ldr	r8, .LCPI0_2
	mov	r1, r0
.LPC0_2:
	add	r8, pc, r8
	mov	r0, r8
	bl	printf
	ldr	r0, [sp, #484]
	mov	r2, #1
	ldr	r1, .LCPI0_3
.LPC0_3:
	add	r1, pc, r1
	bl	write
	mov	r0, r6
	mov	r1, #1
	mvn	r2, #0
	bl	poll
	mov	r1, r0
	mov	r0, r4
	bl	printf
	add	lr, sp, #256
	mov	r0, r8
	ldrsh	r1, [lr, #202]
	bl	printf
	add	r6, sp, #320
	mov	r1, #0
	mov	r2, #128
	mov	r0, r6
	bl	memset
	add	r7, sp, #192
	mov	r1, #0
	mov	r2, #128
	mov	r0, r7
	bl	memset
	ldr	r0, [sp, #480]
	ldr	r1, [sp, #484]
	str	r9, [sp]
	asr	r2, r0, #31
	add	r2, r0, r2, lsr #27
	and	r0, r0, #31
	asr	r2, r2, #5
	ldr	r3, [r6, r2, lsl #2]
	orr	r0, r3, r5, lsl r0
	str	r0, [r6, r2, lsl #2]
	asr	r0, r1, #31
	add	r0, r1, r0, lsr #27
	and	r3, r1, #31
	asr	r0, r0, #5
	ldr	r2, [r7, r0, lsl #2]
	orr	r2, r2, r5, lsl r3
	str	r2, [r7, r0, lsl #2]
	add	r0, r1, #1
	mov	r1, r6
	mov	r2, r7
	mov	r3, #0
	bl	select
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, [sp, #480]
	ldr	r1, [sp, #320]
	ldr	r2, [sp, #484]
	sub	r0, r1, r5, lsl r0
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, [sp, #192]
	sub	r0, r0, r5, lsl r2
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	add	lr, sp, #256
	ldr	r0, [sp, #480]
	add	r1, lr, #223
	mov	r2, #1
	bl	read
	movw	r0, #10000
	add	r1, sp, #184
	str	r0, [sp, #188]
	mov	r2, #0
	ldr	r0, [sp, #480]
	mov	r3, #0
	str	r1, [sp]
	mov	r1, r6
	add	r0, r0, #1
	str	r9, [sp, #184]
	bl	select
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, [sp, #320]
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r8
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_7
@ %bb.1:
	add	lr, sp, #256
	mov	r6, r0
	mov	r1, #1
	mvn	r2, #0
	strh	r5, [lr, #200]
	add	r5, sp, #452
	mov	r0, r5
	bl	poll
	ldr	r4, .LCPI0_5
	mov	r1, r0
.LPC0_5:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	add	lr, sp, #256
	ldr	r0, [sp, #480]
	add	r1, lr, #223
	mov	r2, #1
	bl	read
	ldrb	r1, [sp, #479]
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	mov	r1, #0
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #484]
	bl	close
	mov	r0, r5
	mov	r1, #1
	mvn	r2, #0
	bl	poll
	mov	r1, r0
	mov	r0, r4
	bl	printf
	add	lr, sp, #256
	ldrsh	r1, [lr, #202]
	ldr	r6, .LCPI0_7
.LPC0_7:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	ldr	r0, [sp, #480]
	bl	close
	mov	r0, r5
	mov	r1, #1
	mov	r2, #0
	bl	poll
	mov	r1, r0
	mov	r0, r4
	bl	printf
	add	lr, sp, #256
	mov	r0, r6
	ldrsh	r1, [lr, #202]
	bl	printf
	ldr	r1, .LCPI0_8
	mov	r0, #14
.LPC0_8:
	add	r1, pc, r1
	bl	signal
	mov	r0, #100
	bl	alarm
	mov	r1, r0
	mov	r0, r4
	bl	printf
	mov	r0, #50
	bl	alarm
	mov	r1, r0
	mov	r0, r4
	bl	printf
	mov	r0, #0
	bl	alarm
	mov	r1, r0
	mov	r0, r6
	bl	printf
	movw	r0, #20000
	mov	r1, #0
	bl	ualarm
	bl	pause
	mov	r1, r0
	mov	r0, r4
	bl	printf
	bl	__errno_location
	ldr	r1, [r0]
	ldr	r2, .LCPI0_9
.LPC0_9:
	ldr	r2, [pc, r2]
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_11
	mov	r0, #0
	mov	r2, #0
.LPC0_11:
	add	r1, pc, r1
	bl	setitimer
.LBB0_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_12
.LPC0_12:
	ldr	r0, [pc, r0]
	cmp	r0, #4
	blt	.LBB0_2
@ %bb.3:
	add	r1, sp, #168
	mov	r0, #0
	mov	r4, #0
	bl	getitimer
	add	r3, sp, #172
	movw	r0, #5001
	ldm	r3, {r1, r2, r3}
	cmp	r3, r0
	clz	r2, r2
	mov	r0, #0
	movwlt	r0, #1
	lsr	r2, r2, #5
	and	r2, r2, r0
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	add	r1, sp, #152
	mov	r0, #0
	mov	r2, #0
	str	r4, [sp, #152]
	str	r4, [sp, #156]
	str	r4, [sp, #160]
	str	r4, [sp, #164]
	bl	setitimer
	ldr	r5, .LCPI0_14
	movw	r0, #15000
.LPC0_14:
	ldr	r5, [pc, r5]
	bl	usleep
	ldr	r0, .LCPI0_15
.LPC0_15:
	ldr	r0, [pc, r0]
	sub	r0, r0, r5
	ldr	r5, .LCPI0_16
	clz	r0, r0
.LPC0_16:
	add	r5, pc, r5
	lsr	r1, r0, #5
	mov	r0, r5
	bl	printf
	movw	r0, #20000
	mov	r1, #0
	bl	ualarm
	mov	r0, #0
	mov	r1, #0
	mvn	r2, #0
	bl	poll
	ldr	r6, .LCPI0_17
	mov	r1, r0
.LPC0_17:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	bl	__errno_location
	ldr	r1, [r0]
	mov	r0, r5
	bl	printf
	movw	r0, #20000
	mov	r1, #0
	bl	ualarm
	mov	r0, #0
	mov	r1, #0
	movw	r2, #5000
	bl	poll
	mov	r1, r0
	mov	r0, r5
	bl	printf
	add	r7, sp, #88
	mov	r1, #0
	mov	r2, #64
	mov	r0, r7
	bl	memset
	ldr	r0, .LCPI0_18
	mov	r1, #0
.LPC0_18:
	add	r0, pc, r0
	bl	open
	mov	r1, r7
	mov	r2, #64
	mov	r5, r0
	bl	read
	mov	r1, r0
	mov	r0, r6
	bl	printf
	ldrb	r1, [sp, #88]
	mov	r0, #1
.LBB0_4:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r7, r0]
	add	r0, r0, #1
	cmp	r2, r1
	orrne	r4, r4, #1
	cmp	r0, #64
	bne	.LBB0_4
@ %bb.5:
	ldr	r6, .LCPI0_19
	mov	r1, r4
.LPC0_19:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	bl	getuid
	mov	r4, r0
	add	r0, sp, #8
	mov	r1, #80
	bl	gethostname
	mov	r2, r0
	ldr	r0, .LCPI0_20
	mov	r1, r4
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	bl	isatty
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, #14
	mov	r1, #0
	bl	signal
	mov	r0, #0
	bl	fflush
	movw	r0, #10000
	mov	r1, #0
	bl	ualarm
.LBB0_6:                                @ =>This Inner Loop Header: Depth=1
	b	.LBB0_6
.LBB0_7:
	movw	r0, #20000
	bl	usleep
	ldr	r0, [sp, #484]
	mov	r2, #1
	ldr	r1, .LCPI0_21
.LPC0_21:
	add	r1, pc, r1
	bl	write
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.8:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.2-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.3-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.4-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.6-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.2-(.LPC0_7+8)
.LCPI0_8:
	.long	ring-(.LPC0_8+8)
.LCPI0_9:
	.long	rang-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.4-(.LPC0_10+8)
.LCPI0_11:
	.long	.L__const.main.often-(.LPC0_11+8)
.LCPI0_12:
	.long	rang-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.4-(.LPC0_13+8)
.LCPI0_14:
	.long	rang-(.LPC0_14+8)
.LCPI0_15:
	.long	rang-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.2-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.7-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.2-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.8-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.5-(.LPC0_21+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function ring
	.type	ring,%function
	.code	32                              @ @ring
ring:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI1_0
	cmp	r0, #14
.LPC1_0:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI1_1
	addeq	r1, r1, #1
.LPC1_1:
	add	r0, pc, r0
	str	r1, [r0]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	rang-(.LPC1_0+8)
.LCPI1_1:
	.long	rang-(.LPC1_1+8)
.Lfunc_end1:
	.size	ring, .Lfunc_end1-ring
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d "
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%d %d %d\n"
	.size	.L.str.1, 10

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"%d\n"
	.size	.L.str.2, 4

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"x"
	.size	.L.str.3, 2

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"c"
	.size	.L.str.5, 2

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%c\n"
	.size	.L.str.6, 4

	.type	rang,%object                    @ @rang
	.local	rang
	.comm	rang,4,4
	.type	.L__const.main.often,%object    @ @__const.main.often
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	2, 0x0
.L__const.main.often:
	.long	0                               @ 0x0
	.long	5000                            @ 0x1388
	.long	0                               @ 0x0
	.long	5000                            @ 0x1388
	.size	.L__const.main.often, 16

	.type	.L.str.7,%object                @ @.str.7
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.7:
	.asciz	"/dev/urandom"
	.size	.L.str.7, 13

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%u %d "
	.size	.L.str.8, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym ring
	.addrsig_sym rang
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
