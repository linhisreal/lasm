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
	.file	"jumps.c"
	.globl	climb                           @ -- Begin function climb
	.p2align	2
	.type	climb,%function
	.code	32                              @ @climb
climb:
	.fnstart
@ %bb.0:
	.pad	#64
	sub	sp, sp, #64
	ldr	r2, .LCPI0_0
	mov	r5, r0
	mov	r4, r1
	mov	r0, sp
.LPC0_0:
	add	r2, pc, r2
	mov	r1, #64
	mov	r3, r5
	bl	snprintf
	ldrb	r0, [sp]
	sub	r0, r0, #48
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	ldrd	r0, r1, [r4]
	bl	__aeabi_dadd
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
	cmp	r5, #0
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [r4]
	beq	.LBB0_3
@ %bb.1:
	ldr	r7, .LCPI0_1
	sub	r5, r5, #1
	mov	r6, sp
.LPC0_1:
	add	r7, pc, r7
.LBB0_2:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, #64
	mov	r2, r7
	mov	r3, r5
	bl	snprintf
	ldrb	r0, [sp]
	sub	r0, r0, #48
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	ldrd	r0, r1, [r4]
	bl	__aeabi_dadd
	sub	r5, r5, #1
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
	cmn	r5, #1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [r4]
	bne	.LBB0_2
.LBB0_3:
	ldr	r0, .LCPI0_2
	mov	r1, #42
.LPC0_2:
	add	r0, pc, r0
	bl	longjmp
	.p2align	2
@ %bb.4:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
.LCPI0_2:
	.long	outer-(.LPC0_2+8)
.Lfunc_end0:
	.size	climb, .Lfunc_end0-climb
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	keep                            @ -- Begin function keep
	.p2align	2
	.type	keep,%function
	.code	32                              @ @keep
keep:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	mov	r6, r0
	mov	r0, #0
	mov	r7, r3
	mov	r4, r2
	mov	r2, r0
	mov	r5, r1
	mov	r3, r0
	strd	r2, r3, [sp]
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	bl	_setjmp
	cmp	r0, #0
	beq	.LBB1_2
