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
	.file	"overflow.c"
	.globl	si                              @ -- Begin function si
	.p2align	2
	.type	si,%function
	.code	32                              @ @si
si:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r0
	mov	r0, #5
	str	r0, [sp, #4]
	movw	r0, #19923
	movt	r0, #4194
	mov	r4, r1
	smmul	r0, r1, r0
	asr	r1, r0, #6
	add	r9, r1, r0, lsr #31
	add	r0, r5, r5, lsr #31
	asr	r6, r0, #1
	add	r0, r4, r4, lsr #31
	asr	r7, r0, #1
	mov	r0, r6
	mov	r1, r7
	bl	__addvsi3
	mov	r8, r0
	mov	r0, r6
	mov	r1, r7
	bl	__subvsi3
	mov	r6, r0
	mov	r0, #1000
	mls	r1, r9, r0, r4
	asr	r0, r5, #31
	add	r0, r5, r0, lsr #16
	asr	r0, r0, #16
	bl	__mulvsi3
	mov	r3, r0
	ldr	r0, .LCPI0_0
	mov	r1, r8
	mov	r2, r6
.LPC0_0:
	add	r0, pc, r0
	bl	printf
	movw	r7, #21846
	movt	r7, #21845
	smmul	r0, r5, r7
	add	r0, r0, r0, lsr #31
	bl	__negvsi2
	mov	r6, r0
	smmul	r0, r4, r7
	add	r0, r0, r0, lsr #31
	bl	__absvsi2
	mov	r2, r0
	ldr	r0, .LCPI0_1
	mov	r1, r6
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	add	r2, sp, #4
	mov	r0, r5
	mov	r1, r4
	bl	__mulosi4
	mov	r1, r0
	ldr	r2, [sp, #4]
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.2-(.LPC0_2+8)
.Lfunc_end0:
	.size	si, .Lfunc_end0-si
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	di                              @ -- Begin function di
	.p2align	2
	.type	di,%function
	.code	32                              @ @di
di:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	mov	r11, r0
	mov	r0, #5
	str	r0, [sp, #24]
	adds	r0, r11, r1, lsr #31
	mov	r6, r1
	adc	r1, r1, #0
	mov	r4, r3
	mov	r10, r2
	asrs	r5, r1, #1
	rrx	r7, r0
	adds	r0, r2, r3, lsr #31
	adc	r1, r3, #0
	asrs	r8, r1, #1
	rrx	r9, r0
	mov	r0, r7
	mov	r1, r5
	mov	r2, r9
	mov	r3, r8
	bl	__addvdi3
	str	r0, [sp, #20]                   @ 4-byte Spill
	mov	r0, r7
	str	r1, [sp, #16]                   @ 4-byte Spill
	mov	r1, r5
	mov	r2, r9
	mov	r3, r8
	bl	__subvdi3
	mov	r5, r0
	mov	r7, r1
	mov	r0, r10
	mov	r1, r4
	mov	r2, #1000
	mov	r3, #0
	bl	__aeabi_ldivmod
	adds	r0, r11, r6, asr #31
	adc	r0, r6, #0
	asr	r1, r0, #31
	bl	__mulvdi3
	stm	sp, {r5, r7}
	str	r0, [sp, #8]
	str	r1, [sp, #12]
	ldr	r0, .LCPI1_0
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	ldr	r3, [sp, #16]                   @ 4-byte Reload
.LPC1_0:
	add	r0, pc, r0
	bl	printf
	mov	r0, r11
	mov	r1, r6
	mov	r2, #3
	mov	r3, #0
	bl	__aeabi_ldivmod
	bl	__negvdi2
	mov	r5, r0
	mov	r7, r1
	mov	r0, r10
	mov	r1, r4
	mov	r2, #3
	mov	r3, #0
	bl	__aeabi_ldivmod
	bl	__absvdi2
	strd	r0, r1, [sp]
	mov	r2, r5
	ldr	r0, .LCPI1_1
	mov	r3, r7
.LPC1_1:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #24
	str	r0, [sp]
	mov	r0, r11
	mov	r1, r6
	mov	r2, r10
	mov	r3, r4
	bl	__mulodi4
	mov	r2, r0
	ldr	r0, [sp, #24]
	str	r0, [sp]
	mov	r3, r1
	ldr	r0, .LCPI1_2
.LPC1_2:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	.L.str.3-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.4-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.5-(.LPC1_2+8)
.Lfunc_end1:
	.size	di, .Lfunc_end1-di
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
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	ldr	r7, .LCPI2_0
	movw	r8, #17767
	movw	r9, #52719
	movw	r11, #0
.LPC2_0:
	add	r7, pc, r7
	movt	r8, #291
	movt	r9, #35243
	mov	r4, #0
	movt	r11, #65535
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r6, r7
	mov	r1, #0
	ldr	r5, [r6, r4]!
	mov	r0, r5
	bl	si
	ldr	r6, [r6, #4]
	mov	r0, r5
	mov	r2, #0
	mov	r3, #0
	mov	r1, r6
	bl	di
	mov	r0, r5
	mvn	r1, #0
	bl	si
	mov	r0, r5
	mov	r1, r6
	mvn	r2, #0
	mvn	r3, #0
	bl	di
	mov	r0, r5
	mvn	r1, #-2147483648
	bl	si
	mov	r0, r5
	mov	r1, r6
	mvn	r2, #-2147483648
	mov	r3, #0
	bl	di
	mov	r0, r5
	mov	r1, r9
	bl	si
	mov	r0, r5
	mov	r1, r6
	mov	r2, r9
	mov	r3, r8
	bl	di
	mov	r0, r5
	mov	r1, #0
	bl	si
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	mov	r3, #-2147483648
	bl	di
	mov	r0, r5
	mov	r1, r11
	bl	si
	mov	r0, r5
	mov	r1, r6
	mov	r2, r11
	mvn	r3, #0
	bl	di
	add	r4, r4, #8
	cmp	r4, #88
	bne	.LBB2_1
@ %bb.2:
	mov	r0, #0
	bl	__clrsbsi2
	mov	r6, r0
	mov	r0, #0
	mov	r1, #0
	bl	__clrsbdi2
	mov	r5, r0
	mov	r0, #0
	mov	r1, #0
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r1, r6
	ldr	r4, .LCPI2_1
	mov	r2, r5
.LPC2_1:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	mov	r0, #1
	bl	__clrsbsi2
	mov	r5, r0
	mov	r0, #1
	mov	r1, #0
	bl	__clrsbdi2
	mov	r6, r0
	mov	r0, #0
	mov	r1, #0
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	mvn	r0, #0
	bl	__clrsbsi2
	mov	r5, r0
	mvn	r0, #0
	mvn	r1, #0
	bl	__clrsbdi2
	mov	r6, r0
	mov	r0, #0
	mov	r1, #0
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	mov	r0, #7
	bl	__clrsbsi2
	mov	r5, r0
	mov	r0, #7
	mov	r1, #0
	bl	__clrsbdi2
	mov	r6, r0
	mov	r0, #3
	mov	r1, #0
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	mvn	r0, #-2147483648
	bl	__clrsbsi2
	mov	r5, r0
	mvn	r0, #-2147483648
	mov	r1, #0
	bl	__clrsbdi2
	mov	r6, r0
	mvn	r0, #-1073741824
	mov	r1, #0
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	mov	r0, #-2147483648
	bl	__clrsbsi2
	mov	r7, #-2147483648
	sub	r6, r7, #-2147483647
	mov	r10, r0
	mov	r0, #-2147483648
	mov	r1, r6
	bl	__clrsbdi2
	mov	r5, r0
	mov	r0, #-1073741824
	mov	r1, r6
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r10
	mov	r2, r5
	bl	printf
	mov	r0, r9
	bl	__clrsbsi2
	mov	r5, r0
	mov	r0, r9
	mov	r1, r8
	bl	__clrsbdi2
	movw	r1, #41651
	mov	r6, r0
	movw	r0, #59127
	movt	r1, #145
	movt	r0, #50389
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	mvn	r0, #0
	bl	__clrsbsi2
	mov	r5, r0
	mvn	r0, #0
	mvn	r1, #-2147483648
	bl	__clrsbdi2
	mov	r6, r0
	mvn	r0, #0
	mvn	r1, #-1073741824
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	mov	r0, #0
	bl	__clrsbsi2
	mov	r5, r0
	mov	r0, #0
	mov	r1, #-2147483648
	bl	__clrsbdi2
	add	r1, r7, #1073741824
	mov	r6, r0
	mov	r0, #0
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	movw	r0, #46341
	bl	__clrsbsi2
	mov	r5, r0
	movw	r0, #46341
	mov	r1, #0
	bl	__clrsbdi2
	mov	r6, r0
	movw	r0, #23170
	mov	r1, #0
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	mov	r0, r11
	bl	__clrsbsi2
	mov	r5, r0
	mov	r0, r11
	mvn	r1, #0
	bl	__clrsbdi2
	mov	r6, r0
	adds	r0, r11, #32768
	mvn	r1, #0
	adc	r1, r1, #0
	bl	__negdi2
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	printf
	mov	r0, #0
	bl	fflush
	mov	r0, #1073741824
	mov	r1, #2
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	b	__mulvsi3
	.p2align	2
@ %bb.3:
.LCPI2_0:
	.long	main.v-(.LPC2_0+8)
.LCPI2_1:
	.long	.L.str.6-(.LPC2_1+8)
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d %d %d "
	.size	.L.str, 10

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%d %d "
	.size	.L.str.1, 7

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"%d %d\n"
	.size	.L.str.2, 7

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%lld %lld %lld "
	.size	.L.str.3, 16

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%lld %lld "
	.size	.L.str.4, 11

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%lld %d\n"
	.size	.L.str.5, 9

	.type	main.v,%object                  @ @main.v
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
main.v:
	.long	0                               @ 0x0
	.long	0
	.long	1                               @ 0x1
	.long	0
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	7                               @ 0x7
	.long	0
	.long	2147483647                      @ 0x7fffffff
	.long	0
	.long	2147483648                      @ 0xffffffff80000000
	.long	4294967295
	.long	2309737967                      @ 0x123456789abcdef
	.long	19088743
	.long	4294967295                      @ 0x7fffffffffffffff
	.long	2147483647
	.long	0                               @ 0x8000000000000000
	.long	2147483648
	.long	46341                           @ 0xb505
	.long	0
	.long	4294901760                      @ 0xffffffffffff0000
	.long	4294967295
	.size	main.v, 88

	.type	.L.str.6,%object                @ @.str.6
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.6:
	.asciz	"%d %d %lld\n"
	.size	.L.str.6, 12

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
