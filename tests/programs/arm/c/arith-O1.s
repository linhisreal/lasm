# exit: 0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.cpu	cortex-a15
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	neon-vfpv4
	.eabi_attribute	36, 1	@ Tag_FP_HP_extension
	.eabi_attribute	42, 1	@ Tag_MPextension_use
	.eabi_attribute	44, 2	@ Tag_DIV_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	68, 3	@ Tag_Virtualization_use
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	28, 1	@ Tag_ABI_VFP_args
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"arith.c"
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
	add	r0, sp, #52
	add	r0, r0, #23
	str	r0, [sp, #4]                    @ 4-byte Spill
	mov	r9, #256
	movw	r5, #435
	mov	lr, #0
.LBB0_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_16 Depth 2
	ldr	r6, .LCPI0_0
.LPC0_0:
	add	r6, pc, r6
	add	r0, r6, lr, lsl #3
	ldrd	r10, r11, [r0]
	rbit	r0, r10
	rbit	r1, r11
	clz	r1, r1
	add	r1, r1, #32
	cmp	r10, #0
	clzne	r1, r0
	clz	r0, r10
	add	r0, r0, #32
	cmp	r11, #0
	clzne	r0, r11
	ldr	r2, .LCPI0_1
.LPC0_1:
	ldr	r2, [pc, r2]
	eor	r0, r2, r0
	umull	r2, r3, r0, r5
	eor	r1, r2, r1
	umull	r2, r7, r1, r5
	mla	r1, r1, r9, r7
	mla	r0, r0, r9, r3
	ldr	r8, .LCPI0_2
.LPC0_2:
	add	r8, pc, r8
	ldr	r3, [r8, #4]
	mla	r0, r3, r5, r0
	mla	r0, r0, r5, r1
	add	r1, lr, #3
	movw	r3, #36409
	movt	r3, #14563
	umull	r3, r7, r1, r3
	lsr	r3, r7, #1
	add	r3, r3, r3, lsl #3
	sub	r1, r1, r3
	add	r1, r6, r1, lsl #3
	movw	r7, #435
	ldrd	r4, r5, [r1]
	movw	r6, #43691
	movt	r6, #43690
	umull	r1, r3, lr, r6
	lsr	r1, r3, #2
	add	r1, r1, r1, lsl #1
	sub	r1, lr, r1, lsl #1
	ldr	r12, .LCPI0_3
.LPC0_3:
	add	r12, pc, r12
	ldr	r6, [r12, r1, lsl #2]
	clz	r1, r6
	eor	r1, r2, r1
	umull	r2, r3, r1, r7
	mla	r1, r1, r9, r3
	mla	r0, r0, r7, r1
	str	r6, [sp, #36]                   @ 4-byte Spill
	rbit	r1, r6
	str	r1, [sp, #24]                   @ 4-byte Spill
	clz	r1, r1
	eor	r1, r2, r1
	umull	r2, r3, r1, r7
	mla	r1, r1, r9, r3
	mla	r0, r0, r7, r1
	adds	r1, r4, r10
	adc	r3, r5, r11
	eor	r0, r0, r3
	eor	r1, r2, r1
	umull	r2, r3, r1, r7
	mla	r1, r1, r9, r3
	mla	r0, r0, r7, r1
	subs	r1, r10, r4
	sbc	r3, r11, r5
	eor	r0, r0, r3
	eor	r1, r2, r1
	umull	r2, r3, r1, r7
	mla	r1, r1, r9, r3
	mla	r0, r0, r7, r1
	umull	r1, r3, r4, r10
	mla	r3, r4, r11, r3
	mla	r3, r5, r10, r3
	eor	r0, r0, r3
	eor	r1, r2, r1
	umull	r6, r2, r1, r7
	mla	r1, r1, r9, r2
	mla	r3, r0, r7, r1
	str	r6, [r8]
	str	r3, [r8, #4]
	add	lr, lr, #1
	movw	r0, #43691
	movt	r0, #43690
	umull	r0, r1, lr, r0
	lsr	r0, r1, #2
	add	r0, r0, r0, lsl #1
	str	lr, [sp, #28]                   @ 4-byte Spill
	sub	r0, lr, r0, lsl #1
	ldr	r0, [r12, r0, lsl #2]
	str	r0, [sp, #32]                   @ 4-byte Spill
	orrs	r12, r4, r5
	strd	r4, r5, [sp, #40]               @ 8-byte Spill
	beq	.LBB0_3
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r10
	mov	r1, r11
	mov	r8, r4
	mov	r9, r5
	mov	r2, r8
	mov	r5, r3
	mov	r3, r9
	mov	r4, r12
	bl	__aeabi_uldivmod
	mov	r12, r4
	ldr	lr, .LCPI0_4
.LPC0_4:
	add	lr, pc, lr
	eor	r2, r0, r6
	umull	r4, r3, r2, r7
	mov	r6, #256
	mla	r2, r2, r6, r3
	eor	r3, r1, r5
	mla	r3, r3, r7, r2
	umull	r2, r7, r0, r8
	mla	r0, r0, r9, r7
	mla	r0, r1, r8, r0
	mov	r9, #256
	str	r4, [lr]
	str	r3, [lr, #4]
	subs	r1, r10, r2
	sbc	r0, r11, r0
	movw	r5, #435
	b	.LBB0_4
.LBB0_3:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r6, #1
	umull	r2, r1, r0, r7
	mla	r0, r0, r9, r1
	mla	r3, r3, r7, r0
	strd	r2, r3, [r8]
	mov	r0, #0
	mov	r1, #2
	movw	r5, #435
	mov	lr, r8
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r2, .LCPI0_5
.LPC0_5:
	ldr	r2, [pc, r2]
	eor	r1, r2, r1
	umull	r6, r2, r1, r5
	ldr	r3, [lr, #4]
	mla	r1, r1, r9, r2
	eor	r0, r3, r0
	mla	r7, r0, r5, r1
	strd	r6, r7, [lr]
	cmp	r12, #0
	beq	.LBB0_7
@ %bb.5:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r11, #-2147483648
	orrs	r0, r10, r0
	ldrd	r8, r9, [sp, #40]               @ 8-byte Reload
	andeq	r0, r8, r9
	cmneq	r0, #1
	beq	.LBB0_8
@ %bb.6:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r10
	mov	r1, r11
	mov	r2, r8
	mov	r3, r9
	bl	__aeabi_ldivmod
	ldr	lr, .LCPI0_6
.LPC0_6:
	add	lr, pc, lr
	eor	r2, r0, r6
	umull	r4, r3, r2, r5
	mov	r6, #256
	mla	r2, r2, r6, r3
	eor	r3, r1, r7
	mla	r3, r3, r5, r2
	umull	r2, r7, r0, r8
	mla	r0, r0, r9, r7
	mla	r0, r1, r8, r0
	mov	r9, #256
	str	r4, [lr]
	str	r3, [lr, #4]
	subs	r1, r10, r2
	sbc	r0, r11, r0
	b	.LBB0_10
.LBB0_7:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r6, #3
	umull	r2, r1, r0, r5
	b	.LBB0_9
.LBB0_8:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r6, #3
	umull	r2, r1, r0, r5
	mov	r9, #256
.LBB0_9:                                @   in Loop: Header=BB0_1 Depth=1
	mla	r0, r0, r9, r1
	mla	r3, r7, r5, r0
	strd	r2, r3, [lr]
	mov	r0, #0
	mov	r1, #4
.LBB0_10:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r4, [sp, #32]                   @ 4-byte Reload
	ldr	r2, .LCPI0_7
.LPC0_7:
	ldr	r2, [pc, r2]
	eor	r1, r2, r1
	umull	r2, r3, r1, r5
	ldr	r7, [lr, #4]
	mla	r1, r1, r9, r3
	eor	r0, r7, r0
	mla	r1, r0, r5, r1
	str	r2, [lr]
	str	r1, [lr, #4]
	cmp	r4, #0
	movw	r8, #52429
	movt	r8, #52428
	beq	.LBB0_12
@ %bb.11:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r7, [sp, #36]                   @ 4-byte Reload
	udiv	r0, r7, r4
	eor	r2, r2, r0
	umull	r6, r3, r2, r5
	mla	r2, r2, r9, r3
	mla	r1, r1, r5, r2
	mls	r0, r0, r4, r7
	str	r6, [lr]
	str	r1, [lr, #4]
	b	.LBB0_13
.LBB0_12:                               @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r2, #5
	umull	r2, r3, r0, r5
	mla	r0, r0, r9, r3
	mla	r3, r1, r5, r0
	strd	r2, r3, [lr]
	mov	r0, #6
.LBB0_13:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r1, .LCPI0_8
.LPC0_8:
	ldr	r1, [pc, r1]
	eor	r0, r1, r0
	umull	r6, r1, r0, r5
	mla	r0, r0, r9, r1
	ldr	r1, [lr, #4]
	mla	r0, r1, r5, r0
	str	r0, [sp, #20]                   @ 4-byte Spill
	str	r6, [lr]
	str	r0, [lr, #4]
	mov	r3, #7
	cmp	r4, #0
	beq	.LBB0_15
@ %bb.14:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	cmp	r0, #-2147483648
	cmneq	r4, #1
	ldrne	r0, [sp, #36]                   @ 4-byte Reload
	sdivne	r3, r0, r4
.LBB0_15:                               @   in Loop: Header=BB0_1 Depth=1
	ldrd	r0, r1, [sp, #40]               @ 8-byte Reload
	and	r2, r0, #63
	lsl	r7, r10, r2
	subs	r0, r2, #32
	movwpl	r7, #0
	eor	r1, r6, r3
	umull	r3, r6, r1, r5
	str	r6, [sp, #12]                   @ 4-byte Spill
	eor	r7, r3, r7
	lsr	r3, r10, r2
	rsb	r6, r2, #32
	orr	r12, r3, r11, lsl r6
	umull	r9, r3, r7, r5
	str	r3, [sp, #8]                    @ 4-byte Spill
	cmp	r0, #0
	mov	r3, r12
	lsrpl	r3, r11, r0
	eor	r3, r9, r3
	umull	r4, r9, r3, r5
	str	r4, [sp, #16]                   @ 4-byte Spill
	mov	lr, #256
	mla	r3, r3, lr, r9
	mov	r9, #256
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	mla	r7, r7, r9, r4
	ldr	r4, [sp, #12]                   @ 4-byte Reload
	mla	r1, r1, r9, r4
	ldr	r4, [sp, #20]                   @ 4-byte Reload
	mla	r1, r4, r5, r1
	lsr	r6, r10, r6
	orr	r6, r6, r11, lsl r2
	cmp	r0, #0
	lslpl	r6, r10, r0
	eor	r1, r1, r6
	mla	r1, r1, r5, r7
	lsr	r7, r11, r2
	movwpl	r7, #0
	eor	r1, r1, r7
	mla	r1, r1, r5, r3
	asr	r2, r11, r2
	cmp	r0, #0
	asrpl	r2, r11, #31
	eor	r1, r1, r2
	asrpl	r12, r11, r0
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	eor	r0, r0, r12
	umull	r2, r3, r0, r5
	mla	r0, r0, r9, r3
	mla	r0, r1, r5, r0
	ldrd	r6, r7, [sp, #40]               @ 8-byte Reload
	and	r1, r6, #31
	ldr	r4, [sp, #36]                   @ 4-byte Reload
	eor	r2, r2, r4, lsl r1
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	r0, r0, r5, r2
	eor	r2, r3, r4, lsr r1
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	r0, r0, r5, r2
	eor	r1, r3, r4, asr r1
	umull	r2, r3, r1, r5
	mla	r1, r1, r9, r3
	mla	r0, r0, r5, r1
	lsl	r1, r10, #19
	orr	r1, r1, r11, lsr #13
	eor	r0, r0, r1
	lsl	r1, r11, #19
	orr	r1, r1, r10, lsr #13
	eor	r1, r2, r1
	umull	r2, r3, r1, r5
	mla	r1, r1, r9, r3
	mla	r0, r0, r5, r1
	rev	r1, r10
	eor	r0, r0, r1
	rev	r1, r11
	eor	r1, r2, r1
	umull	r2, r3, r1, r5
	mla	r1, r1, r9, r3
	mla	r0, r0, r5, r1
	rev	r1, r4
	eor	r1, r2, r1
	umull	r2, r3, r1, r5
	mla	r1, r1, r9, r3
	mla	r0, r0, r5, r1
	uxth	r1, r4
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	eor	r1, r1, r3
	ubfx	r3, r4, #5, #10
	eor	r1, r1, r3
	ldr	r12, [sp, #32]                  @ 4-byte Reload
	sxtb	r3, r12
	eor	r1, r1, r3
	eor	r1, r2, r1
	umull	r2, r3, r1, r5
	mla	r1, r1, r9, r3
	mla	r0, r0, r5, r1
	umull	r1, r3, r12, r4
	eor	r0, r0, r3
	eor	r1, r2, r1
	umull	r2, r3, r1, r5
	mla	r1, r1, r9, r3
	mla	r0, r0, r5, r1
	smull	r1, r3, r12, r4
	eor	r0, r0, r3
	eor	r1, r2, r1
	umull	r2, r3, r1, r5
	mla	r1, r1, r9, r3
	mla	r1, r0, r5, r1
	mov	r0, #0
	ldrd	r6, r7, [sp, #40]               @ 8-byte Reload
	subs	r3, r10, r6
	sbcs	r3, r11, r7
	mov	r3, #0
	movwlo	r3, #1
	eor	r2, r2, r3
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	r1, r1, r5, r2
	mov	r2, #0
	movwlt	r2, #1
	eor	r2, r3, r2
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	r1, r1, r5, r2
	mov	r2, #0
	movwhs	r2, #1
	eor	r2, r3, r2
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	r1, r1, r5, r2
	mov	r2, #0
	movwge	r2, #1
	eor	r2, r3, r2
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	r1, r1, r5, r2
	cmp	r4, r12
	mov	r2, #0
	movwlo	r2, #1
	eor	r2, r3, r2
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	lr, r1, r5, r2
	cmp	r4, r12
	mov	r2, #0
	movwlt	r2, #1
	eor	r2, r3, r2
	umull	r4, r7, r2, r5
	mla	r1, r2, r9, r7
	ldrd	r2, r3, [sp, #40]               @ 8-byte Reload
	eor	r7, r10, r2
	eor	r6, r11, r3
	orrs	r7, r7, r6
	mla	r1, lr, r5, r1
	mov	r2, #13
	movweq	r2, #11
	eor	r2, r4, r2
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	r1, r1, r5, r2
	ubfx	r2, r10, #4, #8
	eor	r2, r3, r2
	umull	r3, r7, r2, r5
	mla	r2, r2, r9, r7
	mla	r1, r1, r5, r2
	sxtb	r2, r10
	eor	r3, r3, r2
	umull	r7, r6, r3, r5
	mla	r3, r3, r9, r6
	eor	r1, r1, r2, asr #31
	mla	r1, r1, r5, r3
	sxth	r2, r10
	eor	r3, r7, r2
	umull	r7, r6, r3, r5
	mla	r3, r3, r9, r6
	eor	r1, r1, r2, asr #31
	mla	r1, r1, r5, r3
	eor	r3, r7, r10
	umull	r2, r7, r3, r5
	mla	r3, r3, r9, r7
	eor	r1, r1, r10, asr #31
	mla	r3, r1, r5, r3
	ldr	lr, .LCPI0_9
.LPC0_9:
	add	lr, pc, lr
	strd	r2, r3, [lr]
	mov	r1, #10
	strb	r1, [sp, #75]
	add	r4, sp, #52
	mov	r12, #0
	movw	r10, #52428
	movt	r10, #52428
.LBB0_16:                               @   Parent Loop BB0_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr	r1, r2, #1
	orr	r1, r1, r3, lsl #31
	adds	r7, r1, r3, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r8
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r1, r1, r7
	umull	r7, r6, r1, r8
	rsc	r5, r12, r3, lsr #1
	mla	r1, r1, r10, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r2, r6, lsl #1
	mla	r1, r5, r8, r1
	orr	r6, r6, #48
	sub	r5, r4, r0
	strb	r6, [r5, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r7
	mov	r3, r1
	blo	.LBB0_16
@ %bb.17:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	sub	r1, r1, r0
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	lr, [sp, #28]                   @ 4-byte Reload
	cmp	lr, #9
	movw	r5, #435
	bne	.LBB0_1
@ %bb.18:
	mov	r0, #0
	add	sp, sp, #76
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.19:
.LCPI0_0:
	.long	values-(.LPC0_0+8)
.LCPI0_1:
	.long	h-(.LPC0_1+8)
.LCPI0_2:
	.long	h-(.LPC0_2+8)
.LCPI0_3:
	.long	small-(.LPC0_3+8)
.LCPI0_4:
	.long	h-(.LPC0_4+8)
.LCPI0_5:
	.long	h-(.LPC0_5+8)
.LCPI0_6:
	.long	h-(.LPC0_6+8)
.LCPI0_7:
	.long	h-(.LPC0_7+8)
.LCPI0_8:
	.long	h-(.LPC0_8+8)
.LCPI0_9:
	.long	h-(.LPC0_9+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	values,%object                  @ @values
	.data
	.p2align	3, 0x0
values:
	.long	0                               @ 0x0
	.long	0
	.long	1                               @ 0x1
	.long	0
	.long	7                               @ 0x7
	.long	0
	.long	0                               @ 0x8000000000000000
	.long	2147483648
	.long	1985229328                      @ 0xfedcba9876543210
	.long	4275878552
	.long	3840                            @ 0xf0000000000f00
	.long	15728640
	.long	4294967295                      @ 0xffffffff
	.long	0
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	1000000007                      @ 0x3b9aca07
	.long	0
	.size	values, 72

	.type	small,%object                   @ @small
	.p2align	2, 0x0
small:
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	2147483648                      @ 0x80000000
	.long	305419896                       @ 0x12345678
	.long	61680                           @ 0xf0f0
	.long	4294967295                      @ 0xffffffff
	.size	small, 24

	.type	h,%object                       @ @h
	.p2align	3, 0x0
h:
	.long	1939669891                      @ 0x14650fb0739d0383
	.long	342167472
	.size	h, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym values
	.addrsig_sym small
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
