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
	.file	"forks.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r0, #8388608
	bl	fesetround
	ldr	r5, .LCPI0_0
.LPC0_0:
	ldr	r5, [pc, r5]
	ldr	r0, [r5]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_3
@ %bb.1:
	add	r1, sp, #12
	mov	r6, #0
	mov	r2, #0
	str	r6, [sp, #12]
	bl	waitpid
	ldr	r0, [sp, #12]
	ubfx	r2, r0, #8, #8
	and	r0, r0, #127
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r5]
	bl	fflush
	ldr	r0, .LCPI0_2
	ldr	r1, .LCPI0_3
	ldr	r2, .LCPI0_4
.LPC0_2:
	add	r0, pc, r0
.LPC0_3:
	add	r1, pc, r1
.LPC0_4:
	add	r2, pc, r2
	bl	pthread_atfork
	ldr	r2, .LCPI0_5
	mov	r0, #0
	mov	r1, #0
.LPC0_5:
	add	r2, pc, r2
	bl	pthread_atfork
	ldr	r2, .LCPI0_6
	add	r0, sp, #8
	mov	r1, #0
	mov	r3, #0
.LPC0_6:
	add	r2, pc, r2
	bl	pthread_create
	ldr	r4, .LCPI0_7
.LPC0_7:
	add	r4, pc, r4
	mov	r0, r4
	bl	pthread_mutex_lock
	ldr	r2, .LCPI0_8
	add	r0, sp, #4
	mov	r1, #0
.LPC0_8:
	add	r2, pc, r2
	mov	r3, r0
	bl	pthread_create
	ldr	r0, [sp, #4]
	mov	r1, #0
	bl	pthread_join
	mov	r0, r4
	bl	pthread_mutex_unlock
	bl	fork
	cmp	r0, #0
	beq	.LBB0_4
@ %bb.2:
	add	r1, sp, #12
	mov	r2, #0
	str	r6, [sp, #12]
	bl	waitpid
	ldr	r0, [sp, #12]
	ubfx	r2, r0, #8, #8
	and	r0, r0, #127
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_9
.LPC0_9:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r5]
	bl	fflush
	ldr	r0, .LCPI0_10
	mvn	r1, #0
.LPC0_10:
	add	r0, pc, r0
	str	r1, [r0]
	mov	r1, #0
	ldr	r0, [sp, #8]
	bl	pthread_join
	ldr	r1, .LCPI0_11
.LPC0_11:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}
.LBB0_3:
	bl	fegetround
	sub	r0, r0, #8388608
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	mov	r0, #4
	bl	exit
.LBB0_4:
	ldr	r0, .LCPI0_14
.LPC0_14:
	add	r0, pc, r0
	bl	puts
	ldr	r0, [r5]
	bl	fflush
	mov	r0, #0
	bl	pthread_exit
	.p2align	2
@ %bb.5:
.LCPI0_0:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC0_0+8)-.Ltmp0)
.LCPI0_1:
	.long	.L.str.3-(.LPC0_1+8)
.LCPI0_2:
	.long	_ZL6beforev-(.LPC0_2+8)
.LCPI0_3:
	.long	_ZL6parentv-(.LPC0_3+8)
.LCPI0_4:
	.long	_ZL6insidev-(.LPC0_4+8)
.LCPI0_5:
	.long	_ZL5outerv-(.LPC0_5+8)
.LCPI0_6:
	.long	_ZL4tickPv-(.LPC0_6+8)
.LCPI0_7:
	.long	_ZL4lock-(.LPC0_7+8)
.LCPI0_8:
	.long	_ZL6workerPv-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.3-(.LPC0_9+8)
.LCPI0_10:
	.long	_ZL5beats-(.LPC0_10+8)
.LCPI0_11:
	.long	_ZL7parents-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.2-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.1-(.LPC0_14+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6beforev
	.type	_ZL6beforev,%function
	.code	32                              @ @_ZL6beforev
_ZL6beforev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	bl	puts
	ldr	r0, .LCPI1_1
.LPC1_1:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	pop	{r11, lr}
	b	fflush
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	.L.str.4-(.LPC1_0+8)
.LCPI1_1:
.Ltmp1:
	.long	stdout(GOT_PREL)-((.LPC1_1+8)-.Ltmp1)
.Lfunc_end1:
	.size	_ZL6beforev, .Lfunc_end1-_ZL6beforev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6parentv
	.type	_ZL6parentv,%function
	.code	32                              @ @_ZL6parentv
_ZL6parentv:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI2_0
.LPC2_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI2_1
	add	r0, r0, #1
.LPC2_1:
	add	r1, pc, r1
	str	r0, [r1]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	_ZL7parents-(.LPC2_0+8)
.LCPI2_1:
	.long	_ZL7parents-(.LPC2_1+8)
.Lfunc_end2:
	.size	_ZL6parentv, .Lfunc_end2-_ZL6parentv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6insidev
	.type	_ZL6insidev,%function
	.code	32                              @ @_ZL6insidev
_ZL6insidev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r0, .LCPI3_0
.LPC3_0:
	add	r0, pc, r0
	bl	puts
	ldr	r0, .LCPI3_1
.LPC3_1:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	pop	{r11, lr}
	b	fflush
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	.L.str.5-(.LPC3_0+8)
.LCPI3_1:
.Ltmp2:
	.long	stdout(GOT_PREL)-((.LPC3_1+8)-.Ltmp2)
.Lfunc_end3:
	.size	_ZL6insidev, .Lfunc_end3-_ZL6insidev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5outerv
	.type	_ZL5outerv,%function
	.code	32                              @ @_ZL5outerv
_ZL5outerv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	bl	puts
	ldr	r0, .LCPI4_1
.LPC4_1:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	pop	{r11, lr}
	b	fflush
	.p2align	2
@ %bb.1:
.LCPI4_0:
	.long	.L.str.6-(.LPC4_0+8)
.LCPI4_1:
.Ltmp3:
	.long	stdout(GOT_PREL)-((.LPC4_1+8)-.Ltmp3)
.Lfunc_end4:
	.size	_ZL5outerv, .Lfunc_end4-_ZL5outerv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4tickPv
	.type	_ZL4tickPv,%function
	.code	32                              @ @_ZL4tickPv
_ZL4tickPv:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI5_0
.LPC5_0:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bmi	.LBB5_4
@ %bb.1:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r5, .LCPI5_1
	movw	r4, #16959
	movt	r4, #15
.LPC5_1:
	add	r5, pc, r5
.LBB5_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI5_2
.LPC5_2:
	ldr	r0, [pc, r0]
	cmp	r0, r4
	ldrle	r0, .LCPI5_3
.LPC5_3:
	ldrle	r0, [pc, r0]
	addle	r0, r0, #1
	strle	r0, [r5]
	bl	sched_yield
	ldr	r0, .LCPI5_4
.LPC5_4:
	ldr	r0, [pc, r0]
	cmn	r0, #1
	bgt	.LBB5_2
@ %bb.3:
	pop	{r4, r5, r11, lr}
.LBB5_4:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.5:
.LCPI5_0:
	.long	_ZL5beats-(.LPC5_0+8)
.LCPI5_1:
	.long	_ZL5beats-(.LPC5_1+8)
.LCPI5_2:
	.long	_ZL5beats-(.LPC5_2+8)
.LCPI5_3:
	.long	_ZL5beats-(.LPC5_3+8)
.LCPI5_4:
	.long	_ZL5beats-(.LPC5_4+8)
.Lfunc_end5:
	.size	_ZL4tickPv, .Lfunc_end5-_ZL4tickPv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6workerPv
	.type	_ZL6workerPv,%function
	.code	32                              @ @_ZL6workerPv
_ZL6workerPv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#36
	sub	sp, sp, #36
	mov	r5, r0
	ldr	r1, .LCPI6_0
	mov	r2, #40
	bl	__aeabi_read_tp
	mov	r4, r0
	mov	r0, #4194304
	str	r2, [r4, r1]!
	bl	fesetround
	bl	fork
	cmp	r0, #0
	beq	.LBB6_2
@ %bb.1:
	mov	r1, #0
	mov	r2, #0
	str	r1, [sp, #24]
	add	r1, sp, #24
	bl	waitpid
	ldr	r0, [sp, #24]
	ubfx	r2, r0, #8, #8
	and	r0, r0, #127
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI6_11
.LPC6_10:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI6_12
.LPC6_11:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	ldr	r1, [r4]
	ldr	r0, .LCPI6_13
.LPC6_12:
	add	r0, pc, r0
	bl	printf
	b	.LBB6_6
.LBB6_2:
	movw	r7, #0
	movw	r1, #0
	movt	r7, #16368
	movt	r1, #16392
	mov	r6, #0
	mov	r0, r6
	strd	r6, r7, [sp, #24]
	strd	r0, r1, [sp, #16]
	ldr	r8, [r4]
	bl	fegetround
	mov	r9, r0
	ldrd	r0, r1, [sp, #24]
	ldrd	r2, r3, [sp, #16]
	bl	__aeabi_ddiv
	ldrd	r2, r3, [sp, #16]
	bl	__aeabi_dmul
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dcmpgt
	mov	r6, r0
	bl	pthread_self
	ldr	r1, [r5]
	sub	r0, r0, r1
	clz	r0, r0
	lsr	r10, r0, #5
	ldr	r0, .LCPI6_1
.LPC6_0:
	add	r0, pc, r0
	bl	pthread_mutex_trylock
	sub	r0, r0, #16
	cmp	r6, #0
	clz	r0, r0
	movwne	r6, #1
	mov	r1, r8
	mov	r3, r6
	lsr	r11, r0, #5
	sub	r0, r9, #4194304
	clz	r0, r0
	strd	r10, r11, [sp]
	lsr	r2, r0, #5
	ldr	r0, .LCPI6_2
.LPC6_1:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI6_3
	mov	r6, #1000
.LPC6_2:
	ldr	r5, [pc, r5]
.LBB6_3:                                @ =>This Inner Loop Header: Depth=1
	bl	sched_yield
	subs	r6, r6, #1
	bne	.LBB6_3
@ %bb.4:
	ldr	r0, .LCPI6_4
.LPC6_3:
	ldr	r0, [pc, r0]
	sub	r0, r0, r5
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI6_5
.LPC6_4:
	add	r0, pc, r0
	bl	printf
	ldr	r2, .LCPI6_6
	add	r0, sp, #8
	mov	r1, #0
	mov	r3, #0
.LPC6_5:
	add	r2, pc, r2
	mov	r5, #0
	bl	pthread_create
	ldr	r0, [sp, #8]
	add	r1, sp, #12
	bl	pthread_join
	ldr	r2, [r4]
	ldr	r1, [sp, #12]
	ldr	r0, .LCPI6_7
.LPC6_6:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI6_8
	mov	r1, #1
.LPC6_7:
	add	r0, pc, r0
	bl	printf
	bl	fork
	cmp	r0, #0
	beq	.LBB6_7
@ %bb.5:
	add	r1, sp, #32
	mov	r2, #0
	str	r5, [sp, #32]
	bl	waitpid
	ldr	r0, [sp, #32]
	ubfx	r2, r0, #8, #8
	and	r0, r0, #127
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI6_9
.LPC6_8:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI6_10
.LPC6_9:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
.LBB6_6:
	mov	r0, #0
	add	sp, sp, #36
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB6_7:
	ldr	r1, [r4]
	ldr	r0, .LCPI6_14
.LPC6_13:
	add	r0, pc, r0
	bl	printf
	mov	r0, #9
	bl	exit
	.p2align	2
@ %bb.8:
.LCPI6_0:
	.long	_ZL3own(TPOFF)
.LCPI6_1:
	.long	_ZL4lock-(.LPC6_0+8)
.LCPI6_2:
	.long	.L.str.7-(.LPC6_1+8)
.LCPI6_3:
	.long	_ZL5beats-(.LPC6_2+8)
.LCPI6_4:
	.long	_ZL5beats-(.LPC6_3+8)
.LCPI6_5:
	.long	.L.str.8-(.LPC6_4+8)
.LCPI6_6:
	.long	_ZL10grandchildPv-(.LPC6_5+8)
.LCPI6_7:
	.long	.L.str.9-(.LPC6_6+8)
.LCPI6_8:
	.long	.L.str.10-(.LPC6_7+8)
.LCPI6_9:
	.long	.L.str.3-(.LPC6_8+8)
.LCPI6_10:
.Ltmp4:
	.long	stdout(GOT_PREL)-((.LPC6_9+8)-.Ltmp4)
.LCPI6_11:
	.long	.L.str.3-(.LPC6_10+8)
.LCPI6_12:
.Ltmp5:
	.long	stdout(GOT_PREL)-((.LPC6_11+8)-.Ltmp5)
.LCPI6_13:
	.long	.L.str.12-(.LPC6_12+8)
.LCPI6_14:
	.long	.L.str.11-(.LPC6_13+8)
.Lfunc_end6:
	.size	_ZL6workerPv, .Lfunc_end6-_ZL6workerPv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL10grandchildPv
	.type	_ZL10grandchildPv,%function
	.code	32                              @ @_ZL10grandchildPv
_ZL10grandchildPv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r2, .LCPI7_0
	bl	__aeabi_read_tp
	ldr	r1, [r0, r2]
	add	r1, r1, #5
	str	r1, [r0, r2]
	mov	r0, r1
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
.LCPI7_0:
	.long	_ZL3own(TPOFF)
.Lfunc_end7:
	.size	_ZL10grandchildPv, .Lfunc_end7-_ZL10grandchildPv
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"round %d\n"
	.size	.L.str, 10

	.type	_ZL4lock,%object                @ @_ZL4lock
	.local	_ZL4lock
	.comm	_ZL4lock,24,4
	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"from the first"
	.size	.L.str.1, 15

	.type	_ZL5beats,%object               @ @_ZL5beats
	.local	_ZL5beats
	.comm	_ZL5beats,4,4
	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"%d parents\n"
	.size	.L.str.2, 12

	.type	_ZL7parents,%object             @ @_ZL7parents
	.local	_ZL7parents
	.comm	_ZL7parents,4,4
	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"status %d %d\n"
	.size	.L.str.3, 14

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"before"
	.size	.L.str.4, 7

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"inside"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"outer"
	.size	.L.str.6, 6

	.type	_ZL3own,%object                 @ @_ZL3own
	.section	.tdata,"awT",%progbits
	.p2align	2, 0x0
_ZL3own:
	.long	1                               @ 0x1
	.size	_ZL3own, 4

	.type	.L.str.7,%object                @ @.str.7
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.7:
	.asciz	"own %d round %d %d self %d busy %d\n"
	.size	.L.str.7, 36

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"still %d\n"
	.size	.L.str.8, 10

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"grandchild %ld own %d\n"
	.size	.L.str.9, 23

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"heap %d\n"
	.size	.L.str.10, 9

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"inner own %d\n"
	.size	.L.str.11, 14

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"parent own %d\n"
	.size	.L.str.12, 15

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL6beforev
	.addrsig_sym _ZL6parentv
	.addrsig_sym _ZL6insidev
	.addrsig_sym _ZL5outerv
	.addrsig_sym _ZL4tickPv
	.addrsig_sym _ZL6workerPv
	.addrsig_sym _ZL10grandchildPv
	.addrsig_sym _ZL4lock
	.addrsig_sym _ZL5beats
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
