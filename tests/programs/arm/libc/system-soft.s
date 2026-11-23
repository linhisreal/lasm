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
	.file	"system.c"
	.globl	through                         @ -- Begin function through
	.p2align	2
	.type	through,%function
	.code	32                              @ @through
through:
	.fnstart
@ %bb.0:
	.pad	#4
	sub	sp, sp, #4
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r12, r2
	add	r2, sp, #12
	cmp	r1, #0
	str	r3, [sp, #12]
	str	r2, [sp]
	beq	.LBB0_2
@ %bb.1:
	mov	r0, r1
	mov	r1, r12
	bl	vasprintf
	b	.LBB0_3
.LBB0_2:
	mov	r1, r12
	bl	vdprintf
.LBB0_3:
	add	sp, sp, #4
	pop	{r11, lr}
	add	sp, sp, #4
	bx	lr
.Lfunc_end0:
	.size	through, .Lfunc_end0-through
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	since                           @ -- Begin function since
	.p2align	2
	.type	since,%function
	.code	32                              @ @since
since:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r1
	mov	r5, r0
	mov	r1, sp
	mov	r0, #1
	bl	clock_gettime
	ldm	sp, {r0, r7}
	sub	r0, r0, r5
	bl	__aeabi_i2d
	mov	r5, r0
	sub	r0, r7, r4
	mov	r6, r1
	bl	__aeabi_i2d
	movw	r3, #52581
	mov	r2, #0
	movt	r3, #16845
	bl	__aeabi_ddiv
	mov	r2, r5
	mov	r3, r6
	bl	__aeabi_dadd
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.Lfunc_end1:
	.size	since, .Lfunc_end1-since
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
	.pad	#76
	sub	sp, sp, #76
	mov	r0, #0
	mov	r9, #0
	bl	fflush
	movw	r1, #8697
	movw	r0, #34414
	movt	r1, #16393
	movt	r0, #61467
	strd	r0, r1, [sp]
	mov	r0, #1
	ldr	r1, .LCPI2_0
	ldr	r2, .LCPI2_1
.LPC2_0:
	add	r1, pc, r1
.LPC2_1:
	add	r2, pc, r2
	bl	dprintf
	ldr	r4, .LCPI2_2
	mov	r1, r0
.LPC2_2:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	mov	r0, #255
	add	r5, sp, #64
	str	r0, [sp]
	mov	r2, #42
	ldr	r1, .LCPI2_3
	mov	r0, r5
	ldr	r3, .LCPI2_4
.LPC2_3:
	add	r1, pc, r1
.LPC2_4:
	add	r3, pc, r3
	bl	asprintf
	mov	r1, r0
	ldr	r2, [sp, #64]
	ldr	r0, .LCPI2_5
.LPC2_5:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #64]
	bl	free
	ldr	r1, .LCPI2_6
	mov	r0, r5
	mov	r2, #7
.LPC2_6:
	add	r1, pc, r1
	bl	asprintf
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r6, [sp, #64]
	mov	r0, r6
	bl	strlen
	mov	r1, r0
	ldrb	r2, [r6, #299]
	ldr	r0, .LCPI2_7
.LPC2_7:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #64]
	bl	free
	mov	r0, #0
	bl	fflush
	ldr	r2, .LCPI2_8
	mov	r0, #1
	mov	r1, #0
	mov	r3, #5
.LPC2_8:
	add	r2, pc, r2
	mov	r10, #5
	bl	through
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r2, .LCPI2_9
	mov	r0, #0
	ldr	r3, .LCPI2_10
	mov	r1, r5
.LPC2_9:
	add	r2, pc, r2
.LPC2_10:
	add	r3, pc, r3
	bl	through
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, [sp, #64]
	bl	puts
	bl	drand48
	ldr	r5, .LCPI2_11
	mov	r2, r0
	mov	r3, r1
.LPC2_11:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	bl	lrand48
	ldr	r4, .LCPI2_12
	mov	r1, r0
.LPC2_12:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	bl	mrand48
	ldr	r6, .LCPI2_13
	mov	r1, r0
.LPC2_13:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	movw	r7, #53191
	movt	r7, #65535
	mov	r0, r7
	bl	srand48
	bl	drand48
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
	bl	lrand48
	mov	r1, r0
	mov	r0, r4
	bl	printf
	bl	mrand48
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, r7
	bl	srand48
	movw	r0, #1
	add	r7, sp, #56
	movt	r0, #2
	str	r0, [sp, #56]
	mov	r0, #3
	strh	r0, [sp, #60]
	mov	r0, #11
	strh	r0, [sp, #52]
	movw	r0, #7
	movt	r0, #5
	str	r0, [sp, #44]
	movw	r0, #9
	movt	r0, #8
	str	r0, [sp, #40]
	mov	r0, #65536
	str	r0, [sp, #48]
	mov	r0, r7
	bl	erand48
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
	mov	r0, r7
	bl	nrand48
	mov	r1, r0
	mov	r0, r4
	bl	printf
	mov	r0, r7
	bl	jrand48
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldrh	r1, [sp, #58]
	ldr	r8, .LCPI2_14
.LPC2_14:
	add	r8, pc, r8
	mov	r0, r8
	bl	printf
	mov	r0, r7
	bl	seed48
	ldrh	r1, [r0]
	ldrh	r2, [r0, #2]
	ldrh	r3, [r0, #4]
	ldr	r0, .LCPI2_15
.LPC2_15:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #40
	bl	lcong48
	bl	drand48
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
	bl	mrand48
	mov	r1, r0
	mov	r0, r6
	bl	printf
	add	r5, sp, #36
	movw	r0, #2024
	str	r0, [sp, #36]
	mov	r0, r5
	bl	rand_r
	ldr	r6, .LCPI2_16
	mov	r1, r0
.LPC2_16:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	mov	r0, r5
	bl	rand_r
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, r5
	bl	rand_r
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, r5
	bl	rand_r
	mov	r1, r0
	mov	r0, r6
	bl	printf
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI2_17
.LPC2_17:
	add	r0, pc, r0
	bl	printf
	mov	r0, #30
	bl	sysconf
	mov	r5, r0
	bl	getpagesize
	mov	r6, r0
	mov	r0, #2
	bl	sysconf
	mov	r7, r0
	mov	r0, #60
	bl	sysconf
	str	r0, [sp]
	mov	r1, r5
	ldr	r0, .LCPI2_18
	mov	r2, r6
	mov	r3, r7
.LPC2_18:
	add	r0, pc, r0
	bl	printf
	mov	r0, #84
	bl	sysconf
	cmp	r0, #0
	mov	r6, #0
	mov	r0, #85
	movwgt	r6, #1
	bl	sysconf
	ldr	r5, .LCPI2_19
	cmp	r0, #16
	mov	r2, #0
	mov	r1, r6
.LPC2_19:
	add	r5, pc, r5
	movwgt	r2, #1
	mov	r0, r5
	bl	printf
	bl	__errno_location
	str	r9, [r0]
	mvn	r0, #0
	mvn	r11, #0
	bl	sysconf
	mov	r6, r0
	bl	__errno_location
	ldr	r2, [r0]
	mov	r0, r5
	mov	r1, r6
	bl	printf
	mov	r0, #0
	mov	r1, #8192
	mov	r2, #3
	mov	r3, #34
	str	r9, [sp, #8]
	str	r9, [sp, #12]
	str	r11, [sp]
	bl	mmap64
	mov	r6, r0
	movw	r0, #8188
	ldr	r2, [r6, r0]
	mov	r1, r6
	bfc	r1, #12, #20
	mov	r0, r5
	bl	printf
	mov	r0, #77
	mov	r1, #8192
	str	r0, [r6]
	mov	r0, r6
	mov	r2, #65536
	mov	r3, #1
	bl	mremap
	mov	r7, r0
	movw	r0, #65532
	ldr	r2, [r7, r0]
	mov	r0, r5
	ldr	r1, [r7]
	bl	printf
	mov	r0, r7
	mov	r1, #4096
	mov	r2, #1
	bl	mprotect
	ldr	r6, .LCPI2_20
	mov	r1, r0
.LPC2_20:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	ldr	r1, [r7]
	ldr	r4, .LCPI2_21
.LPC2_21:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	mov	r0, r7
	mov	r1, #4096
	mov	r2, #3
	bl	mprotect
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, [r7]
	add	r1, r0, #1
	mov	r0, r4
	str	r1, [r7]
	bl	printf
	mov	r0, r7
	mov	r1, #65536
	bl	munmap
	mov	r1, r0
	mov	r0, r8
	bl	printf
	mov	r0, #0
	mov	r1, #4096
	mov	r2, #3
	mov	r3, #34
	str	r10, [sp, #8]
	str	r9, [sp, #12]
	str	r11, [sp]
	bl	mmap64
	add	r0, r0, #1
	clz	r0, r0
	lsr	r4, r0, #5
	bl	__errno_location
	ldr	r2, [r0]
	mov	r0, r5
	mov	r1, r4
	bl	printf
	movw	r0, #11520
	add	r1, sp, #24
	movt	r0, #305
	str	r9, [sp, #16]
	str	r0, [sp, #20]
	mov	r0, #1
	bl	clock_gettime
	add	r0, sp, #16
	mov	r1, #0
	bl	nanosleep
	mov	r1, r0
	mov	r0, r6
	bl	printf
	add	r1, sp, #68
	mov	r0, #1
	ldr	r4, [sp, #24]
	ldr	r5, [sp, #28]
	bl	clock_gettime
	ldr	r0, [sp, #68]
	ldr	r7, [sp, #72]
	sub	r0, r0, r4
	bl	__aeabi_i2d
	mov	r4, r0
	sub	r0, r7, r5
	mov	r6, r1
	bl	__aeabi_i2d
	movw	r9, #52581
	mov	r2, #0
	movt	r9, #16845
	mov	r3, r9
	bl	__aeabi_ddiv
	mov	r2, r4
	mov	r3, r6
	bl	__aeabi_dadd
	movw	r2, #5243
	movw	r3, #31457
	movt	r2, #18350
	movt	r3, #16276
	bl	__aeabi_dcmpge
	mov	r1, r0
	cmp	r0, #0
	movwne	r1, #1
	mov	r0, r8
	bl	printf
	movw	r0, #10000
	bl	usleep
	mov	r4, r0
	mov	r0, #0
	bl	sleep
	mov	r2, r0
	ldr	r0, .LCPI2_22
	mov	r1, r4
.LPC2_22:
	add	r0, pc, r0
	bl	printf
	add	r1, sp, #68
	mov	r0, #1
	ldr	r4, [sp, #24]
	ldr	r7, [sp, #28]
	bl	clock_gettime
	ldr	r0, [sp, #68]
	ldr	r5, [sp, #72]
	sub	r0, r0, r4
	bl	__aeabi_i2d
	mov	r4, r0
	sub	r0, r5, r7
	mov	r6, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r9
	bl	__aeabi_ddiv
	mov	r2, r4
	mov	r3, r6
	bl	__aeabi_dadd
	movw	r2, #7864
	movw	r3, #47185
	movt	r2, #60293
	movt	r3, #16286
	bl	__aeabi_dcmpge
	mov	r1, r0
	cmp	r0, #0
	movwne	r1, #1
	mov	r0, r8
	bl	printf
	movw	r2, #61568
	ldr	r0, [sp, #28]
	movt	r2, #762
	ldr	r1, [sp, #24]
	add	r2, r0, r2
	str	r2, [sp, #20]
	movw	r2, #55680
	str	r1, [sp, #16]
	movt	r2, #14495
	cmp	r0, r2
	blt	.LBB2_2
@ %bb.1:
	add	r1, r1, #1
	str	r1, [sp, #16]
	movw	r1, #9856
	movt	r1, #51040
	add	r0, r0, r1
	str	r0, [sp, #20]
.LBB2_2:
	add	r8, sp, #16
	mov	r0, #1
	mov	r1, #1
	mov	r3, #0
	mov	r2, r8
	bl	clock_nanosleep
	mov	r1, r0
	ldr	r0, .LCPI2_23
.LPC2_23:
	add	r0, pc, r0
	bl	printf
	add	r1, sp, #68
	mov	r0, #1
	ldr	r5, [sp, #24]
	ldr	r7, [sp, #28]
	bl	clock_gettime
	ldr	r0, [sp, #68]
	ldr	r4, [sp, #72]
	sub	r0, r0, r5
	bl	__aeabi_i2d
	mov	r5, r0
	sub	r0, r4, r7
	mov	r6, r1
	bl	__aeabi_i2d
	movw	r3, #52581
	mov	r2, #0
	movt	r3, #16845
	bl	__aeabi_ddiv
	mov	r2, r5
	mov	r3, r6
	bl	__aeabi_dadd
	movw	r2, #39322
	movw	r3, #39321
	movt	r2, #39321
	movt	r3, #16297
	bl	__aeabi_dcmpge
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI2_24
	movwne	r1, #1
.LPC2_24:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	mov	r1, r8
	bl	clock_gettime
	mov	r0, #0
	mov	r1, #1
	mov	r2, r8
	mov	r3, #0
	bl	clock_nanosleep
	mov	r1, r0
	ldr	r0, .LCPI2_25
.LPC2_25:
	add	r0, pc, r0
	bl	printf
	movw	r0, #51712
	mov	r1, #0
	movt	r0, #15258
	str	r0, [sp, #20]
	mov	r0, r8
	bl	nanosleep
	mov	r5, r0
	bl	__errno_location
	ldr	r6, [r0]
	mov	r0, #3
	mov	r1, #0
	mov	r2, r8
	mov	r3, #0
	bl	clock_nanosleep
	mov	r3, r0
	ldr	r0, .LCPI2_26
	mov	r1, r5
	mov	r2, r6
.LPC2_26:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #76
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.3:
.LCPI2_0:
	.long	.L.str.1-(.LPC2_0+8)
.LCPI2_1:
	.long	.L.str.2-(.LPC2_1+8)
.LCPI2_2:
	.long	.L.str-(.LPC2_2+8)
.LCPI2_3:
	.long	.L.str.3-(.LPC2_3+8)
.LCPI2_4:
	.long	.L.str.4-(.LPC2_4+8)
.LCPI2_5:
	.long	.L.str.5-(.LPC2_5+8)
.LCPI2_6:
	.long	.L.str.6-(.LPC2_6+8)
.LCPI2_7:
	.long	.L.str.7-(.LPC2_7+8)
.LCPI2_8:
	.long	.L.str.8-(.LPC2_8+8)
.LCPI2_9:
	.long	.L.str.9-(.LPC2_9+8)
.LCPI2_10:
	.long	.L.str.10-(.LPC2_10+8)
.LCPI2_11:
	.long	.L.str.11-(.LPC2_11+8)
.LCPI2_12:
	.long	.L.str.12-(.LPC2_12+8)
.LCPI2_13:
	.long	.L.str.13-(.LPC2_13+8)
.LCPI2_14:
	.long	.L.str.14-(.LPC2_14+8)
.LCPI2_15:
	.long	.L.str.15-(.LPC2_15+8)
.LCPI2_16:
	.long	.L.str.16-(.LPC2_16+8)
.LCPI2_17:
	.long	.L.str.17-(.LPC2_17+8)
.LCPI2_18:
	.long	.L.str.18-(.LPC2_18+8)
.LCPI2_19:
	.long	.L.str.19-(.LPC2_19+8)
.LCPI2_20:
	.long	.L.str.20-(.LPC2_20+8)
.LCPI2_21:
	.long	.L.str.21-(.LPC2_21+8)
.LCPI2_22:
	.long	.L.str.22-(.LPC2_22+8)
.LCPI2_23:
	.long	.L.str.20-(.LPC2_23+8)
.LCPI2_24:
	.long	.L.str.14-(.LPC2_24+8)
.LCPI2_25:
	.long	.L.str-(.LPC2_25+8)
.LCPI2_26:
	.long	.L.str.15-(.LPC2_26+8)
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%s %5.2f\n"
	.size	.L.str.1, 10

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"direct"
	.size	.L.str.2, 7

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%d-%s-%x"
	.size	.L.str.3, 9

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"answer"
	.size	.L.str.4, 7

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%d %s\n"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%0300d"
	.size	.L.str.6, 7

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"%d %c\n"
	.size	.L.str.7, 7

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"[%d]\n"
	.size	.L.str.8, 6

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"<%s>"
	.size	.L.str.9, 5

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.zero	1
	.size	.L.str.10, 1

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%.17g"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	" %ld"
	.size	.L.str.12, 5

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	" %ld\n"
	.size	.L.str.13, 6

	.type	.L__const.main.own,%object      @ @__const.main.own
	.section	.rodata,"a",%progbits
	.p2align	1, 0x0
.L__const.main.own:
	.short	1                               @ 0x1
	.short	2                               @ 0x2
	.short	3                               @ 0x3
	.size	.L__const.main.own, 6

	.type	.L__const.main.rule,%object     @ @__const.main.rule
	.p2align	3, 0x0
.L__const.main.rule:
	.short	9                               @ 0x9
	.short	8                               @ 0x8
	.short	7                               @ 0x7
	.short	5                               @ 0x5
	.short	0                               @ 0x0
	.short	1                               @ 0x1
	.short	11                              @ 0xb
	.size	.L__const.main.rule, 14

	.type	.L.str.14,%object               @ @.str.14
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.14:
	.asciz	" %d\n"
	.size	.L.str.14, 5

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"%d %d %d\n"
	.size	.L.str.15, 10

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"%d "
	.size	.L.str.16, 4

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"%u\n"
	.size	.L.str.17, 4

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.18, 13

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"%d %d\n"
	.size	.L.str.19, 7

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"%d"
	.size	.L.str.20, 3

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	" %d"
	.size	.L.str.21, 4

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"%d %d"
	.size	.L.str.22, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
