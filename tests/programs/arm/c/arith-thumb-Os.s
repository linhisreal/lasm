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
	mov.w	r9, #256
	str	r0, [sp, #8]                    @ 4-byte Spill
	mvn	r0, #-2147483648
	add	r0, r1
	movw	r8, #435
	str	r0, [sp, #4]                    @ 4-byte Spill
	movs	r0, #0
.LBB0_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_15 Depth 2
	ldr	r1, .LCPI0_3
.LPC0_0:
	add	r1, pc
	add.w	r2, r1, r0, lsl #3
	ldrd	r4, r10, [r2]
	ldr	r2, .LCPI0_4
	cmp	r4, #0
	rbit	r3, r10
	rbit	r7, r4
.LPC0_1:
	add	r2, pc
	clz	r3, r3
	str	r2, [sp, #40]                   @ 4-byte Spill
	add.w	r3, r3, #32
	ldrd	r2, r12, [r2]
	it	ne
	clzne	r3, r7
	clz	r7, r4
	cmp.w	r10, #0
	add.w	r7, r7, #32
	it	ne
	clzne	r7, r10
	eor.w	r2, r2, r7
	cmp	r0, #6
	umull	r7, r5, r2, r8
	eor.w	r3, r3, r7
	umull	lr, r7, r3, r8
	mla	r2, r2, r9, r5
	mla	r3, r3, r9, r7
	mvn	r7, #5
	it	lo
	movlo	r7, #3
	add	r7, r0
	mla	r2, r12, r8, r2
	add.w	r1, r1, r7, lsl #3
	ldrd	r11, r12, [r1]
	mla	r2, r2, r8, r3
	subs	r3, r0, #6
	it	lo
	movlo	r3, r0
	ldr	r1, .LCPI0_5
.LPC0_2:
	add	r1, pc
	ldr.w	r6, [r1, r3, lsl #2]
	str.w	r10, [sp, #48]                  @ 4-byte Spill
	str	r4, [sp, #64]                   @ 4-byte Spill
	clz	r3, r6
	str	r6, [sp, #52]                   @ 4-byte Spill
	eor.w	r3, r3, lr
	umull	r7, r5, r3, r8
	mla	r3, r3, r9, r5
	mla	r2, r2, r8, r3
	rbit	r3, r6
	str	r3, [sp, #32]                   @ 4-byte Spill
	clz	r3, r3
	eors	r3, r7
	umull	r7, r5, r3, r8
	mla	r3, r3, r9, r5
	mla	r2, r2, r8, r3
	adds.w	r3, r11, r4
	adc.w	r5, r12, r10
	eors	r3, r7
	eor.w	r2, r2, r5
	umull	r7, r5, r3, r8
	mla	r3, r3, r9, r5
	mla	r2, r2, r8, r3
	subs.w	r3, r4, r11
	sbc.w	r5, r10, r12
	eors	r3, r7
	eor.w	r2, r2, r5
	umull	r7, r5, r3, r8
	mla	r3, r3, r9, r5
	mla	r2, r2, r8, r3
	umull	r3, r5, r11, r4
	eors	r3, r7
	mla	r5, r11, r10, r5
	umull	r10, r7, r3, r8
	mla	r5, r12, r4, r5
	mla	r3, r3, r9, r7
	eor.w	r2, r2, r5
	mla	r7, r2, r8, r3
	adds	r2, r0, #1
	subs	r0, #5
	str	r2, [sp, #36]                   @ 4-byte Spill
	it	lo
	movlo	r0, r2
	ldr.w	r5, [r1, r0, lsl #2]
	orrs.w	r0, r11, r12
	strd	r11, r12, [sp, #56]             @ 8-byte Folded Spill
	str	r5, [sp, #44]                   @ 4-byte Spill
	beq	.LBB0_4
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r4, [sp, #64]                   @ 4-byte Reload
	mov	r2, r11
	ldr	r6, [sp, #48]                   @ 4-byte Reload
	mov	r3, r12
	mov	r11, r7
	mov	r0, r4
	mov	r1, r6
	bl	__aeabi_uldivmod
	eor.w	r2, r0, r10
	ldr	r3, [sp, #56]                   @ 4-byte Reload
	umull	r5, r7, r2, r8
	umull	r3, r12, r0, r3
	mla	r2, r2, r9, r7
	eor.w	r7, r1, r11
	subs	r3, r4, r3
	eor.w	r3, r3, r5
	umull	lr, r5, r3, r8
	mla	r2, r7, r8, r2
	ldr	r7, [sp, #60]                   @ 4-byte Reload
	mla	r3, r3, r9, r5
	mla	r0, r0, r7, r12
	ldrd	r11, r12, [sp, #56]             @ 8-byte Folded Reload
	mla	r0, r1, r11, r0
	sbc.w	r0, r6, r0
	eor.w	r0, r0, r2
	mla	r10, r0, r8, r3
	mov.w	r0, #-2147483648
	eor.w	r0, r0, r6
	orrs.w	r0, r0, r4
	itttt	eq
	moveq.w	r0, #-1
	eoreq.w	r0, r0, r11
	ldreq	r1, [sp, #4]                    @ 4-byte Reload
	eoreq.w	r1, r1, r12
	it	eq
	orrseq.w	r0, r0, r1
	beq	.LBB0_5
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r5, [sp, #64]                   @ 4-byte Reload
	mov	r2, r11
	ldr	r6, [sp, #48]                   @ 4-byte Reload
	mov	r3, r12
	mov	r4, lr
	mov	r0, r5
	mov	r1, r6
	bl	__aeabi_ldivmod
	ldrd	r11, r12, [sp, #56]             @ 8-byte Folded Reload
	eor.w	r10, r10, r1
	umull	r2, r3, r0, r11
	mla	r3, r0, r12, r3
	eors	r0, r4
	mla	r7, r1, r11, r3
	subs	r3, r5, r2
	ldr	r5, [sp, #44]                   @ 4-byte Reload
	sbc.w	r2, r6, r7
	b	.LBB0_6
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r10, #1
	umull	r1, r2, r0, r8
	eor	r1, r1, #2
	mla	r0, r0, r9, r2
	umull	r2, r3, r1, r8
	mla	r7, r7, r8, r0
	eor	r0, r2, #3
	mla	r1, r1, r9, r3
	movs	r2, #0
	movs	r3, #4
	mla	r10, r7, r8, r1
	b	.LBB0_6
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, lr, #3
	movs	r2, #0
	movs	r3, #4
	ldr	r5, [sp, #44]                   @ 4-byte Reload
.LBB0_6:                                @   in Loop: Header=BB0_1 Depth=1
	umull	r1, r7, r0, r8
	eor.w	r3, r3, r1
	mla	r0, r0, r9, r7
	umull	r1, r7, r3, r8
	mla	r0, r10, r8, r0
	mla	r3, r3, r9, r7
	eor.w	r0, r0, r2
	mla	r0, r0, r8, r3
	cbz	r5, .LBB0_12
@ %bb.7:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r6, [sp, #52]                   @ 4-byte Reload
	udiv	r2, r6, r5
	cmp.w	r6, #-2147483648
	eor.w	r1, r1, r2
	mls	r2, r2, r5, r6
	umull	r3, r7, r1, r8
	eor.w	r12, r3, r2
	mla	r1, r1, r9, r7
	mla	r1, r0, r8, r1
	str	r1, [sp, #28]                   @ 4-byte Spill
	it	eq
	addseq.w	r0, r5, #1
	beq	.LBB0_13
@ %bb.8:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	sdiv	r4, r0, r5
	b	.LBB0_14
	.p2align	2
@ %bb.9:
.LCPI0_3:
	.long	values-(.LPC0_0+4)
	.p2align	2
@ %bb.10:
.LCPI0_4:
	.long	h-(.LPC0_1+4)
	.p2align	2
@ %bb.11:
.LCPI0_5:
	.long	small-(.LPC0_2+4)
	.p2align	1
.LBB0_12:                               @   in Loop: Header=BB0_1 Depth=1
	eor	r1, r1, #5
	umull	r2, r3, r1, r8
	eor	r12, r2, #6
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	str	r0, [sp, #28]                   @ 4-byte Spill
.LBB0_13:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r4, #7
.LBB0_14:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r5, [sp, #64]                   @ 4-byte Reload
	and	r0, r11, #63
	ldr.w	lr, [sp, #48]                   @ 4-byte Reload
	rsb.w	r1, r0, #32
	str	r1, [sp, #20]                   @ 4-byte Spill
	mov	r11, r12
	lsr.w	r2, r5, r0
	mov.w	r9, #256
	lsl.w	r3, lr, r1
	lsl.w	r1, r5, r0
	umull	r12, r5, r12, r8
	orrs	r2, r3
	subs.w	r3, r0, #32
	mov	r7, r2
	it	pl
	lsrpl.w	r7, lr, r3
	eor.w	r4, r4, r12
	it	pl
	movpl	r1, #0
	str	r5, [sp, #16]                   @ 4-byte Spill
	umull	r5, r6, r4, r8
	cmp	r3, #0
	eor.w	r1, r1, r5
	umull	r5, r12, r1, r8
	str	r6, [sp, #12]                   @ 4-byte Spill
	ldr	r6, [sp, #64]                   @ 4-byte Reload
	eor.w	r5, r5, r7
	umull	r10, r7, r5, r8
	mla	r1, r1, r9, r12
	str.w	r10, [sp, #24]                  @ 4-byte Spill
	mla	r10, r5, r9, r7
	ldr	r7, [sp, #12]                   @ 4-byte Reload
	ldr	r5, [sp, #16]                   @ 4-byte Reload
	mla	r7, r4, r9, r7
	mla	r4, r11, r9, r5
	ldr	r5, [sp, #28]                   @ 4-byte Reload
	mla	r4, r5, r8, r4
	ldr	r5, [sp, #20]                   @ 4-byte Reload
	mla	r7, r4, r8, r7
	lsr.w	r4, r6, r5
	lsl.w	r5, lr, r0
	orr.w	r5, r5, r4
	it	pl
	lslpl.w	r5, r6, r3
	eor.w	r7, r7, r5
	mla	r1, r7, r8, r1
	lsr.w	r7, lr, r0
	it	pl
	movpl	r7, #0
	asr.w	r0, lr, r0
	cmp	r3, #0
	it	pl
	asrpl.w	r0, lr, #31
	it	pl
	asrpl.w	r2, lr, r3
	eor.w	r1, r1, r7
	ldr.w	r12, [sp, #56]                  @ 4-byte Reload
	mla	r1, r1, r8, r10
	ldr	r5, [sp, #52]                   @ 4-byte Reload
	ldr	r4, [sp, #44]                   @ 4-byte Reload
	mov.w	r10, #0
	eor.w	r0, r0, r1
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	and	r1, r12, #31
	lsl.w	r3, r5, r1
	eor.w	r2, r2, r3
	umull	r3, r7, r2, r8
	mla	r2, r2, r9, r7
	mla	r0, r0, r8, r2
	lsr.w	r2, r5, r1
	eor.w	r2, r2, r3
	asr.w	r1, r5, r1
	umull	r3, r7, r2, r8
	eor.w	r1, r1, r3
	mla	r2, r2, r9, r7
	ldr	r7, [sp, #60]                   @ 4-byte Reload
	mla	r0, r0, r8, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	lsl.w	r1, r6, #19
	orr.w	r1, r1, lr, lsr #13
	eor.w	r0, r0, r1
	lsl.w	r1, lr, #19
	orr.w	r1, r1, r6, lsr #13
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	rev	r1, r6
	eor.w	r0, r0, r1
	rev.w	r1, lr
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	rev	r1, r5
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	ldr	r3, [sp, #32]                   @ 4-byte Reload
	mla	r0, r0, r8, r1
	uxth	r1, r5
	eor.w	r1, r1, r3
	ubfx	r3, r5, #5, #10
	eor.w	r1, r1, r3
	sxtb	r3, r4
	eor.w	r1, r1, r3
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	umull	r1, r3, r4, r5
	eor.w	r1, r1, r2
	eor.w	r0, r0, r3
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	smull	r1, r3, r4, r5
	eor.w	r1, r1, r2
	eor.w	r0, r0, r3
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	subs.w	r1, r6, r12
	sbcs.w	r1, lr, r7
	mov.w	r1, #0
	it	lo
	movlo	r1, #1
	eor.w	r1, r1, r2
	eor.w	r7, r7, lr
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	mov.w	r1, #0
	it	lt
	movlt	r1, #1
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	mov.w	r1, #0
	it	hs
	movhs	r1, #1
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	mov.w	r1, #0
	it	ge
	movge	r1, #1
	eors	r1, r2
	umull	r2, r3, r1, r8
	cmp	r5, r4
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	mov.w	r1, #0
	it	lo
	movlo	r1, #1
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	cmp	r5, r4
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	mov.w	r1, #0
	it	lt
	movlt	r1, #1
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	eor.w	r3, r6, r12
	orrs.w	r3, r3, r7
	mla	r0, r0, r8, r1
	mov.w	r1, #13
	it	eq
	moveq	r1, #11
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	ubfx	r1, r6, #4, #8
	eor.w	r1, r1, r2
	umull	r2, r3, r1, r8
	mla	r1, r1, r9, r3
	mla	r0, r0, r8, r1
	sxtb	r1, r6
	eor.w	r2, r2, r1
	umull	r3, r7, r2, r8
	eor.w	r0, r0, r1, asr #31
	sxth	r1, r6
	mla	r2, r2, r9, r7
	mla	r0, r0, r8, r2
	eor.w	r2, r3, r1
	umull	r3, r7, r2, r8
	eor.w	r0, r0, r1, asr #31
	eor.w	r1, r3, r6
	mla	r2, r2, r9, r7
	add	r7, sp, #68
	mla	r0, r0, r8, r2
	umull	r5, r2, r1, r8
	eor.w	r0, r0, r6, asr #31
	movs	r6, #0
	mla	r1, r1, r9, r2
	mla	r4, r0, r8, r1
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	strd	r5, r4, [r0]
	movs	r0, #10
	strb.w	r0, [sp, #91]
.LBB0_15:                               @   Parent Loop BB0_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r7, r10
	sub.w	r10, r10, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r6, r4
	mov	r5, r0
	mov	r4, r1
	blo	.LBB0_15
@ %bb.16:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	rsb.w	r2, r10, #1
	movs	r7, #4
	add.w	r1, r0, r10
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	cmp	r0, #9
	bne.w	.LBB0_1
@ %bb.17:
	movs	r0, #0
	add	sp, #92
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
@ %bb.18:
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
	.eabi_attribute	30, 3	@ Tag_ABI_optimization_goals
