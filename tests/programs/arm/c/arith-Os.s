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
	mov	r6, #256
	add	r0, r0, #23
	movw	r10, #435
	str	r0, [sp]                        @ 4-byte Spill
	mov	r0, #0
.LBB0_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_10 Depth 2
	ldr	lr, .LCPI0_0
	mov	r11, #256
.LPC0_0:
	add	lr, pc, lr
	add	r1, lr, r0, lsl #3
	ldrd	r4, r5, [r1]
	ldr	r3, .LCPI0_1
	cmp	r4, #0
	rbit	r2, r5
	rbit	r1, r4
	clz	r2, r2
.LPC0_1:
	ldr	r3, [pc, r3]
	add	r2, r2, #32
	clzne	r2, r1
	clz	r1, r4
	cmp	r5, #0
	add	r1, r1, #32
	clzne	r1, r5
	cmp	r0, #6
	eor	r1, r3, r1
	umull	r3, r7, r1, r10
	eor	r2, r3, r2
	umull	r12, r3, r2, r10
	mla	r1, r1, r6, r7
	mla	r2, r2, r6, r3
	ldr	r3, .LCPI0_2
.LPC0_2:
	add	r3, pc, r3
	ldr	r3, [r3, #4]
	mla	r1, r3, r10, r1
	mvn	r3, #5
	movwlo	r3, #3
	add	r3, r3, r0
	add	r3, lr, r3, lsl #3
	mla	r1, r1, r10, r2
	ldrd	r8, r9, [r3]
	subs	r2, r0, #6
	movlo	r2, r0
	ldr	lr, .LCPI0_3
.LPC0_3:
	add	lr, pc, lr
	ldr	r6, [lr, r2, lsl #2]
	clz	r2, r6
	str	r6, [sp, #36]                   @ 4-byte Spill
	eor	r2, r12, r2
	umull	r3, r7, r2, r10
	mla	r2, r2, r11, r7
	mla	r1, r1, r10, r2
	rbit	r2, r6
	str	r2, [sp, #24]                   @ 4-byte Spill
	clz	r2, r2
	eor	r2, r3, r2
	mov	r6, #256
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	adds	r2, r8, r4
	adc	r7, r9, r5
	eor	r2, r3, r2
	eor	r1, r1, r7
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	subs	r2, r4, r8
	sbc	r7, r5, r9
	eor	r2, r3, r2
	eor	r1, r1, r7
	umull	r3, r7, r2, r10
	mla	r2, r2, r6, r7
	mla	r1, r1, r10, r2
	umull	r2, r7, r8, r4
	eor	r2, r3, r2
	mla	r7, r8, r5, r7
	umull	r11, r3, r2, r10
	mla	r7, r9, r4, r7
	mla	r2, r2, r6, r3
	eor	r1, r1, r7
	mla	r7, r1, r10, r2
	add	r1, r0, #1
	subs	r0, r0, #5
	str	r1, [sp, #28]                   @ 4-byte Spill
	movlo	r0, r1
	ldr	r12, [lr, r0, lsl #2]
	orrs	r0, r8, r9
	str	r12, [sp, #32]                  @ 4-byte Spill
	beq	.LBB0_4
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, r8
	mov	r3, r9
	bl	__aeabi_uldivmod
	umull	r3, r12, r0, r8
	eor	r2, r0, r11
	mov	r11, r7
	umull	r7, lr, r2, r10
	subs	r3, r4, r3
	mla	r0, r0, r9, r12
	eor	r3, r7, r3
	umull	r6, r7, r3, r10
	mla	r0, r1, r8, r0
	str	r6, [sp, #20]                   @ 4-byte Spill
	mov	r6, #256
	mla	r2, r2, r6, lr
	mla	r3, r3, r6, r7
	eor	r7, r1, r11
	sbc	r0, r5, r0
	mla	r2, r7, r10, r2
	eor	r0, r2, r0
	mla	r11, r0, r10, r3
	eor	r0, r5, #-2147483648
	orrs	r0, r4, r0
	andeq	r0, r8, r9
	cmneq	r0, #1
	beq	.LBB0_5
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, r8
	mov	r3, r9
	bl	__aeabi_ldivmod
	umull	r2, r3, r0, r8
	eor	r11, r1, r11
	ldr	r12, [sp, #32]                  @ 4-byte Reload
	mla	r3, r0, r9, r3
	mla	r7, r1, r8, r3
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	subs	r3, r4, r2
	eor	r0, r0, r1
	sbc	r2, r5, r7
	b	.LBB0_6
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r0, r11, #1
	umull	r1, r2, r0, r10
	eor	r1, r1, #2
	mla	r0, r0, r6, r2
	umull	r2, r3, r1, r10
	mla	r7, r7, r10, r0
	eor	r0, r2, #3
	mla	r1, r1, r6, r3
	mov	r2, #0
	mov	r3, #4
	mla	r11, r7, r10, r1
	b	.LBB0_6
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	mov	r2, #0
	mov	r3, #4
	ldr	r12, [sp, #32]                  @ 4-byte Reload
	eor	r0, r0, #3
.LBB0_6:                                @   in Loop: Header=BB0_1 Depth=1
	umull	r1, r7, r0, r10
	cmp	r12, #0
	strd	r8, r9, [sp, #40]               @ 8-byte Spill
	eor	r3, r1, r3
	mla	r0, r0, r6, r7
	umull	r1, r7, r3, r10
	mla	r0, r11, r10, r0
	mla	r3, r3, r6, r7
	eor	r0, r0, r2
	mla	r0, r0, r10, r3
	beq	.LBB0_8
@ %bb.7:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r6, [sp, #36]                   @ 4-byte Reload
	mov	lr, #256
	udiv	r2, r6, r12
	cmp	r6, #-2147483648
	eor	r1, r1, r2
	mls	r2, r2, r12, r6
	umull	r3, r7, r1, r10
	mla	r1, r1, lr, r7
	mla	r7, r0, r10, r1
	moveq	r0, #7
	cmneq	r12, #1
	ldrne	r0, [sp, #36]                   @ 4-byte Reload
	eor	r1, r3, r2
	sdivne	r0, r0, r12
	str	r7, [sp, #20]                   @ 4-byte Spill
	b	.LBB0_9
.LBB0_8:                                @   in Loop: Header=BB0_1 Depth=1
	eor	r1, r1, #5
	umull	r2, r3, r1, r10
	mla	r1, r1, r6, r3
	mla	r0, r0, r10, r1
	eor	r1, r2, #6
	str	r0, [sp, #20]                   @ 4-byte Spill
	mov	r0, #7
.LBB0_9:                                @   in Loop: Header=BB0_1 Depth=1
	str	r1, [sp, #4]                    @ 4-byte Spill
	umull	r1, r6, r1, r10
	ldrd	r2, r3, [sp, #40]               @ 8-byte Reload
	mov	r9, #256
	eor	r1, r1, r0
	and	r3, r2, #63
	str	r6, [sp, #12]                   @ 4-byte Spill
	umull	r0, r6, r1, r10
	subs	r2, r3, #32
	lsl	r7, r4, r3
	movwpl	r7, #0
	eor	r7, r0, r7
	lsr	r0, r4, r3
	rsb	lr, r3, #32
	str	r6, [sp, #8]                    @ 4-byte Spill
	orr	r8, r0, r5, lsl lr
	umull	r6, r12, r7, r10
	cmp	r2, #0
	mov	r0, r8
	lsrpl	r0, r5, r2
	cmp	r2, #0
	mla	r7, r7, r9, r12
	eor	r0, r6, r0
	umull	r11, r6, r0, r10
	str	r11, [sp, #16]                  @ 4-byte Spill
	mla	r11, r0, r9, r6
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	mla	r1, r1, r9, r0
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	mla	r6, r6, r9, r0
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	mla	r6, r0, r10, r6
	mla	r1, r6, r10, r1
	lsr	r6, r4, lr
	orr	r6, r6, r5, lsl r3
	lslpl	r6, r4, r2
	eor	r1, r1, r6
	mla	r1, r1, r10, r7
	lsr	r7, r5, r3
	movwpl	r7, #0
	cmp	r2, #0
	asrpl	r8, r5, r2
	eor	r1, r1, r7
	ldrd	r6, r7, [sp, #40]               @ 8-byte Reload
	mla	r0, r1, r10, r11
	asr	r1, r5, r3
	asrpl	r1, r5, #31
	mov	r11, #0
	eor	r0, r0, r1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	eor	r1, r1, r8
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	and	r1, r6, #31
	ldr	r6, [sp, #36]                   @ 4-byte Reload
	eor	r2, r2, r6, lsl r1
	umull	r3, r7, r2, r10
	mla	r2, r2, r9, r7
	mla	r0, r0, r10, r2
	eor	r2, r3, r6, lsr r1
	umull	r3, r7, r2, r10
	eor	r1, r3, r6, asr r1
	mla	r2, r2, r9, r7
	mla	r0, r0, r10, r2
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	lsl	r1, r4, #19
	orr	r1, r1, r5, lsr #13
	eor	r0, r0, r1
	lsl	r1, r5, #19
	orr	r1, r1, r4, lsr #13
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	rev	r1, r4
	eor	r0, r0, r1
	rev	r1, r5
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	rev	r1, r6
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	mla	r0, r0, r10, r1
	uxth	r1, r6
	eor	r1, r1, r3
	ubfx	r3, r6, #5, #10
	ldr	r7, [sp, #32]                   @ 4-byte Reload
	eor	r1, r1, r3
	sxtb	r3, r7
	eor	r1, r1, r3
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	umull	r1, r3, r7, r6
	eor	r1, r2, r1
	eor	r0, r0, r3
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	smull	r1, r3, r7, r6
	eor	r1, r2, r1
	eor	r0, r0, r3
	umull	r12, r3, r1, r10
	mla	r1, r1, r9, r3
	ldrd	r2, r3, [sp, #40]               @ 8-byte Reload
	mla	r0, r0, r10, r1
	subs	r1, r4, r2
	sbcs	r1, r5, r3
	mov	r1, #0
	movwlo	r1, #1
	eor	r1, r12, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	mov	r1, #0
	movwlt	r1, #1
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	mov	r1, #0
	movwhs	r1, #1
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	mov	r1, #0
	movwge	r1, #1
	eor	r1, r2, r1
	cmp	r6, r7
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	mov	r1, #0
	movwlo	r1, #1
	eor	r1, r2, r1
	cmp	r6, r7
	umull	r2, r3, r1, r10
	ldrd	r6, r7, [sp, #40]               @ 8-byte Reload
	eor	r7, r5, r7
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	mov	r1, #0
	movwlt	r1, #1
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	eor	r3, r4, r6
	orrs	r3, r3, r7
	mov	r6, #256
	mla	r0, r0, r10, r1
	mov	r1, #13
	movweq	r1, #11
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	ubfx	r1, r4, #4, #8
	eor	r1, r2, r1
	umull	r2, r3, r1, r10
	mla	r1, r1, r9, r3
	mla	r0, r0, r10, r1
	sxtb	r1, r4
	eor	r2, r2, r1
	umull	r3, r7, r2, r10
	eor	r0, r0, r1, asr #31
	sxth	r1, r4
	mla	r2, r2, r9, r7
	mla	r0, r0, r10, r2
	eor	r2, r3, r1
	umull	r3, r7, r2, r10
	eor	r0, r0, r1, asr #31
	eor	r1, r3, r4
	mla	r2, r2, r9, r7
	mla	r0, r0, r10, r2
	umull	r8, r2, r1, r10
	eor	r0, r0, r4, asr #31
	add	r4, sp, #52
	mla	r1, r1, r9, r2
	mla	r9, r0, r10, r1
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	strd	r8, r9, [r0]
	mov	r0, #10
	strb	r0, [sp, #75]
.LBB0_10:                               @   Parent Loop BB0_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r8
	mov	r1, r9
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r4, r11
	add	r11, r11, #1
	sub	r2, r8, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r8, #9
	rscs	r2, r9, #0
	mov	r8, r0
	mov	r9, r1
	blo	.LBB0_10
@ %bb.11:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp]                        @ 4-byte Reload
	add	r2, r11, #1
	mov	r7, #4
	sub	r1, r0, r11
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #9
	bne	.LBB0_1
@ %bb.12:
	mov	r0, #0
	add	sp, sp, #76
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.13:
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
