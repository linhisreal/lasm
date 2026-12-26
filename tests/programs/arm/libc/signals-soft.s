# exit: 134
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
	.file	"signals.c"
	.globl	nested                          @ -- Begin function nested
	.p2align	2
	.type	nested,%function
	.code	32                              @ @nested
nested:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, .LCPI0_0
	mov	r3, r4
.LPC0_0:
	ldr	r0, [pc, r0]
	ldr	r5, .LCPI0_1
	add	r1, r0, #1
.LPC0_1:
	add	r5, pc, r5
	str	r1, [r5]
	lsl	r1, r0, #1
	ldr	r0, .LCPI0_2
	ldr	r2, .LCPI0_3
.LPC0_2:
	add	r0, pc, r0
.LPC0_3:
	add	r2, pc, r2
	bl	printf
	cmp	r4, #10
	bne	.LBB0_3
@ %bb.1:
	ldr	r0, .LCPI0_4
.LPC0_4:
	ldr	r0, [pc, r0]
	ldr	r2, .LCPI0_5
	cmp	r0, #1
	add	r1, r0, #1
.LPC0_5:
	add	r2, pc, r2
	str	r1, [r2]
	bgt	.LBB0_3
@ %bb.2:
	mov	r0, #10
	bl	raise
	mov	r0, #12
	bl	raise
.LBB0_3:
	ldr	r0, .LCPI0_6
	mov	r3, r4
.LPC0_6:
	ldr	r0, [pc, r0]
	sub	r0, r0, #1
	str	r0, [r5]
	lsl	r1, r0, #1
	ldr	r0, .LCPI0_7
	ldr	r2, .LCPI0_8
.LPC0_7:
	add	r0, pc, r0
.LPC0_8:
	add	r2, pc, r2
	pop	{r4, r5, r11, lr}
	b	printf
	.p2align	2
@ %bb.4:
.LCPI0_0:
	.long	level-(.LPC0_0+8)
.LCPI0_1:
	.long	level-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.1-(.LPC0_3+8)
.LCPI0_4:
	.long	raised-(.LPC0_4+8)
.LCPI0_5:
	.long	raised-(.LPC0_5+8)
.LCPI0_6:
	.long	level-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.2-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.1-(.LPC0_8+8)
.Lfunc_end0:
	.size	nested, .Lfunc_end0-nested
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	told                            @ -- Begin function told
	.p2align	2
	.type	told,%function
	.code	32                              @ @told
told:
	.fnstart
