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
	movw	r6, #435
	add	r0, r0, #23
	str	r0, [sp]                        @ 4-byte Spill
	mov	r0, #0
	ldr	lr, .LCPI0_0
.LPC0_0:
	add	lr, pc, lr
.LBB0_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_11 Depth 2
	add	r1, lr, #32
	cmp	r0, #6
	add	r2, r1, r0, lsl #3
	mov	r4, #256
	ldrd	r10, r11, [r2]
	mvn	r2, #5
	movwlo	r2, #3
	add	r2, r2, r0
	cmp	r10, #0
	add	r1, r1, r2, lsl #3
	rbit	r2, r11
	clz	r2, r2
	add	r2, r2, #32
	ldrd	r8, r9, [r1]
	rbit	r1, r10
	clzne	r2, r1
	clz	r1, r10
	ldr	r3, .LCPI0_1
	cmp	r11, #0
	add	r1, r1, #32
	clzne	r1, r11
.LPC0_1:
	ldr	r3, [pc, r3]
	eor	r1, r3, r1
	umull	r3, r7, r1, r6
	eor	r2, r3, r2
	umull	r12, r3, r2, r6
	mla	r1, r1, r4, r7
	mla	r2, r2, r4, r3
	ldr	r3, [lr, #4]
	add	lr, lr, #8
	mla	r1, r3, r6, r1
	subs	r3, r0, #6
	movlo	r3, r0
	ldr	r5, [lr, r3, lsl #2]
	mla	r2, r1, r6, r2
	clz	r3, r5
	str	r5, [sp, #36]                   @ 4-byte Spill
	eor	r3, r12, r3
	umull	r7, r1, r3, r6
	mla	r1, r3, r4, r1
	mla	r1, r2, r6, r1
	rbit	r2, r5
	str	r2, [sp, #24]                   @ 4-byte Spill
	clz	r2, r2
	eor	r2, r7, r2
	umull	r3, r7, r2, r6
	mla	r2, r2, r4, r7
	mla	r1, r1, r6, r2
	adds	r2, r8, r10
	adc	r7, r9, r11
	eor	r2, r3, r2
	eor	r1, r1, r7
	umull	r3, r7, r2, r6
	mla	r2, r2, r4, r7
	mla	r1, r1, r6, r2
	subs	r2, r10, r8
	sbc	r7, r11, r9
	eor	r2, r3, r2
	eor	r1, r1, r7
	umull	r3, r7, r2, r6
	mla	r2, r2, r4, r7
	mla	r1, r1, r6, r2
	umull	r2, r7, r8, r10
	eor	r2, r3, r2
	mla	r7, r8, r11, r7
	mla	r7, r9, r10, r7
	eor	r1, r1, r7
	umull	r7, r3, r2, r6
	mla	r2, r2, r4, r3
	mla	r12, r1, r6, r2
	add	r1, r0, #1
	subs	r0, r0, #5
	str	r1, [sp, #28]                   @ 4-byte Spill
	movlo	r0, r1
	ldr	r5, [lr, r0, lsl #2]
	orrs	r0, r8, r9
	strd	r8, r9, [sp, #40]               @ 8-byte Spill
	str	r5, [sp, #32]                   @ 4-byte Spill
	beq	.LBB0_4
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r10
	mov	r1, r11
	mov	r2, r8
	mov	r3, r9
	str	r12, [sp, #16]                  @ 4-byte Spill
	bl	__aeabi_uldivmod
	eor	r2, r0, r7
	umull	r3, r12, r0, r8
	umull	r7, lr, r2, r6
	subs	r3, r10, r3
	mla	r0, r0, r9, r12
	eor	r3, r7, r3
	umull	r5, r7, r3, r6
	mla	r2, r2, r4, lr
	str	r5, [sp, #20]                   @ 4-byte Spill
	mla	r3, r3, r4, r7
	ldr	r7, [sp, #16]                   @ 4-byte Reload
	mla	r0, r1, r8, r0
	eor	r7, r1, r7
	mla	r2, r7, r6, r2
	sbc	r0, r11, r0
	eor	r0, r2, r0
	mla	lr, r0, r6, r3
	eor	r0, r11, #-2147483648
	orrs	r0, r10, r0
	andeq	r0, r8, r9
	cmneq	r0, #1
	beq	.LBB0_5
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r10
	mov	r1, r11
	mov	r2, r8
	mov	r3, r9
	mov	r4, lr
	bl	__aeabi_ldivmod
	umull	r2, r3, r0, r8
	mov	lr, r4
	eor	lr, r1, r4
	mla	r3, r0, r9, r3
	mla	r7, r1, r8, r3
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	subs	r3, r10, r2
	eor	r0, r0, r1
	sbc	r12, r11, r7
	b	.LBB0_6
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r7, #1
	umull	r1, r2, r0, r6
	eor	r1, r1, #2
	mla	r0, r0, r4, r2
	umull	r2, r3, r1, r6
	mla	r7, r12, r6, r0
	mov	r12, #0
	eor	r0, r2, #3
	ldr	r2, [sp, #36]                   @ 4-byte Reload
	mla	r1, r1, r4, r3
	mov	r3, #4
	mla	lr, r7, r6, r1
	b	.LBB0_7
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	mov	r12, #0
	mov	r3, #4
	eor	r0, r0, #3
.LBB0_6:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r4, #256
	ldr	r2, [sp, #36]                   @ 4-byte Reload
	ldr	r5, [sp, #32]                   @ 4-byte Reload
.LBB0_7:                                @   in Loop: Header=BB0_1 Depth=1
	umull	r1, r7, r0, r6
	cmp	r5, #0
	eor	r3, r1, r3
	mla	r0, r0, r4, r7
	umull	r1, r7, r3, r6
	mla	r0, lr, r6, r0
	mla	r3, r3, r4, r7
	eor	r0, r0, r12
	mla	r0, r0, r6, r3
	beq	.LBB0_9
@ %bb.8:                                @   in Loop: Header=BB0_1 Depth=1
	udiv	r3, r2, r5
	cmp	r2, #-2147483648
	eor	r1, r1, r3
	mls	r3, r3, r5, r2
	umull	r12, r7, r1, r6
	eor	r9, r12, r3
	mla	r1, r1, r4, r7
	mla	r7, r0, r6, r1
	moveq	r0, #7
	cmneq	r5, #1
	sdivne	r0, r2, r5
	str	r7, [sp, #20]                   @ 4-byte Spill
	b	.LBB0_10
.LBB0_9:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r1, r1, #5
	umull	r2, r3, r1, r6
	eor	r9, r2, #6
	mla	r1, r1, r4, r3
	mla	r0, r0, r6, r1
	str	r0, [sp, #20]                   @ 4-byte Spill
	mov	r0, #7
.LBB0_10:                               @   in Loop: Header=BB0_1 Depth=1
	umull	r1, r5, r9, r6
	ldrd	r2, r3, [sp, #40]               @ 8-byte Reload
	movw	r4, #435
	mov	lr, #256
	and	r3, r2, #63
	eor	r1, r1, r0
	subs	r2, r3, #32
	umull	r0, r6, r1, r6
	lsl	r7, r10, r3
	str	r5, [sp, #12]                   @ 4-byte Spill
	movwpl	r7, #0
	rsb	r5, r3, #32
	cmp	r2, #0
	eor	r7, r0, r7
	lsr	r0, r10, r3
	str	r6, [sp, #8]                    @ 4-byte Spill
	orr	r6, r0, r11, lsl r5
	umull	r12, r0, r7, r4
	str	r0, [sp, #4]                    @ 4-byte Spill
	mov	r0, r6
	lsrpl	r0, r11, r2
	cmp	r2, #0
	eor	r0, r12, r0
	umull	r8, r12, r0, r4
	str	r8, [sp, #16]                   @ 4-byte Spill
	mla	r12, r0, lr, r12
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	mla	r8, r7, lr, r0
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r7, [sp, #20]                   @ 4-byte Reload
	mla	r1, r1, lr, r0
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	mla	r0, r9, lr, r0
	mla	r0, r7, r4, r0
	mla	r0, r0, r4, r1
	lsr	r1, r10, r5
	orr	r1, r1, r11, lsl r3
	lslpl	r1, r10, r2
	eor	r0, r0, r1
	mla	r0, r0, r4, r8
	lsr	r1, r11, r3
	ldrd	r8, r9, [sp, #40]               @ 8-byte Reload
	movwpl	r1, #0
	cmp	r2, #0
	asrpl	r6, r11, r2
	eor	r0, r0, r1
	mla	r0, r0, r4, r12
	asr	r1, r11, r3
	asrpl	r1, r11, #31
	mov	r12, #0
	eor	r0, r0, r1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	eor	r1, r1, r6
	ldr	r6, [sp, #36]                   @ 4-byte Reload
	umull	r2, r3, r1, r4
	mla	r1, r1, lr, r3
	mla	r0, r0, r4, r1
	and	r1, r8, #31
	eor	r2, r2, r6, lsl r1
	umull	r3, r7, r2, r4
	mla	r2, r2, lr, r7
	mla	r0, r0, r4, r2
	eor	r2, r3, r6, lsr r1
	umull	r3, r7, r2, r4
	eor	r1, r3, r6, asr r1
	mla	r2, r2, lr, r7
	mla	r0, r0, r4, r2
	umull	r2, r3, r1, r4
	mla	r1, r1, lr, r3
	mla	r0, r0, r4, r1
	lsl	r1, r10, #19
	orr	r1, r1, r11, lsr #13
	eor	r0, r0, r1
	lsl	r1, r11, #19
	orr	r1, r1, r10, lsr #13
	eor	r1, r2, r1
	umull	r2, r3, r1, r4
	mla	r1, r1, lr, r3
	mla	r0, r0, r4, r1
	rev	r1, r10
	eor	r0, r0, r1
	rev	r1, r11
	eor	r1, r2, r1
	umull	r2, r3, r1, r4
	mla	r1, r1, lr, r3
	mla	r0, r0, r4, r1
	rev	r1, r6
	eor	r1, r2, r1
	umull	r2, r3, r1, r4
	mla	r1, r1, lr, r3
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	mla	r0, r0, r4, r1
	uxth	r1, r6
	eor	r1, r1, r3
	ubfx	r3, r6, #5, #10
	ldr	r5, [sp, #32]                   @ 4-byte Reload
	eor	r1, r1, r3
	sxtb	r3, r5
	eor	r1, r1, r3
	eor	r1, r2, r1
	umull	r2, r3, r1, r4
	mla	r1, r1, lr, r3
	mla	r0, r0, r4, r1
	umull	r1, r3, r5, r6
	eor	r1, r2, r1
	eor	r0, r0, r3
	umull	r2, r3, r1, r4
	mla	r1, r1, lr, r3
	mla	r0, r0, r4, r1
	smull	r1, r3, r5, r6
	eor	r1, r2, r1
	eor	r0, r0, r3
	umull	r2, r3, r1, r4
	mla	r1, r1, lr, r3
	subs	r3, r10, r8
	sbcs	r3, r11, r9
	mov	r3, #0
	movwlo	r3, #1
	eor	r2, r2, r3
	umull	r3, r7, r2, r4
	mla	r1, r0, r4, r1
	mov	r0, #0
	mla	r2, r2, lr, r7
	mla	r1, r1, r4, r2
	mov	r2, #0
	movwlt	r2, #1
	eor	r2, r3, r2
	umull	r3, r7, r2, r4
	mla	r2, r2, lr, r7
	mla	r1, r1, r4, r2
	mov	r2, #0
	movwhs	r2, #1
	eor	r2, r3, r2
	umull	r3, r7, r2, r4
	mla	r2, r2, lr, r7
	mla	r1, r1, r4, r2
	mov	r2, #0
	movwge	r2, #1
	eor	r2, r3, r2
	cmp	r6, r5
	umull	r3, r7, r2, r4
	mla	r2, r2, lr, r7
	mla	r1, r1, r4, r2
	mov	r2, #0
	movwlo	r2, #1
	eor	r2, r3, r2
	cmp	r6, r5
	umull	r3, r7, r2, r4
	eor	r6, r11, r9
	mla	r2, r2, lr, r7
	mla	r1, r1, r4, r2
	mov	r2, #0
	movwlt	r2, #1
	eor	r2, r3, r2
	umull	r3, r7, r2, r4
	mla	r2, r2, lr, r7
	eor	r7, r10, r8
	orrs	r7, r7, r6
	movw	r8, #52429
	movt	r8, #52428
	mla	r1, r1, r4, r2
	mov	r2, #13
	movweq	r2, #11
	eor	r2, r3, r2
	umull	r3, r7, r2, r4
	mla	r2, r2, lr, r7
	mla	r1, r1, r4, r2
	ubfx	r2, r10, #4, #8
	eor	r2, r3, r2
	umull	r3, r7, r2, r4
	mla	r2, r2, lr, r7
	mla	r1, r1, r4, r2
	sxtb	r2, r10
	eor	r3, r3, r2
	umull	r7, r6, r3, r4
	eor	r1, r1, r2, asr #31
	sxth	r2, r10
	mla	r3, r3, lr, r6
	mla	r1, r1, r4, r3
	eor	r3, r7, r2
	umull	r7, r6, r3, r4
	eor	r1, r1, r2, asr #31
	mla	r3, r3, lr, r6
	mla	r1, r1, r4, r3
	eor	r3, r7, r10
	umull	r2, r7, r3, r4
	eor	r1, r1, r10, asr #31
	movw	r10, #52428
	movt	r10, #52428
	mla	r3, r3, lr, r7
	ldr	lr, .LCPI0_2
.LPC0_2:
	add	lr, pc, lr
	mla	r3, r1, r4, r3
	mov	r1, #10
	add	r4, sp, #52
	strb	r1, [sp, #75]
	strd	r2, r3, [lr]
.LBB0_11:                               @   Parent Loop BB0_1 Depth=1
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
	rsbs	r2, r2, #9
	mla	r1, r5, r8, r1
	rscs	r2, r3, #0
	sub	r5, r4, r0
	orr	r6, r6, #48
	add	r0, r0, #1
	mov	r2, r7
	mov	r3, r1
	strb	r6, [r5, #22]
	blo	.LBB0_11
@ %bb.12:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r1, [sp]                        @ 4-byte Reload
	add	r2, r0, #1
	mov	r7, #4
	movw	r6, #435
	sub	r1, r1, r0
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #9
	bne	.LBB0_1
@ %bb.13:
	mov	r0, #0
	add	sp, sp, #76
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI0_0:
	.long	.L_MergedGlobals-(.LPC0_0+8)
.LCPI0_1:
	.long	.L_MergedGlobals-(.LPC0_1+8)
.LCPI0_2:
	.long	.L_MergedGlobals-(.LPC0_2+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L_MergedGlobals,%object        @ @_MergedGlobals
	.data
	.p2align	3, 0x0
.L_MergedGlobals:
	.long	1939669891                      @ 0x14650fb0739d0383
	.long	342167472
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	2147483648                      @ 0x80000000
	.long	305419896                       @ 0x12345678
	.long	61680                           @ 0xf0f0
	.long	4294967295                      @ 0xffffffff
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
	.size	.L_MergedGlobals, 104

.set h, .L_MergedGlobals
	.size	h, 8
.set small, .L_MergedGlobals+8
	.size	small, 24
.set values, .L_MergedGlobals+32
	.size	values, 72
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym .L_MergedGlobals
	.eabi_attribute	30, 2	@ Tag_ABI_optimization_goals