@ %bb.1:
	ldr	r2, [sp, #48]
	movw	r3, #0
	ldr	r1, [sp, #52]
	mov	r11, #0
	mov	r10, r0
	movt	r3, #16392
	mov	r0, r2
	mov	r2, r11
	bl	__aeabi_dmul
	mov	r8, r0
	mov	r9, r1
	mov	r0, r4
	mov	r1, r7
	mov	r2, r4
	mov	r3, r7
	bl	__aeabi_dadd
	mov	r2, r6
	mov	r3, r5
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_dadd
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [sp, #56]
	movw	r3, #0
	ldr	r1, [sp, #60]
	movt	r3, #16400
	mov	r2, r11
	bl	__aeabi_dmul
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dadd
	mov	r4, r0
	ldr	r0, [sp, #64]
	mov	r5, r1
	add	r0, r0, r0, lsl #2
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dadd
	mov	r4, r0
	ldr	r0, [sp, #68]
	mov	r5, r1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #1
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dadd
	mov	r4, r0
	ldr	r0, [sp, #72]
	mov	r5, r1
	rsb	r0, r0, r0, lsl #3
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dadd
	mov	r4, r0
	ldr	r0, [sp, #76]
	mov	r5, r1
	lsl	r0, r0, #3
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dadd
	mov	r4, r0
	mov	r0, r10
	mov	r5, r1
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dadd
	ldrd	r4, r5, [sp]
	mov	r3, r5
	mov	r2, r4
	bl	__aeabi_dadd
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_2:
	mov	r0, #9
	mov	r1, sp
	bl	climb
	.p2align	2
@ %bb.3:
.LCPI1_0:
	.long	outer-(.LPC1_0+8)
.Lfunc_end1:
	.size	keep, .Lfunc_end1-keep
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	fail                            @ -- Begin function fail
	.p2align	2
	.type	fail,%function
	.code	32                              @ @fail
fail:
	.fnstart
@ %bb.0:
	mov	r1, r0
	ldr	r0, .LCPI2_0
	cmp	r1, #2
.LPC2_0:
	ldr	r0, [pc, r0]
	ldr	r2, .LCPI2_1
	add	r0, r0, #1
.LPC2_1:
	add	r2, pc, r2
	str	r0, [r2]
	bgt	.LBB2_2
@ %bb.1:
	ldr	r0, .LCPI2_2
.LPC2_2:
	add	r0, pc, r0
	bl	_longjmp
.LBB2_2:
	ldr	r0, .LCPI2_3
.LPC2_3:
	add	r0, pc, r0
	bl	longjmp
	.p2align	2
@ %bb.3:
.LCPI2_0:
	.long	depth-(.LPC2_0+8)
.LCPI2_1:
	.long	depth-(.LPC2_1+8)
.LCPI2_2:
	.long	inner-(.LPC2_2+8)
.LCPI2_3:
	.long	outer-(.LPC2_3+8)
.Lfunc_end2:
	.size	fail, .Lfunc_end2-fail
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	leave                           @ -- Begin function leave
	.p2align	2
	.type	leave,%function
	.code	32                              @ @leave
leave:
	.fnstart
@ %bb.0:
	mov	r1, r0
	ldr	r0, .LCPI3_0
.LPC3_0:
	ldr	r0, [pc, r0]
	ldr	r2, .LCPI3_1
	add	r0, r0, #1
.LPC3_1:
	add	r2, pc, r2
	str	r0, [r2]
	ldr	r0, .LCPI3_2
.LPC3_2:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	seen-(.LPC3_0+8)
.LCPI3_1:
	.long	seen-(.LPC3_1+8)
.LCPI3_2:
	.long	around-(.LPC3_2+8)
.Lfunc_end3:
	.size	leave, .Lfunc_end3-leave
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
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#40
	sub	sp, sp, #40
	movw	r0, #0
	movw	r2, #0
	mov	r12, #8
	mov	r1, sp
	mov	lr, #7
	mov	r3, #6
	mov	r5, #5
	movt	r0, #16402
	mov	r4, #0
	movt	r2, #16396
	stmib	r1, {r2, r4}
	mov	r2, r4
	str	r0, [r1, #12]
	mov	r0, r4
	str	r3, [r1, #20]
	movw	r3, #0
	str	r4, [r1]
	movt	r3, #16388
	str	r5, [r1, #16]
	str	lr, [r1, #24]
	str	r12, [r1, #28]
	movw	r1, #0
	movt	r1, #16376
	bl	keep
	mov	r2, r0
	ldr	r0, .LCPI4_0
	mov	r3, r1
.LPC4_0:
	add	r0, pc, r0
	bl	printf
	str	r4, [sp, #36]
	ldr	r0, .LCPI4_1
.LPC4_1:
	add	r0, pc, r0
	bl	setjmp
	mov	r5, r0
	ldr	r0, .LCPI4_2
	mov	r1, r5
.LPC4_2:
	add	r0, pc, r0
	bl	printf
	cmp	r5, #4
	ble	.LBB4_6
@ %bb.1:
	str	r4, [sp, #32]
	ldr	r0, .LCPI4_3
.LPC4_3:
	add	r0, pc, r0
	bl	setjmp
	ldr	r1, [sp, #32]
	cmp	r1, #0
	add	r2, r1, #1
	str	r2, [sp, #32]
	beq	.LBB4_7
@ %bb.2:
	ldr	r3, .LCPI4_4
	mov	r1, r0
.LPC4_4:
	ldr	r3, [pc, r3]
	ldr	r2, [sp, #32]
	ldr	r0, .LCPI4_5
.LPC4_5:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI4_6
	mov	r0, #10
.LPC4_6:
	add	r1, pc, r1
	bl	signal
	ldr	r0, .LCPI4_7
	mov	r1, #1
.LPC4_7:
	add	r0, pc, r0
	bl	__sigsetjmp
	ldr	r2, .LCPI4_8
	mov	r1, r0
.LPC4_8:
	ldr	r2, [pc, r2]
	ldr	r0, .LCPI4_9
.LPC4_9:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI4_10
.LPC4_10:
	ldr	r0, [pc, r0]
	cmp	r0, #2
	bgt	.LBB4_4
@ %bb.3:
	mov	r0, #10
	bl	raise
.LBB4_4:
	ldr	r0, .LCPI4_11
	mov	r1, #0
.LPC4_11:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB4_8
@ %bb.5:
	ldr	r0, .LCPI4_12
.LPC4_12:
	add	r0, pc, r0
	bl	puts
	mov	r0, #0
	add	sp, sp, #40
	pop	{r4, r5, r11, pc}
.LBB4_6:
	ldr	r0, .LCPI4_13
.LPC4_13:
	add	r0, pc, r0
	bl	_setjmp
	mov	r1, r0
	ldr	r0, [sp, #36]
	add	r0, r0, #1
	str	r0, [sp, #36]
	ldr	r2, [sp, #36]
	ldr	r0, .LCPI4_14
.LPC4_14:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #36]
	bl	fail
.LBB4_7:
	ldr	r0, .LCPI4_15
	mov	r1, #0
.LPC4_15:
	add	r0, pc, r0
	bl	longjmp
.LBB4_8:
	ldr	r0, .LCPI4_16
	mov	r1, #7
.LPC4_16:
	add	r0, pc, r0
	bl	__longjmp_chk
	.p2align	2
@ %bb.9:
.LCPI4_0:
	.long	.L.str.1-(.LPC4_0+8)
.LCPI4_1:
	.long	outer-(.LPC4_1+8)
.LCPI4_2:
	.long	.L.str.2-(.LPC4_2+8)
.LCPI4_3:
	.long	outer-(.LPC4_3+8)
.LCPI4_4:
	.long	depth-(.LPC4_4+8)
.LCPI4_5:
	.long	.L.str.4-(.LPC4_5+8)
.LCPI4_6:
	.long	leave-(.LPC4_6+8)
.LCPI4_7:
	.long	around-(.LPC4_7+8)
.LCPI4_8:
	.long	seen-(.LPC4_8+8)
.LCPI4_9:
	.long	.L.str.5-(.LPC4_9+8)
.LCPI4_10:
	.long	seen-(.LPC4_10+8)
.LCPI4_11:
	.long	around-(.LPC4_11+8)
.LCPI4_12:
	.long	.L.str.6-(.LPC4_12+8)
.LCPI4_13:
	.long	inner-(.LPC4_13+8)
.LCPI4_14:
	.long	.L.str.3-(.LPC4_14+8)
.LCPI4_15:
	.long	outer-(.LPC4_15+8)
.LCPI4_16:
	.long	around-(.LPC4_16+8)
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d"
	.size	.L.str, 3

	.type	outer,%object                   @ @outer
	.bss
	.globl	outer
	.p2align	3, 0x0
outer:
	.zero	512
	.size	outer, 512

	.type	depth,%object                   @ @depth
	.globl	depth
	.p2align	2, 0x0
depth:
	.long	0                               @ 0x0
	.size	depth, 4

	.type	inner,%object                   @ @inner
	.globl	inner
	.p2align	3, 0x0
inner:
	.zero	512
	.size	inner, 512

	.type	seen,%object                    @ @seen
	.globl	seen
	.p2align	2, 0x0
seen:
	.long	0                               @ 0x0
	.size	seen, 4

	.type	around,%object                  @ @around
	.globl	around
	.p2align	3, 0x0
around:
	.zero	512
	.size	around, 512

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"%g\n"
	.size	.L.str.1, 4

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"outer %d\n"
	.size	.L.str.2, 10

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"  inner %d turn %d\n"
	.size	.L.str.3, 20

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d %d %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"signal %d seen %d\n"
	.size	.L.str.5, 19

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"done"
	.size	.L.str.6, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym leave
	.addrsig_sym outer
	.addrsig_sym inner
	.addrsig_sym seen
	.addrsig_sym around
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
