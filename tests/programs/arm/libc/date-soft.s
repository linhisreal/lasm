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
	.file	"date.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#292
	sub	sp, sp, #292
	mov	r8, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	ldr	r1, [r0, r8]!
	str	r1, [sp, #36]                   @ 4-byte Spill
	bl	gmtime
	add	r12, sp, #40
	ldm	r0!, {r2, r3, r4, r5, r7}
	mov	r1, r12
	stm	r1!, {r2, r3, r4, r5, r7}
	ldm	r0, {r2, r3, r4, r5, r6, r7}
	stm	r1, {r2, r3, r4, r5, r6, r7}
	ldr	r0, [sp, #56]
	str	r0, [sp, #32]                   @ 4-byte Spill
	mov	r0, r12
	ldr	r5, [sp, #60]
	ldr	r6, [sp, #40]
	ldr	r11, [sp, #44]
	ldr	r10, [sp, #48]
	ldr	r4, [sp, #52]
	ldr	r9, [sp, #64]
	ldr	r7, [sp, #68]
	bl	timegm
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	mov	r3, r4
	stm	sp, {r10, r11}
	sub	r0, r0, r1
	clz	r0, r0
	str	r6, [sp, #8]
	str	r9, [sp, #12]
	mov	r1, r5
	lsr	r0, r0, #5
	str	r7, [sp, #16]
	str	r0, [sp, #20]
	ldr	r0, .LCPI0_1
	ldr	r2, [sp, #32]                   @ 4-byte Reload
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	ldr	r2, .LCPI0_2
	add	r4, sp, #92
	add	r5, sp, #40
	mov	r1, #200
.LPC0_2:
	add	r2, pc, r2
	mov	r0, r4
	mov	r3, r5
	bl	strftime
	mov	r0, r4
	bl	puts
	ldr	r2, .LCPI0_3
	mov	r0, r4
	mov	r1, #200
	mov	r3, r5
.LPC0_3:
	add	r2, pc, r2
	bl	strftime
	mov	r0, r4
	bl	puts
	add	r8, r8, #4
	cmp	r8, #32
	bne	.LBB0_1
@ %bb.2:
	mov	r0, #0
	add	r4, sp, #40
	str	r0, [sp, #80]
	str	r0, [sp, #76]
	str	r0, [sp, #72]
	str	r0, [sp, #68]
	str	r0, [sp, #64]
	mov	r0, #123
	str	r0, [sp, #60]
	mov	r0, #13
	str	r0, [sp, #56]
	mov	r0, #31
	str	r0, [sp, #52]
	mov	r0, #50
	str	r0, [sp, #48]
	mvn	r0, #2
	str	r0, [sp, #44]
	mov	r0, #75
	str	r0, [sp, #40]
	mov	r0, r4
	bl	mktime
	mov	r5, r0
	mov	r0, r4
	bl	asctime
	mov	r2, r0
	ldr	r0, .LCPI0_4
	mov	r1, r5
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	add	r5, r0, #12
	mov	r0, r5
	bl	ctime
	mov	r1, r0
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	mov	r1, r4
	bl	localtime_r
	ldr	r2, .LCPI0_7
	add	r5, sp, #92
	mov	r1, #200
	mov	r3, r4
.LPC0_7:
	add	r2, pc, r2
	mov	r0, r5
	bl	strftime
	mov	r1, r0
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	ldr	r2, .LCPI0_9
	add	r0, sp, #88
	mov	r1, #4
	mov	r3, r4
.LPC0_9:
	add	r2, pc, r2
	bl	strftime
	mov	r2, r0
	ldr	r0, .LCPI0_10
	mov	r1, r5
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #292
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.3:
.LCPI0_0:
	.long	main.times-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.1-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.2-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.3-(.LPC0_4+8)
.LCPI0_5:
	.long	main.times-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.4-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.6-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.5-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.8-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.7-(.LPC0_10+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	main.times,%object              @ @main.times
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
main.times:
	.long	0                               @ 0x0
	.long	4294967295                      @ 0xffffffff
	.long	951782400                       @ 0x38bb0c00
	.long	1709210096                      @ 0x65e079f0
	.long	1735603200                      @ 0x67733400
	.long	2147483647                      @ 0x7fffffff
	.long	2147483648                      @ 0x80000000
	.long	3060399406                      @ 0xb669fd2e
	.size	main.times, 32

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d-%d-%d %d:%d:%d %d %d %d\n"
	.size	.L.str, 28

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%a %A %b %B %C %d %D %e %F %g %G %H %I %j %k %l %m %M %p %P %r"
	.size	.L.str.1, 63

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"%R %s %S %T %u %U %V %w %W %x %X %y %Y %z %% %c"
	.size	.L.str.2, 48

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%ld %s"
	.size	.L.str.3, 7

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%s"
	.size	.L.str.4, 3

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%d"
	.size	.L.str.5, 3

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"[%-d|%_m|%5Y|%^a|%#p|%010j|%Ey]"
	.size	.L.str.6, 32

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	" %s %d\n"
	.size	.L.str.7, 8

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%Y"
	.size	.L.str.8, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym main.times
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
