	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	vfpv3-d16
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	17, 1	@ Tag_ABI_PCS_GOT_use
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
	.file	"callbacks.c"
	.globl	f0                              @ -- Begin function f0
	.p2align	2
	.type	f0,%function
	.code	32                              @ @f0
f0:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r9, r2
	mov	r4, r1
	cmp	r0, #900
	bge	.LBB0_4
@ %bb.1:
	movw	r1, #899
	mov	r2, r4
.LBB0_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r2]
	and	r7, r0, #5
	ldr	r3, [r2, #4]
	eor	r7, r6, r7
	add	r6, r0, #1
	cmp	r3, #0
	str	r7, [r2]
	beq	.LBB0_5
@ %bb.3:                                @   in Loop: Header=BB0_2 Depth=1
	cmp	r0, r1
	mov	r2, r3
	mov	r0, r6
	blt	.LBB0_2
	b	.LBB0_5
.LBB0_4:
	mov	r6, r0
.LBB0_5:
	sub	r8, r9, #1
	cmp	r9, #0
	ble	.LBB0_8
@ %bb.6:
	ldr	r3, [r5]
	mov	r0, r5
	mov	r1, r4
	mov	r2, r8
	blx	r3
	add	r6, r0, r6
	cmp	r8, #0
	beq	.LBB0_8
@ %bb.7:
	and	r0, r6, #3
	sub	r2, r9, #2
	mov	r1, r4
	add	r0, r5, r0, lsl #2
	ldr	r3, [r0, #48]
	mov	r0, r5
	blx	r3
	add	r6, r0, r6
.LBB0_8:
	and	r1, r6, #3
	ldr	r0, [r4]
	cmp	r9, #1
	add	r1, r5, r1, lsl #2
	ldr	r2, [r1, #28]
	add	r0, r2, r0
	str	r0, [r1, #28]
	blt	.LBB0_10
@ %bb.9:
	ldr	r3, [r5]
	mov	r0, r5
	mov	r1, r4
	mov	r2, r8
	blx	r3
	add	r6, r0, r6
.LBB0_10:
	bfc	r6, #10, #22
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end0:
	.size	f0, .Lfunc_end0-f0
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	m0                              @ -- Begin function m0
	.p2align	2
	.type	m0,%function
	.code	32                              @ @m0
m0:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0, #16]
	mov	r8, r1
	cmp	r0, #40
	add	r1, r0, #1
	str	r1, [r5, #16]
	ble	.LBB1_2
@ %bb.1:
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB1_2:
	mov	r0, #32
	bl	malloc
	mov	r2, r8
	mov	r1, r0
	ldm	r2!, {r3, r4, r6, r7}
	stm	r1!, {r3, r4, r6, r7}
	ldm	r2, {r3, r4, r6, r7}
	mov	r2, #0
	stm	r1, {r3, r4, r6, r7}
	ldr	r1, [r5, #4]
	stm	r0, {r2, r8}
	str	r0, [r5, #12]
	str	r1, [r0, #8]
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end1:
	.size	m0, .Lfunc_end1-m0
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	f1                              @ -- Begin function f1
	.p2align	2
	.type	f1,%function
	.code	32                              @ @f1
f1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r3, [r1]
	cmp	r2, #2
	add	r7, r3, #1
	blt	.LBB2_2
@ %bb.1:
	sub	r4, r2, #2
	ldr	r3, [r0, #44]
	mov	r5, r0
	mov	r2, r4
	blx	r3
	mov	r6, r0
	and	r0, r7, #3
	add	r8, r5, #48
	ldr	r1, [r6]
	mov	r2, r4
	ldr	r3, [r8, r0, lsl #2]
	and	r0, r7, #15
	add	r0, r1, r0
	str	r0, [r6]
	mov	r0, r5
	mov	r1, r6
	blx	r3
	add	r7, r0, r7
	mov	r1, r6
	and	r0, r7, #3
	mov	r2, r4
	ldr	r3, [r8, r0, lsl #2]
	mov	r0, r5
	blx	r3
	add	r7, r0, r7
	mov	r1, r6
.LBB2_2:
	cmp	r7, #900
	bge	.LBB2_7
@ %bb.3:
	movw	r2, #899
.LBB2_4:                                @ =>This Inner Loop Header: Depth=1
	ldm	r1, {r0, r3}
	and	r6, r7, #38
	cmp	r3, #0
	eor	r0, r0, r6
	str	r0, [r1]
	add	r0, r7, #1
	beq	.LBB2_6
@ %bb.5:                                @   in Loop: Header=BB2_4 Depth=1
	cmp	r7, r2
	mov	r1, r3
	mov	r7, r0
	blt	.LBB2_4
.LBB2_6:
	bfc	r0, #10, #22
	pop	{r4, r5, r6, r7, r8, pc}
.LBB2_7:
	mov	r0, r7
	bfc	r0, #10, #22
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end2:
	.size	f1, .Lfunc_end2-f1
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	m1                              @ -- Begin function m1
	.p2align	2
	.type	m1,%function
	.code	32                              @ @m1
m1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0, #16]
	mov	r8, r1
	cmp	r0, #40
	add	r1, r0, #1
	str	r1, [r5, #16]
	ble	.LBB3_2
@ %bb.1:
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB3_2:
	mov	r0, #32
	bl	malloc
	mov	r2, r8
	mov	r1, r0
	ldm	r2!, {r3, r4, r6, r7}
	stm	r1!, {r3, r4, r6, r7}
	ldm	r2, {r3, r4, r6, r7}
	mov	r2, #1
	stm	r1, {r3, r4, r6, r7}
	ldr	r1, [r5, #4]
	stm	r0, {r2, r8}
	str	r0, [r5, #12]
	str	r1, [r0, #8]
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end3:
	.size	m1, .Lfunc_end3-m1
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	f2                              @ -- Begin function f2
	.p2align	2
	.type	f2,%function
	.code	32                              @ @f2
f2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	mov	r8, r2
	ldr	r2, [r1]
	mov	r6, r0
	ldr	r0, [r0, #16]
	add	r4, r2, #2
	cmp	r8, #2
	add	r0, r4, r0
	and	r7, r4, #3
	str	r0, [r1, #12]
	add	r0, r7, #1
	add	r0, r6, r0, lsl #2
	ldr	r3, [r0, #20]
	add	r2, r3, r2
	str	r2, [r0, #20]
	blt	.LBB4_2
@ %bb.1:
	sub	r9, r8, #2
	ldr	r3, [r6, #44]
	mov	r0, r6
	mov	r2, r9
	blx	r3
	mov	r5, r0
	add	r0, r6, r7, lsl #2
	ldr	r1, [r5]
	and	r2, r4, #15
	ldr	r3, [r0, #48]
	add	r0, r1, r2
	str	r0, [r5]
	mov	r0, r6
	mov	r1, r5
	mov	r2, r9
	blx	r3
	add	r4, r0, r4
	ldr	r2, [r5]
	and	r0, r4, #3
	mov	r1, r5
	add	r0, r6, r0, lsl #2
	ldr	r3, [r0, #24]
	add	r2, r3, r2
	str	r2, [r0, #24]
	b	.LBB4_3
.LBB4_2:
	ldr	r2, [r1]
	mov	r9, #0
	ldr	r3, [r0, #20]
	cmp	r8, #1
	add	r2, r3, r2
	str	r2, [r0, #20]
	bne	.LBB4_5
.LBB4_3:
	ldr	r3, [r1, #4]
	mov	r9, #1
	cmp	r3, #0
	beq	.LBB4_5
@ %bb.4:
	ldr	r5, [r1, #8]
	sub	r2, r8, #1
	mov	r7, r1
	mov	r0, r6
	mov	r1, r3
	blx	r5
	add	r4, r0, r4
	mov	r1, r7
.LBB4_5:
	tst	r4, #1
	beq	.LBB4_7
@ %bb.6:
	uxtb	r0, r4
	mov	r2, #171
	smulbb	r0, r0, r2
	movw	r2, :lower16:F
	movt	r2, :upper16:F
	lsr	r0, r0, #10
	add	r0, r0, r0, lsl #1
	sub	r0, r4, r0, lsl #1
	uxtb	r0, r0
	ldr	r0, [r2, r0, lsl #2]
	str	r0, [r6]
.LBB4_7:
	cmp	r9, #0
	beq	.LBB4_9
@ %bb.8:
	ldr	r3, [r6]
	sub	r2, r8, #1
	mov	r0, r6
	blx	r3
	add	r4, r0, r4
.LBB4_9:
	bfc	r4, #10, #22
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end4:
	.size	f2, .Lfunc_end4-f2
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	m2                              @ -- Begin function m2
	.p2align	2
	.type	m2,%function
	.code	32                              @ @m2
m2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0, #16]
	mov	r8, r1
	cmp	r0, #40
	add	r1, r0, #1
	str	r1, [r5, #16]
	ble	.LBB5_2
@ %bb.1:
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB5_2:
	mov	r0, #32
	bl	malloc
	mov	r2, r8
	mov	r1, r0
	ldm	r2!, {r3, r4, r6, r7}
	stm	r1!, {r3, r4, r6, r7}
	ldm	r2, {r3, r4, r6, r7}
	mov	r2, #2
	stm	r1, {r3, r4, r6, r7}
	ldr	r1, [r5, #4]
	stm	r0, {r2, r8}
	str	r0, [r5, #12]
	str	r1, [r0, #8]
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end5:
	.size	m2, .Lfunc_end5-m2
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	f3                              @ -- Begin function f3
	.p2align	2
	.type	f3,%function
	.code	32                              @ @f3
f3:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	ldr	r6, [r1]
	sub	r8, r2, #2
	mov	r4, r2
	mov	r5, r0
	add	r7, r6, #3
	cmp	r2, #2
	bge	.LBB6_12
@ %bb.1:
	tst	r7, #8
	bne	.LBB6_13
.LBB6_2:
	cmp	r6, #896
	bgt	.LBB6_14
.LBB6_3:
	movw	r2, #899
	mov	r3, r1
.LBB6_4:                                @ =>This Inner Loop Header: Depth=1
	ldm	r3, {r0, r9}
	and	r6, r7, #63
	cmp	r9, #0
	eor	r0, r0, r6
	str	r0, [r3]
	add	r0, r7, #1
	beq	.LBB6_6
@ %bb.5:                                @   in Loop: Header=BB6_4 Depth=1
	cmp	r7, r2
	mov	r3, r9
	mov	r7, r0
	blt	.LBB6_4
.LBB6_6:
	cmp	r0, #900
	bge	.LBB6_15
.LBB6_7:
	movw	r2, #899
	mov	r3, r1
.LBB6_8:                                @ =>This Inner Loop Header: Depth=1
	ldm	r3, {r6, r9}
	and	r7, r0, #28
	cmp	r9, #0
	eor	r7, r6, r7
	str	r7, [r3]
	add	r7, r0, #1
	beq	.LBB6_10
@ %bb.9:                                @   in Loop: Header=BB6_8 Depth=1
	cmp	r0, r2
	mov	r3, r9
	mov	r0, r7
	blt	.LBB6_8
.LBB6_10:
	cmp	r4, #1
	ble	.LBB6_16
.LBB6_11:
	ldr	r3, [r5, #44]
	mov	r0, r5
	mov	r2, r8
	blx	r3
	mov	r1, r0
	ldr	r0, [r0]
	and	r2, r7, #15
	add	r0, r0, r2
	str	r0, [r1]
	b	.LBB6_17
.LBB6_12:
	ldr	r3, [r5, #44]
	mov	r0, r5
	mov	r2, r8
	blx	r3
	mov	r1, r0
	ldr	r0, [r0]
	and	r2, r7, #15
	add	r0, r0, r2
	str	r0, [r1]
	tst	r7, #8
	beq	.LBB6_2
.LBB6_13:
	uxtb	r0, r7
	mov	r2, #171
	smulbb	r0, r0, r2
	movw	r2, :lower16:F
	movt	r2, :upper16:F
	lsr	r0, r0, #10
	add	r0, r0, r0, lsl #1
	sub	r0, r7, r0, lsl #1
	uxtb	r0, r0
	ldr	r0, [r2, r0, lsl #2]
	str	r0, [r5]
	cmp	r6, #896
	ble	.LBB6_3
.LBB6_14:
	mov	r0, r7
	cmp	r0, #900
	blt	.LBB6_7
.LBB6_15:
	mov	r7, r0
	cmp	r4, #1
	bgt	.LBB6_11
.LBB6_16:
	bne	.LBB6_19
.LBB6_17:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.LBB6_19
@ %bb.18:
	ldr	r3, [r0, #4]
	sub	r2, r4, #1
	blx	r3
	add	r7, r0, r7
.LBB6_19:
	bfc	r7, #10, #22
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end6:
	.size	f3, .Lfunc_end6-f3
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	m3                              @ -- Begin function m3
	.p2align	2
	.type	m3,%function
	.code	32                              @ @m3
m3:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r3, [r1, #16]
	ldr	r12, [r1]
	and	r3, r3, #7
	add	r12, r12, r3
	movw	r3, #43691
	add	lr, r12, r2
	movt	r3, #43690
	str	r12, [r1]
	umull	r3, r2, lr, r3
	movw	r3, :lower16:M
	movt	r3, :upper16:M
	lsr	r2, r2, #2
	add	r2, r2, r2, lsl #1
	sub	r2, lr, r2, lsl #1
	ldr	r2, [r3, r2, lsl #2]
	str	r2, [r0, #44]
	mov	r0, r1
	pop	{r11, pc}
.Lfunc_end7:
	.size	m3, .Lfunc_end7-m3
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	f4                              @ -- Begin function f4
	.p2align	2
	.type	f4,%function
	.code	32                              @ @f4
f4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r1]
	sub	r8, r2, #1
	mov	r7, r2
	add	r4, r0, #4
	mov	r6, r1
	cmp	r2, #1
	blt	.LBB8_2
@ %bb.1:
	ldr	r3, [r5]
	mov	r0, r5
	mov	r1, r6
	mov	r2, r8
	blx	r3
	add	r4, r0, r4
.LBB8_2:
	tst	r4, #8
	beq	.LBB8_4
@ %bb.3:
	uxtb	r0, r4
	mov	r1, #171
	smulbb	r0, r0, r1
	movw	r1, :lower16:F
	movt	r1, :upper16:F
	lsr	r0, r0, #10
	add	r0, r0, r0, lsl #1
	sub	r0, r4, r0, lsl #1
	uxtb	r0, r0
	ldr	r0, [r1, r0, lsl #2]
	str	r0, [r5]
.LBB8_4:
	cmp	r7, #1
	blt	.LBB8_7
@ %bb.5:
	ldr	r3, [r5]
	mov	r0, r5
	mov	r1, r6
	mov	r2, r8
	blx	r3
	add	r4, r0, r4
	cmp	r8, #0
	beq	.LBB8_7
@ %bb.6:
	and	r0, r4, #3
	sub	r2, r7, #2
	mov	r1, r6
	add	r0, r5, r0, lsl #2
	ldr	r3, [r0, #48]
	mov	r0, r5
	blx	r3
	add	r4, r0, r4
.LBB8_7:
	and	r1, r4, #3
	ldr	r0, [r6]
	bfc	r4, #10, #22
	add	r1, r5, r1, lsl #2
	ldr	r2, [r1, #24]
	add	r0, r2, r0
	str	r0, [r1, #24]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end8:
	.size	f4, .Lfunc_end8-f4
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	m4                              @ -- Begin function m4
	.p2align	2
	.type	m4,%function
	.code	32                              @ @m4
m4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0, #16]
	mov	r8, r1
	cmp	r0, #40
	add	r1, r0, #1
	str	r1, [r5, #16]
	ble	.LBB9_2
@ %bb.1:
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB9_2:
	mov	r0, #32
	bl	malloc
	mov	r2, r8
	mov	r1, r0
	ldm	r2!, {r3, r4, r6, r7}
	stm	r1!, {r3, r4, r6, r7}
	ldm	r2, {r3, r4, r6, r7}
	mov	r2, #4
	stm	r1, {r3, r4, r6, r7}
	ldr	r1, [r5, #4]
	stm	r0, {r2, r8}
	str	r0, [r5, #12]
	str	r1, [r0, #8]
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end9:
	.size	m4, .Lfunc_end9-m4
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	f5                              @ -- Begin function f5
	.p2align	2
	.type	f5,%function
	.code	32                              @ @f5
f5:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r6, r1
	cmp	r2, #0
	add	r4, r0, #5
	ble	.LBB10_6
@ %bb.1:
	sub	r7, r2, #1
	ldr	r3, [r5]
	mov	r0, r5
	mov	r1, r6
	mov	r2, r7
	blx	r3
	mov	r1, r0
	ldr	r0, [r5, #8]
	ldr	r2, [r5, #16]
	add	r4, r1, r4
	cmp	r0, #0
	add	r1, r4, r2
	str	r1, [r6, #16]
	beq	.LBB10_3
@ %bb.2:
	ldr	r3, [r0, #4]
	mov	r1, r6
	mov	r2, r7
	blx	r3
	add	r4, r0, r4
.LBB10_3:
	tst	r4, #8
	beq	.LBB10_5
.LBB10_4:
	uxtb	r0, r4
	mov	r1, #171
	smulbb	r0, r0, r1
	movw	r1, :lower16:F
	movt	r1, :upper16:F
	lsr	r0, r0, #10
	add	r0, r0, r0, lsl #1
	sub	r0, r4, r0, lsl #1
	uxtb	r0, r0
	ldr	r0, [r1, r0, lsl #2]
	str	r0, [r5]
.LBB10_5:
	bfc	r4, #10, #22
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.LBB10_6:
	ldr	r0, [r5, #16]
	add	r0, r0, r4
	str	r0, [r6, #16]
	tst	r4, #8
	bne	.LBB10_4
	b	.LBB10_5
.Lfunc_end10:
	.size	f5, .Lfunc_end10-f5
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	m5                              @ -- Begin function m5
	.p2align	2
	.type	m5,%function
	.code	32                              @ @m5
m5:
	.fnstart
@ %bb.0:
	add	r3, r2, #5
	movw	r2, #43691
	movt	r2, #10922
	smmul	r12, r3, r2
	ldr	r2, [r1, #4]
	cmp	r2, #0
	moveq	r2, r1
	add	r1, r12, r12, lsr #31
	add	r1, r1, r1, lsl #1
	sub	r1, r3, r1, lsl #1
	movw	r3, :lower16:F
	movt	r3, :upper16:F
	ldr	r1, [r3, r1, lsl #2]
	str	r2, [r0, #12]
	mov	r0, r2
	str	r1, [r2, #8]
	bx	lr
.Lfunc_end11:
	.size	m5, .Lfunc_end11-m5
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
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#192
	sub	sp, sp, #192
	movw	lr, :lower16:.L__const.main.u
	add	r12, sp, #128
	movt	lr, :upper16:.L__const.main.u
	mov	r2, lr
	mov	r3, r12
	ldm	r2!, {r1, r4, r5, r6, r7}
	stm	r3!, {r1, r4, r5, r6, r7}
	ldm	r2!, {r1, r4, r5, r6, r7}
	stm	r3!, {r1, r4, r5, r6, r7}
	ldm	r2, {r0, r1, r4, r5, r6, r7}
	stm	r3, {r0, r1, r4, r5, r6, r7}
	add	r4, sp, #64
	ldm	lr!, {r1, r2, r3, r5, r6}
	mov	r0, r4
	stm	r0!, {r1, r2, r3, r5, r6}
	ldm	lr!, {r1, r2, r3, r5, r6}
	stm	r0!, {r1, r2, r3, r5, r6}
	ldm	lr, {r1, r2, r3, r5, r6, r7}
	stm	r0, {r1, r2, r3, r5, r6, r7}
	movw	r0, :lower16:.L__const.main.z
	movt	r0, :upper16:.L__const.main.z
	str	r12, [sp, #72]
	add	r1, sp, #32
	ldm	r0!, {r3, r5, r6, r7}
	mov	r2, r1
	stm	r2!, {r3, r5, r6, r7}
	ldm	r0, {r3, r5, r6, r7}
	movw	r0, :lower16:m0
	movt	r0, :upper16:m0
	stm	r2, {r3, r5, r6, r7}
	movw	r6, :lower16:f2
	movt	r6, :upper16:f2
	str	r0, [sp, #108]
	movw	r0, :lower16:f0
	movt	r0, :upper16:f0
	stmib	sp, {r1, r6}
	mov	r1, #4
	str	r0, [sp, #64]
	mov	r0, #0
	mov	r5, sp
	str	r1, [sp]
	str	r0, [sp, #12]
	mov	r1, r5
	str	r0, [sp, #16]
	mov	r2, #3
	str	r0, [sp, #20]
	str	r0, [sp, #24]
	str	r0, [sp, #28]
	mov	r0, r4
	bl	f0
	mov	r8, r0
	movw	r0, :lower16:m1
	movt	r0, :upper16:m1
	mov	r1, r5
	str	r0, [sp, #108]
	movw	r0, :lower16:f1
	movt	r0, :upper16:f1
	mov	r2, #3
	str	r0, [sp, #64]
	mov	r0, r4
	bl	f1
	mov	r9, r0
	movw	r0, :lower16:m2
	movt	r0, :upper16:m2
	mov	r1, r5
	str	r0, [sp, #108]
	mov	r0, r4
	mov	r2, #3
	str	r6, [sp, #64]
	bl	f2
	mov	r6, r0
	movw	r0, :lower16:m3
	movt	r0, :upper16:m3
	mov	r1, r5
	str	r0, [sp, #108]
	movw	r0, :lower16:f3
	movt	r0, :upper16:f3
	mov	r2, #3
	str	r0, [sp, #64]
	mov	r0, r4
	bl	f3
	mov	r7, r0
	movw	r0, :lower16:m4
	movt	r0, :upper16:m4
	mov	r1, r5
	str	r0, [sp, #108]
	movw	r0, :lower16:f4
	movt	r0, :upper16:f4
	mov	r2, #3
	str	r0, [sp, #64]
	mov	r0, r4
	bl	f4
	movw	r1, :lower16:m5
	mov	r2, #3
	movt	r1, :upper16:m5
	str	r1, [sp, #108]
	movw	r1, :lower16:f5
	movt	r1, :upper16:f5
	str	r1, [sp, #64]
	rsb	r1, r8, r8, lsl #5
	add	r1, r9, r1
	rsb	r1, r1, r1, lsl #5
	add	r1, r6, r1
	rsb	r1, r1, r1, lsl #5
	add	r1, r7, r1
	rsb	r1, r1, r1, lsl #5
	add	r6, r0, r1
	mov	r0, r4
	mov	r1, r5
	bl	f5
	rsb	r1, r6, r6, lsl #5
	ldr	r2, [sp, #80]
	ldr	r3, [sp, #92]
	add	r1, r0, r1
	movw	r0, :lower16:.L.str
	movt	r0, :upper16:.L.str
	bl	printf
	mov	r0, #0
	add	sp, sp, #192
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end12:
	.size	main, .Lfunc_end12-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	F,%object                       @ @F
	.section	.rodata,"a",%progbits
	.globl	F
	.p2align	2, 0x0
F:
	.long	f0
	.long	f1
	.long	f2
	.long	f3
	.long	f4
	.long	f5
	.size	F, 24

	.type	M,%object                       @ @M
	.globl	M
	.p2align	2, 0x0
M:
	.long	m0
	.long	m1
	.long	m2
	.long	m3
	.long	m4
	.long	m5
	.size	M, 24

	.type	.L__const.main.u,%object        @ @__const.main.u
	.p2align	3, 0x0
.L__const.main.u:
	.long	f1
	.long	f2
	.long	0
	.long	0
	.long	0                               @ 0x0
	.zero	24
	.long	m0
	.long	f0
	.long	f1
	.long	f2
	.long	f3
	.size	.L__const.main.u, 64

	.type	.L__const.main.z,%object        @ @__const.main.z
	.p2align	3, 0x0
.L__const.main.z:
	.long	3                               @ 0x3
	.long	0
	.long	f1
	.zero	16
	.long	0
	.size	.L__const.main.z, 32

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d %d %d\n"
	.size	.L.str, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym f0
	.addrsig_sym m0
	.addrsig_sym f1
	.addrsig_sym m1
	.addrsig_sym f2
	.addrsig_sym m2
	.addrsig_sym f3
	.addrsig_sym m3
	.addrsig_sym f4
	.addrsig_sym m4
	.addrsig_sym f5
	.addrsig_sym m5
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
