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
	.file	"late.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r5, .LCPI0_0
	add	r6, sp, #4
	mov	r1, #0
	mov	r3, #0
.LPC0_0:
	add	r5, pc, r5
	mov	r0, r6
	mov	r4, #0
	mov	r2, r5
	bl	pthread_create
	ldr	r0, [sp, #4]
	mov	r1, #0
	bl	pthread_join
	mov	r0, r6
	mov	r1, #0
	mov	r2, r5
	mov	r3, #1
	bl	pthread_create
	ldr	r0, [sp, #4]
	mov	r1, #0
	bl	pthread_join
	mov	r0, r6
	mov	r1, #0
	mov	r2, r5
	mov	r3, #2
	bl	pthread_create
	ldr	r0, [sp, #4]
	mov	r1, #0
	bl	pthread_join
	mov	r0, r6
	mov	r1, #0
	mov	r2, r5
	mov	r3, #3
	bl	pthread_create
	ldr	r0, [sp, #4]
	mov	r1, #0
	bl	pthread_join
	mov	r0, r6
	mov	r1, #0
	mov	r2, r5
	mov	r3, #4
	bl	pthread_create
	ldr	r0, [sp, #4]
	mov	r1, #0
	bl	pthread_join
	bl	fork
	cmp	r0, #0
	beq	.LBB0_9
@ %bb.1:
	mov	r0, #0
	bl	wait
	bl	fork
	cmp	r0, #0
	mov	r4, #1
	beq	.LBB0_9
@ %bb.2:
	mov	r0, #0
	bl	wait
	bl	fork
	cmp	r0, #0
	beq	.LBB0_6
@ %bb.3:
	mov	r0, #0
	bl	wait
	bl	fork
	cmp	r0, #0
	beq	.LBB0_7
@ %bb.4:
	mov	r0, #0
	bl	wait
	bl	fork
	cmp	r0, #0
	beq	.LBB0_8
@ %bb.5:
	mov	r0, #0
	bl	wait
	mov	r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB0_6:
	mov	r4, #2
	b	.LBB0_9
.LBB0_7:
	mov	r4, #3
	b	.LBB0_9
.LBB0_8:
	mov	r4, #4
.LBB0_9:
	mov	r0, r4
	bl	_ZL3onePv
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.10:
.LCPI0_0:
	.long	_ZL3onePv-(.LPC0_0+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL3onePv
	.type	_ZL3onePv,%function
	.code	32                              @ @_ZL3onePv
_ZL3onePv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#136
	sub	sp, sp, #136
	add	r5, sp, #72
	mov	r4, r0
	mov	r1, #0
	mov	r2, #64
	mov	r0, r5
	bl	memset
	mov	r0, #63
	cmp	r4, #4
	str	r5, [sp, #68]
	str	r0, [sp, #64]
	bhi	.LBB1_11
@ %bb.1:
	adr	r0, .LJTI1_0
	ldr	r1, [r0, r4, lsl #2]
	add	pc, r0, r1
@ %bb.2:
	.p2align	2
.LJTI1_0:
	.long	.LBB1_3-.LJTI1_0
	.long	.LBB1_10-.LJTI1_0
	.long	.LBB1_8-.LJTI1_0
	.long	.LBB1_9-.LJTI1_0
	.long	.LBB1_4-.LJTI1_0
.LBB1_3:
	mov	r0, #0
	mov	r1, #0
	str	r0, [sp, #12]
	str	r0, [sp, #8]
	mov	r0, #3
	bl	eventfd
	add	r1, sp, #8
	bl	eventfd_read
	ldr	r1, [sp, #8]
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	bl	printf
	b	.LBB1_11
.LBB1_4:
	ldr	r0, .LCPI1_14
	ldr	r1, .LCPI1_15
.LPC1_14:
	add	r0, pc, r0
.LPC1_15:
	add	r1, pc, r1
	bl	popen
	cmp	r0, #0
	beq	.LBB1_11
@ %bb.5:
	mov	r4, r0
	add	r0, sp, #72
	mov	r1, #60
	mov	r2, r4
	bl	fgets
	cmp	r0, #0
	beq	.LBB1_7
@ %bb.6:
	ldr	r0, .LCPI1_16
	add	r1, sp, #72
.LPC1_16:
	add	r0, pc, r0
	bl	printf
.LBB1_7:
	mov	r0, r4
	bl	pclose
	b	.LBB1_11
.LBB1_8:
	ldr	r1, .LCPI1_4
	mov	r0, #6
.LPC1_4:
	add	r1, pc, r1
	bl	setlocale
	ldr	r2, .LCPI1_5
	cmp	r0, #0
	ldr	r1, .LCPI1_6
	ldr	r0, .LCPI1_7
.LPC1_5:
	add	r2, pc, r2
.LPC1_6:
	add	r1, pc, r1
.LPC1_7:
	add	r0, pc, r0
	moveq	r1, r2
	bl	printf
	ldr	r0, .LCPI1_8
	ldr	r1, .LCPI1_9
.LPC1_8:
	add	r0, pc, r0
.LPC1_9:
	add	r1, pc, r1
	bl	strcoll
	lsr	r0, r0, #31
	movw	r3, #0
	str	r0, [sp]
	movt	r3, #16376
	ldr	r0, .LCPI1_10
	mov	r2, #0
.LPC1_10:
	add	r0, pc, r0
	bl	printf
	b	.LBB1_11
.LBB1_9:
	ldr	r0, .LCPI1_11
	mov	r2, #1
	ldr	r1, .LCPI1_12
.LPC1_11:
	add	r0, pc, r0
.LPC1_12:
	add	r1, pc, r1
	bl	setenv
	bl	tzset
	mov	r0, #0
	add	r1, sp, #8
	str	r0, [sp, #60]
	add	r0, sp, #60
	bl	localtime_r
	ldr	r1, [sp, #16]
	ldr	r0, .LCPI1_13
.LPC1_13:
	add	r0, pc, r0
	bl	printf
	b	.LBB1_11
.LBB1_10:
	movw	r0, #33251
	movt	r0, #130
	str	r0, [sp, #8]
	add	r0, sp, #8
	str	r0, [sp, #60]
	mov	r0, #3
	str	r0, [sp, #56]
	ldr	r0, .LCPI1_1
	ldr	r1, .LCPI1_2
.LPC1_1:
	add	r0, pc, r0
.LPC1_2:
	add	r1, pc, r1
	bl	iconv_open
	add	r1, sp, #64
	str	r1, [sp]
	add	r1, sp, #60
	add	r2, sp, #56
	add	r3, sp, #68
	bl	iconv
	ldrb	r1, [sp, #72]
	ldrb	r2, [sp, #73]
	ldr	r0, .LCPI1_3
.LPC1_3:
	add	r0, pc, r0
	bl	printf
.LBB1_11:
	ldr	r0, .LCPI1_17
.LPC1_17:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	mov	r0, #0
	add	sp, sp, #136
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.12:
.LCPI1_0:
	.long	.L.str-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.1-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.2-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.3-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.5-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.7-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.6-(.LPC1_6+8)
.LCPI1_7:
	.long	.L.str.4-(.LPC1_7+8)
.LCPI1_8:
	.long	.L.str.9-(.LPC1_8+8)
.LCPI1_9:
	.long	.L.str.10-(.LPC1_9+8)
.LCPI1_10:
	.long	.L.str.8-(.LPC1_10+8)
.LCPI1_11:
	.long	.L.str.11-(.LPC1_11+8)
.LCPI1_12:
	.long	.L.str.12-(.LPC1_12+8)
.LCPI1_13:
	.long	.L.str.13-(.LPC1_13+8)
.LCPI1_14:
	.long	.L.str.14-(.LPC1_14+8)
.LCPI1_15:
	.long	.L.str.15-(.LPC1_15+8)
.LCPI1_16:
	.long	.L.str.16-(.LPC1_16+8)
.LCPI1_17:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC1_17+8)-.Ltmp0)
.Lfunc_end1:
	.size	_ZL3onePv, .Lfunc_end1-_ZL3onePv
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"event %d\n"
	.size	.L.str, 10

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"SHIFT_JIS"
	.size	.L.str.1, 10

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"UTF-8"
	.size	.L.str.2, 6

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"iconv %02x%02x\n"
	.size	.L.str.3, 16

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"locale %s\n"
	.size	.L.str.4, 11

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"de_DE.UTF-8"
	.size	.L.str.5, 12

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"ok"
	.size	.L.str.6, 3

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"no"
	.size	.L.str.7, 3

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%.2f %d\n"
	.size	.L.str.8, 9

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"a"
	.size	.L.str.9, 2

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"B"
	.size	.L.str.10, 2

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"TZ"
	.size	.L.str.11, 3

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"Asia/Tokyo"
	.size	.L.str.12, 11

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"hour %d\n"
	.size	.L.str.13, 9

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"echo hi | sed s/h/H/"
	.size	.L.str.14, 21

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"r"
	.size	.L.str.15, 2

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"pipe %s"
	.size	.L.str.16, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL3onePv
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
