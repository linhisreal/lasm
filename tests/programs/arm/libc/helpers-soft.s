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
	.file	"helpers.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#124
	sub	sp, sp, #124
	mov	r0, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	str	r0, [sp, #52]                   @ 4-byte Spill
	add	r8, sp, #104
	ldr	r0, .LCPI0_0
	movw	r2, #21845
	ldr	r1, [sp, #52]                   @ 4-byte Reload
	movt	r2, #21845
.LPC0_0:
	add	r0, pc, r0
	movw	r3, #13107
	movt	r3, #13107
	movw	r6, #3855
	ldr	r1, [r0, r1]!
	movw	r5, #257
	str	r1, [sp, #104]
	movt	r6, #3855
	ldr	r0, [r0, #4]
	movt	r5, #257
	str	r0, [sp, #108]
	@APP
	@NO_APP
	ldr	r7, [sp, #104]
	ldr	r4, [sp, #108]
	rev	r0, r7
	str	r0, [sp, #12]
	rev	r0, r4
	str	r0, [sp, #8]
	and	r0, r2, r4, lsr #1
	cmp	r4, #0
	sub	r0, r4, r0
	and	r1, r3, r0, lsr #2
	and	r0, r0, r3
	add	r0, r0, r1
	and	r1, r2, r7, lsr #1
	sub	r1, r7, r1
	add	r0, r0, r0, lsr #4
	and	r2, r3, r1, lsr #2
	and	r1, r1, r3
	add	r1, r1, r2
	and	r0, r0, r6
	rbit	r2, r4
	add	r1, r1, r1, lsr #4
	mul	r0, r0, r5
	and	r1, r1, r6
	clz	r2, r2
	mul	r1, r1, r5
	add	r2, r2, #32
	lsr	r1, r1, #24
	add	r0, r1, r0, lsr #24
	str	r0, [sp]
	and	r0, r0, #1
	str	r0, [sp, #4]
	clz	r0, r7
	add	r1, r0, #32
	rbit	r0, r7
	clzne	r1, r4
	cmp	r7, #0
	clzne	r2, r0
	ldr	r0, .LCPI0_1
	orrs	r3, r7, r4
	addne	r3, r2, #1
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	mov	r9, #0
	str	r9, [sp, #104]
	@APP
	@NO_APP
	ldr	r0, [sp, #104]
	str	r9, [sp, #104]
	@APP
	@NO_APP
	ldr	r1, [sp, #104]
	str	r9, [sp, #104]
	@APP
	@NO_APP
	ldr	r2, [sp, #104]
	lsr	r12, r7, r1
	subs	r6, r2, #32
	asr	r3, r4, r2
	lsr	r5, r7, r2
	rsb	r2, r2, #32
	asrpl	r3, r4, #31
	cmp	r6, #0
	str	r3, [sp, #12]
	orr	r2, r5, r4, lsl r2
	asrpl	r2, r4, r6
	lsr	r6, r4, r1
	subs	r5, r1, #32
	rsb	r1, r1, #32
	movwpl	r6, #0
	cmp	r5, #0
	orr	r1, r12, r4, lsl r1
	str	r2, [sp, #8]
	lsrpl	r1, r4, r5
	lsl	r2, r7, r0
	stm	sp, {r1, r6}
	rsb	r1, r0, #32
	ldr	r10, .LCPI0_2
	lsr	r1, r7, r1
	orr	r3, r1, r4, lsl r0
	subs	r1, r0, #32
.LPC0_2:
	add	r10, pc, r10
	movwpl	r2, #0
	lslpl	r3, r7, r1
	mov	r0, r10
	bl	printf
	mov	r2, #21
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r0, [sp, #104]
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r1, [sp, #104]
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r2, [sp, #104]
	lsr	r12, r7, r1
	subs	r6, r2, #32
	asr	r3, r4, r2
	lsr	r5, r7, r2
	rsb	r2, r2, #32
	asrpl	r3, r4, #31
	cmp	r6, #0
	str	r3, [sp, #12]
	orr	r2, r5, r4, lsl r2
	asrpl	r2, r4, r6
	lsr	r6, r4, r1
	subs	r5, r1, #32
	rsb	r1, r1, #32
	movwpl	r6, #0
	cmp	r5, #0
	orr	r1, r12, r4, lsl r1
	str	r2, [sp, #8]
	lsrpl	r1, r4, r5
	lsl	r2, r7, r0
	stm	sp, {r1, r6}
	rsb	r1, r0, #32
	lsr	r1, r7, r1
	orr	r3, r1, r4, lsl r0
	subs	r1, r0, #32
	mov	r0, r10
	movwpl	r2, #0
	lslpl	r3, r7, r1
	bl	printf
	mov	r2, #42
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r0, [sp, #104]
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r1, [sp, #104]
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r2, [sp, #104]
	lsr	r12, r7, r1
	subs	r6, r2, #32
	asr	r3, r4, r2
	lsr	r5, r7, r2
	rsb	r2, r2, #32
	asrpl	r3, r4, #31
	cmp	r6, #0
	str	r3, [sp, #12]
	orr	r2, r5, r4, lsl r2
	asrpl	r2, r4, r6
	lsr	r6, r4, r1
	subs	r5, r1, #32
	rsb	r1, r1, #32
	movwpl	r6, #0
	cmp	r5, #0
	orr	r1, r12, r4, lsl r1
	str	r2, [sp, #8]
	lsrpl	r1, r4, r5
	lsl	r2, r7, r0
	stm	sp, {r1, r6}
	rsb	r1, r0, #32
	lsr	r1, r7, r1
	orr	r3, r1, r4, lsl r0
	subs	r1, r0, #32
	mov	r0, r10
	movwpl	r2, #0
	lslpl	r3, r7, r1
	bl	printf
	mov	r2, #63
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r0, [sp, #104]
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r1, [sp, #104]
	str	r2, [sp, #104]
	@APP
	@NO_APP
	ldr	r2, [sp, #104]
	lsr	r12, r7, r1
	subs	r6, r2, #32
	asr	r3, r4, r2
	lsr	r5, r7, r2
	rsb	r2, r2, #32
	asrpl	r3, r4, #31
	cmp	r6, #0
	str	r3, [sp, #12]
	orr	r2, r5, r4, lsl r2
	asrpl	r2, r4, r6
	lsr	r6, r4, r1
	subs	r5, r1, #32
	rsb	r1, r1, #32
	movwpl	r6, #0
	cmp	r5, #0
	orr	r1, r12, r4, lsl r1
	str	r2, [sp, #8]
	lsrpl	r1, r4, r5
	lsl	r2, r7, r0
	stm	sp, {r1, r6}
	rsb	r1, r0, #32
	lsr	r1, r7, r1
	orr	r3, r1, r4, lsl r0
	subs	r1, r0, #32
	mov	r0, r10
	movwpl	r2, #0
	lslpl	r3, r7, r1
	bl	printf
	movw	r0, #16967
	str	r9, [sp, #108]
	movt	r0, #15
	str	r0, [sp, #104]
	@APP
	@NO_APP
	ldr	r1, [sp, #104]
	str	r1, [sp, #48]                   @ 4-byte Spill
	ldr	r1, [sp, #108]
	str	r1, [sp, #44]                   @ 4-byte Spill
	mvn	r1, #76
	str	r0, [sp, #104]
	mvn	r0, #0
	str	r9, [sp, #108]
	@APP
	@NO_APP
	ldr	r2, [sp, #104]
	ldr	r3, [sp, #108]
	str	r0, [sp, #108]
	str	r1, [sp, #104]
	@APP
	@NO_APP
	ldr	r9, [sp, #104]
	ldr	r10, [sp, #108]
	str	r0, [sp, #108]
	mov	r0, r7
	str	r1, [sp, #104]
	mov	r1, r4
	@APP
	@NO_APP
	bl	__aeabi_uldivmod
	mov	r11, r2
	mov	r8, r3
	mov	r0, r7
	mov	r1, r4
	mov	r2, r9
	mov	r3, r10
	bl	__aeabi_ldivmod
	ldr	r2, [sp, #104]
	mov	r10, r0
	ldr	r3, [sp, #108]
	mov	r9, r1
	mov	r0, r7
	mov	r1, r4
	bl	__aeabi_ldivmod
	mov	r5, r2
	mov	r6, r3
	ldr	r2, [sp, #48]                   @ 4-byte Reload
	mov	r0, r7
	ldr	r3, [sp, #44]                   @ 4-byte Reload
	mov	r1, r4
	bl	__aeabi_uldivmod
	str	r11, [sp]
	mov	r2, r0
	stmib	sp, {r8, r10}
	mov	r3, r1
	str	r9, [sp, #12]
	str	r5, [sp, #16]
	str	r6, [sp, #20]
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	add	r0, r0, #8
	cmp	r0, #40
	bne	.LBB0_1
@ %bb.2:
	movw	r0, #39321
	add	r5, sp, #104
	movt	r0, #16369
	mvn	r2, #6
	str	r0, [sp, #108]
	movw	r0, #39322
	movt	r0, #39321
	str	r0, [sp, #104]
	@APP
	@NO_APP
	ldr	r0, [sp, #104]
	str	r2, [sp, #104]
	ldr	r1, [sp, #108]
	@APP
	@NO_APP
	ldr	r2, [sp, #104]
	bl	__powidf2
	mov	r2, r0
	ldr	r0, .LCPI0_4
	mov	r3, r1
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	movw	r0, #0
	mov	r1, #0
	movt	r0, #16376
	str	r1, [sp, #104]
	str	r0, [sp, #108]
	mov	r0, #1073741824
	str	r0, [sp, #116]
	movw	r0, #0
	str	r1, [sp, #112]
	movt	r0, #16336
	@APP
	@NO_APP
	ldr	r9, [sp, #108]
	str	r0, [sp, #108]
	movw	r0, #0
	movt	r0, #49160
	ldr	r8, [sp, #104]
	ldr	r4, [sp, #112]
	ldr	r11, [sp, #116]
	str	r0, [sp, #116]
	mov	r0, r8
	str	r1, [sp, #104]
	str	r1, [sp, #112]
	mov	r1, r9
	@APP
	@NO_APP
	ldr	r7, [sp, #112]
	ldr	r3, [sp, #116]
	ldr	r6, [sp, #104]
	mov	r2, r7
	ldr	r10, [sp, #108]
	str	r3, [sp, #44]                   @ 4-byte Spill
	bl	__aeabi_dmul
	str	r0, [sp, #52]                   @ 4-byte Spill
	mov	r5, r1
	mov	r0, r4
	mov	r1, r11
	mov	r2, r6
	mov	r3, r10
	bl	__aeabi_dmul
	ldr	r2, [sp, #52]                   @ 4-byte Reload
	mov	r3, r5
	bl	__aeabi_dadd
	str	r0, [sp, #52]                   @ 4-byte Spill
	mov	r0, r8
	str	r1, [sp, #48]                   @ 4-byte Spill
	mov	r1, r9
	mov	r2, r6
	mov	r3, r10
	str	r9, [sp, #36]                   @ 4-byte Spill
	mov	r9, r4
	str	r8, [sp, #32]                   @ 4-byte Spill
	str	r6, [sp, #40]                   @ 4-byte Spill
	bl	__aeabi_dmul
	ldr	r3, [sp, #44]                   @ 4-byte Reload
	mov	r4, r0
	mov	r5, r1
	mov	r0, r9
	mov	r1, r11
	mov	r2, r7
	mov	r8, r11
	bl	__aeabi_dmul
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dsub
	mov	r2, r0
	mov	r3, r1
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_25
.LBB0_3:
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	movw	r6, #0
	str	r0, [sp, #96]
	movt	r6, #16336
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	str	r0, [sp, #100]
	add	r0, sp, #88
	str	r4, [sp, #44]                   @ 4-byte Spill
	str	r4, [sp, #88]
	str	r5, [sp, #40]                   @ 4-byte Spill
	str	r5, [sp, #92]
	movw	r5, #0
	@APP
	@NO_APP
	movt	r5, #49160
	ldr	r3, [sp, #92]
	str	r6, [sp, #92]
	mov	r6, #0
	ldr	r2, [sp, #88]
	ldr	r1, [sp, #96]
	ldr	r7, [sp, #100]
	str	r6, [sp, #88]
	str	r5, [sp, #100]
	str	r6, [sp, #96]
	@APP
	@NO_APP
	stm	sp, {r1, r7}
	ldr	r0, [sp, #88]
	str	r0, [sp, #8]
	add	r0, sp, #88
	ldr	r6, [sp, #92]
	ldr	r5, [sp, #96]
	ldr	r4, [sp, #100]
	str	r6, [sp, #12]
	str	r5, [sp, #16]
	str	r4, [sp, #20]
	bl	__divdc3
	ldr	r0, [sp, #92]
	movw	r1, #0
	str	r0, [sp, #36]                   @ 4-byte Spill
	movt	r1, #49216
	ldr	r0, [sp, #96]
	str	r0, [sp, #32]                   @ 4-byte Spill
	ldr	r0, [sp, #100]
	str	r0, [sp, #28]                   @ 4-byte Spill
	mov	r0, #1073741824
	str	r0, [sp, #60]
	mov	r0, #1069547520
	str	r0, [sp, #56]
	add	r0, sp, #56
	ldr	r10, [sp, #88]
	@APP
	@NO_APP
	ldr	r7, [sp, #60]
	str	r1, [sp, #60]
	mov	r1, #1048576000
	ldr	r9, [sp, #56]
	str	r1, [sp, #56]
	@APP
	@NO_APP
	ldr	r6, [sp, #60]
	mov	r0, r9
	ldr	r5, [sp, #56]
	mov	r1, r6
	bl	__aeabi_fmul
	mov	r4, r0
	mov	r0, r7
	mov	r1, r5
	bl	__aeabi_fmul
	mov	r1, r4
	bl	__aeabi_fadd
	mov	r8, r0
	mov	r0, r9
	mov	r1, r5
	bl	__aeabi_fmul
	mov	r4, r0
	mov	r0, r7
	mov	r1, r6
	bl	__aeabi_fmul
	mov	r1, r0
	mov	r0, r4
	bl	__aeabi_fsub
	mov	r1, r0
	mov	r11, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_27
.LBB0_4:
	movw	r0, #0
	str	r11, [sp, #56]
	str	r8, [sp, #60]
	add	r3, sp, #56
	@APP
	@NO_APP
	movt	r0, #49216
	ldr	r2, [sp, #60]
	str	r0, [sp, #60]
	mov	r0, #1048576000
	ldr	r1, [sp, #56]
	str	r0, [sp, #56]
	@APP
	@NO_APP
	ldr	r0, [sp, #60]
	ldr	r3, [sp, #56]
	str	r0, [sp]
	add	r0, sp, #72
	bl	__divsc3
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	str	r0, [sp]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	ldr	r5, [sp, #72]
	stmib	sp, {r0, r10}
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	str	r0, [sp, #12]
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	str	r0, [sp, #16]
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	str	r0, [sp, #20]
	ldr	r9, [sp, #76]
	ldr	r0, .LCPI0_5
	ldr	r2, [sp, #44]                   @ 4-byte Reload
	ldr	r3, [sp, #40]                   @ 4-byte Reload
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	mov	r0, r8
	bl	__aeabi_f2d
	mov	r10, r0
	mov	r0, r5
	mov	r8, r1
	bl	__aeabi_f2d
	mov	r5, r0
	mov	r0, r9
	mov	r6, r1
	bl	__aeabi_f2d
	mov	r7, r0
	mov	r0, r11
	mov	r4, r1
	bl	__aeabi_f2d
	mov	r2, r0
	add	r0, sp, #8
	str	r10, [sp]
	mov	r3, r1
	str	r8, [sp, #4]
	stm	r0, {r5, r6, r7}
	str	r4, [sp, #20]
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	movw	r0, #58428
	movw	r1, #30108
	movt	r0, #32311
	movt	r1, #34816
	str	r0, [sp, #60]
	add	r7, sp, #56
	str	r1, [sp, #56]
	add	r5, sp, #56
	str	r0, [sp, #68]
	add	r12, sp, #8
	str	r1, [sp, #64]
	@APP
	@NO_APP
	ldm	r7, {r2, r3, r7}
	ldr	r6, [sp, #68]
	str	r0, [sp, #60]
	str	r1, [sp, #56]
	str	r0, [sp, #68]
	str	r1, [sp, #64]
	@APP
	@NO_APP
	add	r5, sp, #56
	str	r7, [sp]
	ldr	r4, [sp, #68]
	ldm	r5, {r0, r1, r5}
	str	r6, [sp, #4]
	stm	r12, {r0, r1, r5}
	add	r0, sp, #56
	str	r4, [sp, #20]
	bl	__divdc3
	ldr	r1, [sp, #68]
	ldr	r0, [sp, #64]
	ldr	r2, [sp, #56]
	strd	r0, r1, [sp]
	ldr	r3, [sp, #60]
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	dmb	ish
	ldr	r8, .LCPI0_8
.LPC0_8:
	add	r8, pc, r8
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	ldrexd	r2, r3, [r8]
	add	r1, r3, #2
	mov	r0, r2
	strexd	r7, r0, r1, [r8]
	cmp	r7, #0
	bne	.LBB0_5
@ %bb.6:
	dmb	ish
	ldr	r0, .LCPI0_9
.LPC0_9:
	add	r0, pc, r0
	bl	printf
	mov	r1, #0
	mov	r0, #6
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	ldrexd	r2, r3, [r8]
	strexd	r7, r0, r1, [r8]
	cmp	r7, #0
	bne	.LBB0_7
@ %bb.8:
	dmb	ish
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldrexd	r6, r7, [r8]
	eor	r0, r6, #6
	orrs	r0, r0, r7
	bne	.LBB0_12
@ %bb.9:
	mov	r1, #0
	dmb	ish
	mov	r0, #9
.LBB0_10:                               @ =>This Inner Loop Header: Depth=1
	strexd	r2, r0, r1, [r8]
	cmp	r2, #0
	beq	.LBB0_13
@ %bb.11:                               @   in Loop: Header=BB0_10 Depth=1
	ldrexd	r6, r7, [r8]
	eor	r2, r6, #6
	orrs	r2, r2, r7
	beq	.LBB0_10
.LBB0_12:
	mov	r1, #0
	clrex
	b	.LBB0_14
.LBB0_13:
	dmb	ish
	mov	r1, #1
.LBB0_14:
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	ldrexd	r4, r5, [r8]
	eor	r0, r5, r7
	eor	r1, r4, r6
	orrs	r0, r1, r0
	bne	.LBB0_18
@ %bb.15:
	mov	r1, #0
	dmb	ish
	mov	r0, #10
.LBB0_16:                               @ =>This Inner Loop Header: Depth=1
	strexd	r2, r0, r1, [r8]
	cmp	r2, #0
	beq	.LBB0_19
@ %bb.17:                               @   in Loop: Header=BB0_16 Depth=1
	ldrexd	r4, r5, [r8]
	eor	r2, r5, r7
	eor	r3, r4, r6
	orrs	r2, r3, r2
	beq	.LBB0_16
.LBB0_18:
	mov	r1, #0
	clrex
	b	.LBB0_20
.LBB0_19:
	mov	r1, #1
.LBB0_20:
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	ldrexd	r0, r1, [r8]
	clrex
	mov	r2, r4
	mov	r3, r5
	strd	r0, r1, [sp]
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_14
.LPC0_14:
	add	r0, pc, r0
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	orr	r2, r1, #24
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB0_21
@ %bb.22:
	dmb	ish
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r0]
	and	r3, r2, #28
	strex	r7, r3, [r0]
	cmp	r7, #0
	bne	.LBB0_23
@ %bb.24:
	dmb	ish
	ldr	r3, .LCPI0_15
.LPC0_15:
	ldr	r3, [pc, r3]
	ldr	r0, .LCPI0_16
.LPC0_16:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #124
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_25:
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	str	r7, [sp, #28]                   @ 4-byte Spill
	mov	r2, r0
	ldr	r11, [sp, #40]                  @ 4-byte Reload
	mov	r3, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	beq	.LBB0_3
@ %bb.26:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	str	r0, [sp, #16]
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	ldr	r3, [sp, #36]                   @ 4-byte Reload
	str	r0, [sp, #20]
	add	r0, sp, #104
	str	r9, [sp]
	stmib	sp, {r8, r11}
	str	r10, [sp, #12]
	bl	__muldc3
	ldr	r4, [sp, #104]
	ldr	r5, [sp, #108]
	ldr	r0, [sp, #112]
	str	r0, [sp, #52]                   @ 4-byte Spill
	ldr	r0, [sp, #116]
	str	r0, [sp, #48]                   @ 4-byte Spill
	b	.LBB0_3
.LBB0_27:
	mov	r0, r8
	mov	r1, r8
	bl	__aeabi_fcmpun
	cmp	r0, #0
	beq	.LBB0_4
@ %bb.28:
	add	r0, sp, #80
	mov	r1, r9
	mov	r2, r7
	mov	r3, r5
	str	r6, [sp]
	bl	__mulsc3
	ldr	r11, [sp, #80]
	ldr	r8, [sp, #84]
	b	.LBB0_4
	.p2align	2
@ %bb.29:
.LCPI0_0:
	.long	bits.values-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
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
	.long	shared-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.7-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.7-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.8-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.8-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.9-(.LPC0_13+8)
.LCPI0_14:
	.long	small-(.LPC0_14+8)
.LCPI0_15:
	.long	small-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.10-(.LPC0_16+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	bits.values,%object             @ @bits.values
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
bits.values:
	.long	1                               @ 0x1
	.long	0
	.long	128                             @ 0x80
	.long	0
	.long	0                               @ 0xf0f0f0f000000000
	.long	4042322160
	.long	1                               @ 0x8000000000000001
	.long	2147483648
	.long	2309737967                      @ 0x123456789abcdef
	.long	19088743
	.size	bits.values, 40

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d %d %d %d %d %llx\n"
	.size	.L.str, 21

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%llx %llx %llx "
	.size	.L.str.1, 16

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"%llu %llu %lld %lld\n"
	.size	.L.str.2, 21

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%.15g\n"
	.size	.L.str.3, 7

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%.14g %.14g %.14g %.14g\n"
	.size	.L.str.4, 25

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%.6g %.6g %.6g %.6g\n"
	.size	.L.str.5, 21

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%.14g %.14g\n"
	.size	.L.str.6, 13

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"%llu "
	.size	.L.str.7, 6

	.type	shared,%object                  @ @shared
	.data
	.p2align	3, 0x0
shared:
	.long	5                               @ 0x5
	.long	0
	.size	shared, 8

	.type	.L.str.8,%object                @ @.str.8
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.8:
	.asciz	"%d "
	.size	.L.str.8, 4

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%llu %llu "
	.size	.L.str.9, 11

	.type	small,%object                   @ @small
	.data
	.p2align	2, 0x0
small:
	.long	7                               @ 0x7
	.size	small, 4

	.type	.L.str.10,%object               @ @.str.10
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.10:
	.asciz	"%u %u %u\n"
	.size	.L.str.10, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym shared
	.addrsig_sym small
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
