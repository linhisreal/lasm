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
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#92
	sub	sp, #92
	add	r0, sp, #68
	mov.w	r1, #-2147483648
	adds	r0, #23
	movw	r8, #52429
	str	r0, [sp, #8]                    @ 4-byte Spill
	mvn	r0, #-2147483648
	add	r0, r1
	movw	r10, #435
	str	r0, [sp, #4]                    @ 4-byte Spill
	movt	r8, #52428
	movs	r0, #0
.LBB0_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_16 Depth 2
	ldr	r1, .LCPI0_3
	mov.w	r11, #256
.LPC0_0:
	add	r1, pc
	add.w	r2, r1, r0, lsl #3
	ldrd	r6, lr, [r2]
	ldr	r2, .LCPI0_4
	cmp	r6, #0
	rbit	r3, lr
	rbit	r7, r6
.LPC0_1:
	add	r2, pc
	clz	r3, r3
	str	r2, [sp, #48]                   @ 4-byte Spill
	add.w	r3, r3, #32
	ldrd	r2, r12, [r2]
	it	ne
	clzne	r3, r7
	clz	r7, r6
	cmp.w	lr, #0
	add.w	r7, r7, #32
	it	ne
	clzne	r7, lr
	eor.w	r2, r2, r7
	cmp	r0, #6
	umull	r7, r5, r2, r10
	eor.w	r3, r3, r7
	umull	r4, r7, r3, r10
	mla	r2, r2, r11, r5
	str	r4, [sp, #64]                   @ 4-byte Spill
	mla	r3, r3, r11, r7
	mvn	r7, #5
	it	lo
	movlo	r7, #3
	add	r7, r0
	mla	r2, r12, r10, r2
	add.w	r1, r1, r7, lsl #3
	ldrd	r12, r4, [r1]
	mla	r2, r2, r10, r3
	subs	r3, r0, #6
	it	lo
	movlo	r3, r0
	ldr	r1, .LCPI0_5
.LPC0_2:
	add	r1, pc
	ldr.w	r9, [r1, r3, lsl #2]
	ldr	r5, [sp, #64]                   @ 4-byte Reload
	str	r6, [sp, #56]                   @ 4-byte Spill
	clz	r3, r9
	str.w	r9, [sp, #60]                   @ 4-byte Spill
	eors	r3, r5
	umull	r7, r5, r3, r10
	mla	r3, r3, r11, r5
	mla	r2, r2, r10, r3
	rbit	r3, r9
	str	r3, [sp, #40]                   @ 4-byte Spill
	clz	r3, r3
	eors	r3, r7
	umull	r7, r5, r3, r10
	mla	r3, r3, r11, r5
	mla	r2, r2, r10, r3
	adds.w	r3, r12, r6
	adc.w	r5, r4, lr
	eors	r3, r7
	eor.w	r2, r2, r5
	umull	r7, r5, r3, r10
	mla	r3, r3, r11, r5
	mla	r2, r2, r10, r3
	subs.w	r3, r6, r12
	sbc.w	r5, lr, r4
	eors	r3, r7
	eor.w	r2, r2, r5
	umull	r7, r5, r3, r10
	mla	r3, r3, r11, r5
	mla	r2, r2, r10, r3
	umull	r3, r5, r12, r6
	eors	r3, r7
	mla	r5, r12, lr, r5
	mla	r5, r4, r6, r5
	eor.w	r2, r2, r5
	umull	r5, r7, r3, r10
	mla	r3, r3, r11, r7
	mla	r9, r2, r10, r3
	adds	r2, r0, #1
	subs	r0, #5
	str	r2, [sp, #44]                   @ 4-byte Spill
	it	lo
	movlo	r0, r2
	ldr.w	r6, [r1, r0, lsl #2]
	orrs.w	r0, r12, r4
	str	r4, [sp, #64]                   @ 4-byte Spill
	str	r6, [sp, #52]                   @ 4-byte Spill
	beq	.LBB0_4
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	ldr.w	r11, [sp, #56]                  @ 4-byte Reload
	mov	r3, r4
	mov	r1, lr
	mov	r2, r12
	mov	r4, r12
	str.w	lr, [sp, #36]                   @ 4-byte Spill
	mov	r0, r11
	bl	__aeabi_uldivmod
	eor.w	r2, r0, r5
	umull	r3, r12, r0, r4
	ldr.w	lr, [sp, #36]                   @ 4-byte Reload
	umull	r5, r7, r2, r10
	subs.w	r3, r11, r3
	eor.w	r3, r3, r5
	umull	r6, r5, r3, r10
	str	r6, [sp, #32]                   @ 4-byte Spill
	mov.w	r6, #256
	mla	r5, r3, r6, r5
	ldr	r3, [sp, #64]                   @ 4-byte Reload
	mla	r2, r2, r6, r7
	eor.w	r7, r1, r9
	mla	r0, r0, r3, r12
	ldr	r3, [sp, #64]                   @ 4-byte Reload
	mov	r12, r4
	mla	r2, r7, r10, r2
	mla	r0, r1, r4, r0
	sbc.w	r0, lr, r0
	eor.w	r0, r0, r2
	mla	r9, r0, r10, r5
	mov.w	r0, #-2147483648
	eor.w	r0, r0, lr
	orrs.w	r0, r0, r11
	itttt	eq
	moveq.w	r0, #-1
	eoreq.w	r0, r0, r12
	ldreq	r1, [sp, #4]                    @ 4-byte Reload
	eoreq	r1, r3
	it	eq
	orrseq.w	r0, r0, r1
	beq	.LBB0_5
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r5, [sp, #56]                   @ 4-byte Reload
	mov	r1, lr
	mov	r2, r12
	mov	r0, r5
	bl	__aeabi_ldivmod
	umull	r2, r3, r0, r4
	ldr	r7, [sp, #64]                   @ 4-byte Reload
	eor.w	r9, r9, r1
	ldr.w	lr, [sp, #36]                   @ 4-byte Reload
	mov	r12, r4
	mla	r3, r0, r7, r3
	mla	r7, r1, r4, r3
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	subs	r3, r5, r2
	eor.w	r0, r0, r1
	sbc.w	r2, lr, r7
	b	.LBB0_6
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r5, #1
	mov.w	r4, #256
	umull	r1, r2, r0, r10
	mov.w	r5, #256
	eor	r1, r1, #2
	mla	r0, r0, r4, r2
	umull	r2, r3, r1, r10
	mla	r7, r9, r10, r0
	eor	r0, r2, #3
	mla	r1, r1, r4, r3
	movs	r2, #0
	movs	r3, #4
	mla	r9, r7, r10, r1
	b	.LBB0_7
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	movs	r2, #0
	movs	r3, #4
	eor	r0, r0, #3
.LBB0_6:                                @   in Loop: Header=BB0_1 Depth=1
	mov.w	r5, #256
	ldr	r6, [sp, #52]                   @ 4-byte Reload
.LBB0_7:                                @   in Loop: Header=BB0_1 Depth=1
	umull	r1, r7, r0, r10
	eor.w	r3, r3, r1
	mla	r0, r0, r5, r7
	umull	r1, r7, r3, r10
	mla	r0, r9, r10, r0
	mla	r3, r3, r5, r7
	eor.w	r0, r0, r2
	mla	r0, r0, r10, r3
	cbz	r6, .LBB0_13
@ %bb.8:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r4, [sp, #60]                   @ 4-byte Reload
	udiv	r2, r4, r6
	cmp.w	r4, #-2147483648
	eor.w	r1, r1, r2
	mls	r2, r2, r6, r4
	umull	r3, r7, r1, r10
	mla	r1, r1, r5, r7
	eor.w	r5, r3, r2
	mla	r1, r0, r10, r1
	str	r1, [sp, #36]                   @ 4-byte Spill
	it	eq
	addseq.w	r0, r6, #1
	beq	.LBB0_14
@ %bb.9:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	sdiv	r0, r0, r6
	b	.LBB0_15
	.p2align	2
@ %bb.10:
.LCPI0_3:
	.long	values-(.LPC0_0+4)
	.p2align	2
@ %bb.11:
.LCPI0_4:
	.long	h-(.LPC0_1+4)
	.p2align	2
@ %bb.12:
.LCPI0_5:
	.long	small-(.LPC0_2+4)
	.p2align	1
.LBB0_13:                               @   in Loop: Header=BB0_1 Depth=1
	eor	r1, r1, #5
	umull	r2, r3, r1, r10
	mla	r1, r1, r5, r3
	eor	r5, r2, #6
	mla	r0, r0, r10, r1
	str	r0, [sp, #36]                   @ 4-byte Spill
.LBB0_14:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #7
.LBB0_15:                               @   in Loop: Header=BB0_1 Depth=1
	ldr.w	r9, [sp, #56]                   @ 4-byte Reload
	movw	r10, #435
	str	r0, [sp, #28]                   @ 4-byte Spill
	and	r0, r12, #63
	rsb.w	r1, r0, #32
	mov	r11, lr
	lsr.w	r2, r9, r0
	lsl.w	r3, lr, r1
	str	r1, [sp, #24]                   @ 4-byte Spill
	orr.w	lr, r2, r3
	str	r5, [sp, #16]                   @ 4-byte Spill
	subs.w	r3, r0, #32
	mov	r7, lr
	it	pl
	lsrpl.w	r7, r11, r3
	lsl.w	r1, r9, r0
	it	pl
	movpl	r1, #0
	str.w	r12, [sp, #32]                  @ 4-byte Spill
	umull	r12, r4, r5, r10
	ldr	r2, [sp, #28]                   @ 4-byte Reload
	mov.w	r6, #256
	cmp	r3, #0
	str	r4, [sp, #20]                   @ 4-byte Spill
	eor.w	r4, r12, r2
	umull	r5, r2, r4, r10
	mov	r12, r9
	eor.w	r1, r1, r5
	str	r2, [sp, #12]                   @ 4-byte Spill
	umull	r5, r2, r1, r10
	eor.w	r5, r5, r7
	umull	r9, r7, r5, r10
	mla	r1, r1, r6, r2
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	str.w	r9, [sp, #28]                   @ 4-byte Spill
	mla	r9, r5, r6, r7
	mla	r7, r4, r6, r2
	ldrd	r4, r5, [sp, #16]               @ 8-byte Folded Reload
	mla	r4, r4, r6, r5
	ldr	r5, [sp, #36]                   @ 4-byte Reload
	mla	r4, r5, r10, r4
	ldr	r5, [sp, #24]                   @ 4-byte Reload
	mla	r7, r4, r10, r7
	lsr.w	r4, r12, r5
	lsl.w	r5, r11, r0
	orr.w	r5, r5, r4
	it	pl
	lslpl.w	r5, r12, r3
	eor.w	r7, r7, r5
	mla	r1, r7, r10, r1
	lsr.w	r7, r11, r0
	it	pl
	movpl	r7, #0
	asr.w	r0, r11, r0
	cmp	r3, #0
	it	pl
	asrpl.w	r0, r11, #31
	it	pl
	asrpl.w	lr, r11, r3
	eor.w	r1, r1, r7
	ldr	r4, [sp, #60]                   @ 4-byte Reload
	mla	r1, r1, r10, r9
	ldr.w	r9, [sp, #32]                   @ 4-byte Reload
	ldr	r5, [sp, #52]                   @ 4-byte Reload
	eor.w	r0, r0, r1
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	eor.w	r1, r1, lr
	ldr.w	lr, [sp, #64]                   @ 4-byte Reload
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	mla	r0, r0, r10, r1
	and	r1, r9, #31
	lsl.w	r3, r4, r1
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	mla	r0, r0, r10, r2
	lsr.w	r2, r4, r1
	eor.w	r2, r2, r3
	asr.w	r1, r4, r1
	umull	r3, r7, r2, r10
	eor.w	r1, r1, r3
	mla	r2, r2, r6, r7
	mla	r0, r0, r10, r2
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	mla	r0, r0, r10, r1
	lsl.w	r1, r12, #19
	orr.w	r1, r1, r11, lsr #13
	eor.w	r0, r0, r1
	lsl.w	r1, r11, #19
	orr.w	r1, r1, r12, lsr #13
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	mla	r0, r0, r10, r1
	rev.w	r1, r12
	eor.w	r0, r0, r1
	rev.w	r1, r11
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	mla	r0, r0, r10, r1
	rev	r1, r4
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	ldr	r3, [sp, #40]                   @ 4-byte Reload
	mla	r0, r0, r10, r1
	uxth	r1, r4
	eor.w	r1, r1, r3
	ubfx	r3, r4, #5, #10
	eor.w	r1, r1, r3
	sxtb	r3, r5
	eor.w	r1, r1, r3
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	mla	r0, r0, r10, r1
	umull	r1, r3, r5, r4
	eor.w	r1, r1, r2
	eor.w	r0, r0, r3
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	mla	r0, r0, r10, r1
	smull	r1, r3, r5, r4
	eor.w	r1, r1, r2
	eor.w	r0, r0, r3
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	subs.w	r3, r12, r9
	sbcs.w	r3, r11, lr
	mov.w	r3, #0
	it	lo
	movlo	r3, #1
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r10
	mla	r1, r0, r10, r1
	mov.w	r0, #0
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	mov.w	r2, #0
	it	lt
	movlt	r2, #1
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	mov.w	r2, #0
	it	hs
	movhs	r2, #1
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	mov.w	r2, #0
	it	ge
	movge	r2, #1
	eors	r2, r3
	umull	r3, r7, r2, r10
	cmp	r4, r5
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	mov.w	r2, #0
	it	lo
	movlo	r2, #1
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r10
	cmp	r4, r5
	eor.w	r5, r11, lr
	mov.w	lr, #0
	mov.w	r11, #-858993460
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	mov.w	r2, #0
	it	lt
	movlt	r2, #1
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	eor.w	r7, r12, r9
	orrs.w	r7, r7, r5
	mla	r1, r1, r10, r2
	mov.w	r2, #13
	it	eq
	moveq	r2, #11
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	ubfx	r2, r12, #4, #8
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	sxtb.w	r2, r12
	eor.w	r3, r3, r2
	umull	r7, r5, r3, r10
	eor.w	r1, r1, r2, asr #31
	sxth.w	r2, r12
	mla	r3, r3, r6, r5
	mla	r1, r1, r10, r3
	eor.w	r3, r7, r2
	umull	r7, r5, r3, r10
	eor.w	r1, r1, r2, asr #31
	mla	r3, r3, r6, r5
	mla	r2, r1, r10, r3
	eor.w	r3, r7, r12
	umull	r1, r7, r3, r10
	eor.w	r2, r2, r12, asr #31
	add.w	r12, sp, #68
	mla	r3, r3, r6, r7
	mla	r2, r2, r10, r3
	ldr	r3, [sp, #48]                   @ 4-byte Reload
	strd	r1, r2, [r3]
	movs	r3, #10
	strb.w	r3, [sp, #91]
.LBB0_16:                               @   Parent Loop BB0_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr.w	r3, r1, #1
	add.w	r6, r12, r0
	orr.w	r3, r3, r2, lsl #31
	subs	r0, #1
	adds.w	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r8
	bic	r5, r4, #3
	add.w	r5, r5, r4, lsr #2
	lsr.w	r4, r2, #1
	subs	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r8
	sbc	r4, r4, #0
	mla	r3, r3, r11, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, lr, r2
	mla	r3, r4, r8, r3
	orr	r5, r5, #48
	mov	r1, r7
	strb	r5, [r6, #22]
	mov	r2, r3
	blo	.LBB0_16
@ %bb.17:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	rsb.w	r2, r0, #1
	movs	r7, #4
	add	r1, r0
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	cmp	r0, #9
	bne.w	.LBB0_1
@ %bb.18:
	movs	r0, #0
	add	sp, #92
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
@ %bb.19:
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