@ %bb.0:
	mov	r12, r0
	ldr	r0, [r1, #8]
	ldr	r2, [r1]
	mov	r1, r12
	add	r0, r0, #6
	clz	r0, r0
	lsr	r3, r0, #5
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	b	printf
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	.L.str.3-(.LPC1_0+8)
.Lfunc_end1:
	.size	told, .Lfunc_end1-told
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	last                            @ -- Begin function last
	.p2align	2
	.type	last,%function
	.code	32                              @ @last
last:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	mov	r1, r0
	ldr	r0, .LCPI2_0
.LPC2_0:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	pop	{r11, lr}
	b	fflush
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	.L.str.4-(.LPC2_0+8)
.Lfunc_end2:
	.size	last, .Lfunc_end2-last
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
	.save	{r4, r5}
	push	{r4, r5}
	.pad	#672
	sub	sp, sp, #672
	ldr	r11, .LCPI3_0
	mov	r0, #10
.LPC3_0:
	add	r11, pc, r11
	mov	r1, r11
	bl	signal
	clz	r4, r0
	mov	r0, #12
	mov	r1, r11
	bl	signal
	ldr	r10, .LCPI3_1
	clz	r0, r0
	lsr	r1, r4, #5
.LPC3_1:
	add	r10, pc, r10
	lsr	r2, r0, #5
	mov	r0, r10
	bl	printf
	mov	r0, #10
	mov	r1, r11
	bl	signal
	ldr	r9, .LCPI3_2
	sub	r0, r0, r11
	clz	r0, r0
.LPC3_2:
	add	r9, pc, r9
	lsr	r1, r0, #5
	mov	r0, r9
	bl	printf
	mov	r0, #10
	bl	raise
	ldr	r1, .LCPI3_3
	add	r7, sp, #144
	mov	r2, #140
.LPC3_3:
	add	r1, pc, r1
	mov	r0, r7
	bl	memcpy
	add	r4, sp, #4
	mov	r0, #12
	mov	r1, r7
	mov	r2, r4
	bl	sigaction
	mov	r1, r0
	ldr	r0, .LCPI3_4
.LPC3_4:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #4]
	sub	r0, r0, r11
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI3_5
.LPC3_5:
	add	r0, pc, r0
	bl	printf
	mov	r0, #12
	bl	raise
	mov	r0, #-2147483644
	mov	r1, r7
	str	r0, [sp, #276]
	mov	r0, #12
	mov	r2, #0
	bl	sigaction
	bl	getpid
	mov	r1, #12
	bl	kill
	mov	r0, #12
	mov	r1, #0
	mov	r2, r4
	bl	sigaction
	ldr	r0, [sp, #4]
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r9
	bl	printf
	add	r7, sp, #544
	mov	r0, r7
	bl	sigemptyset
	mov	r0, r7
	mov	r1, #10
	bl	sigaddset
	mov	r0, r7
	mov	r1, #40
	bl	sigaddset
	mov	r0, r7
	mov	r1, #10
	bl	sigismember
	mov	r4, r0
	mov	r0, r7
	mov	r1, #11
	bl	sigismember
	mov	r6, r0
	mov	r0, r7
	mov	r1, #40
	bl	sigismember
	ldr	r8, .LCPI3_6
	mov	r3, r0
	mov	r1, r4
	mov	r2, r6
.LPC3_6:
	add	r8, pc, r8
	mov	r0, r8
	bl	printf
	mov	r0, r7
	mov	r1, #0
	bl	sigaddset
	mov	r4, r0
	bl	__errno_location
	ldr	r2, [r0]
	mov	r0, r10
	mov	r1, r4
	bl	printf
	mov	r0, #40
	mov	r1, r11
	bl	signal
	mov	r0, #0
	mov	r1, r7
	mov	r2, #0
	bl	sigprocmask
	mov	r1, r0
	mov	r0, r9
	bl	printf
	mov	r0, #10
	bl	raise
	mov	r0, #40
	bl	raise
	mov	r0, #10
	bl	raise
	add	r4, sp, #288
	mov	r0, r4
	bl	sigpending
	mov	r0, r4
	mov	r1, #10
	bl	sigismember
	mov	r6, r0
	mov	r0, r4
	mov	r1, #11
	bl	sigismember
	mov	r5, r0
	mov	r0, r4
	mov	r1, #40
	bl	sigismember
	mov	r3, r0
	ldr	r0, .LCPI3_7
	mov	r1, r6
	mov	r2, r5
.LPC3_7:
	add	r0, pc, r0
	bl	printf
	mov	r0, r7
	mov	r1, #40
	bl	sigdelset
	add	r5, sp, #416
	mov	r0, #1
	mov	r1, r7
	mov	r2, r5
	bl	sigprocmask
	mov	r0, r5
	mov	r1, #10
	bl	sigismember
	mov	r6, r0
	mov	r0, r5
	mov	r1, #40
	bl	sigismember
	mov	r2, r0
	mov	r0, r10
	mov	r1, r6
	bl	printf
	mov	r0, #40
	mov	r1, #1
	bl	signal
	mov	r0, r4
	bl	sigpending
	mov	r0, r4
	mov	r1, #40
	bl	sigismember
	mov	r1, r0
	ldr	r0, .LCPI3_8
.LPC3_8:
	add	r0, pc, r0
	bl	printf
	mov	r0, #9
	mov	r1, r11
	bl	signal
	add	r0, r0, #1
	clz	r0, r0
	lsr	r4, r0, #5
	bl	__errno_location
	ldr	r2, [r0]
	mov	r0, r10
	mov	r1, r4
	bl	printf
	mov	r0, #17
	bl	raise
	mov	r4, r0
	mov	r0, #0
	bl	raise
	mov	r5, r0
	mov	r0, #99
	bl	raise
	mov	r3, r0
	mov	r0, r8
	mov	r1, r4
	mov	r2, r5
	bl	printf
	mov	r0, #15
	mov	r1, #1
	bl	signal
	mov	r0, #15
	bl	raise
	mov	r1, r0
	mov	r0, r9
	bl	printf
	ldr	r1, .LCPI3_9
	mov	r0, #6
.LPC3_9:
	add	r1, pc, r1
	bl	signal
	bl	abort
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	nested-(.LPC3_0+8)
.LCPI3_1:
	.long	.L.str.5-(.LPC3_1+8)
.LCPI3_2:
	.long	.L.str.6-(.LPC3_2+8)
.LCPI3_3:
	.long	.L__const.main.a-(.LPC3_3+8)
.LCPI3_4:
	.long	.L.str.7-(.LPC3_4+8)
.LCPI3_5:
	.long	.L.str.8-(.LPC3_5+8)
.LCPI3_6:
	.long	.L.str.9-(.LPC3_6+8)
.LCPI3_7:
	.long	.L.str.10-(.LPC3_7+8)
.LCPI3_8:
	.long	.L.str.11-(.LPC3_8+8)
.LCPI3_9:
	.long	last-(.LPC3_9+8)
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%*s> %d\n"
	.size	.L.str, 9

	.type	level,%object                   @ @level
	.bss
	.globl	level
	.p2align	2, 0x0
level:
	.long	0                               @ 0x0
	.size	level, 4

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.zero	1
	.size	.L.str.1, 1

	.type	raised,%object                  @ @raised
	.bss
	.globl	raised
	.p2align	2, 0x0
raised:
	.long	0                               @ 0x0
	.size	raised, 4

	.type	.L.str.2,%object                @ @.str.2
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.2:
	.asciz	"%*s< %d\n"
	.size	.L.str.2, 9

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"told %d %d %d\n"
	.size	.L.str.3, 15

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"last %d\n"
	.size	.L.str.4, 9

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%d %d\n"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L__const.main.a,%object        @ @__const.main.a
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.L__const.main.a:
	.long	told
	.zero	128
	.long	4                               @ 0x4
	.long	0
	.size	.L__const.main.a, 140

	.type	.L.str.7,%object                @ @.str.7
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.7:
	.asciz	"%d"
	.size	.L.str.7, 3

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	" %d\n"
	.size	.L.str.8, 5

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%d %d %d\n"
	.size	.L.str.9, 10

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"waiting %d %d %d\n"
	.size	.L.str.10, 18

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"waiting %d\n"
	.size	.L.str.11, 12

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym nested
	.addrsig_sym told
	.addrsig_sym last
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
