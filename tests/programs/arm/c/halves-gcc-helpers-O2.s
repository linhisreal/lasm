	.arch armv7-a
	.fpu neon
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 38, 1
	.eabi_attribute 18, 4
	.file	"halves.c"
	.text
	.global	__gnu_h2f_ieee
	.global	__gnu_f2h_ieee
	.align	2
	.global	poly
	.syntax unified
	.arm
	.type	poly, %function
poly:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	vmov	r0, s0
	vmov	r5, s1
	vpush.64	{d8}
	vmov	r4, s2
	bl	__gnu_h2f_ieee(PLT)
	vmov	s16, r0
	vmul.f32	s15, s16, s16
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	bl	__gnu_h2f_ieee(PLT)
	mov	r3, r0	@ float
	mov	r0, r5	@ __fp16
	vmov	s17, r3
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vmul.f32	s15, s17, s15
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	bl	__gnu_h2f_ieee(PLT)
	mov	r3, r0	@ float
	mov	r0, r4	@ __fp16
	vmov	s17, r3
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vdiv.f32	s15, s16, s15
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vsub.f32	s15, s17, s15
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	bl	__gnu_h2f_ieee(PLT)
	vmov.f32	s15, #1.5e+0
	vmov	s14, r0
	vadd.f32	s15, s14, s15
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	vmov	s0, r0
	vldm	sp!, {d8}
	pop	{r4, r5, r6, pc}
	.size	poly, .-poly
	.align	2
	.global	larger
	.syntax unified
	.arm
	.type	larger, %function
larger:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	vmov	r5, s0
	vmov	r4, s1
	vpush.64	{d8}
	mov	r0, r5	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	mov	r3, r0	@ float
	mov	r0, r4	@ __fp16
	vmov	s16, r3
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vcmpe.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	ble	.L5
	mov	r4, r5	@ __fp16
.L5:
	vldm	sp!, {d8}
	vmov	s0, r4
	pop	{r4, r5, r6, pc}
	.size	larger, .-larger
	.align	2
	.global	axpy
	.syntax unified
	.arm
	.type	axpy, %function
axpy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	subs	r7, r2, #0
	vpush.64	{d8}
	ble	.L9
	mov	r4, r0
	vmov	r0, s0
	add	r7, r4, r7, lsl #1
	mov	r5, r1
	bl	__gnu_h2f_ieee(PLT)
	vmov	s17, r0
.L11:
	ldrh	r0, [r5], #2	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	ldrh	r6, [r4]	@ __fp16
	vmul.f32	s15, s15, s17
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	bl	__gnu_h2f_ieee(PLT)
	mov	r3, r0	@ float
	mov	r0, r6	@ __fp16
	vmov	s16, r3
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vadd.f32	s15, s16, s15
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	strh	r0, [r4], #2	@ __fp16
	cmp	r7, r4
	bne	.L11
.L9:
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, pc}
	.size	axpy, .-axpy
	.align	2
	.global	sum
	.syntax unified
	.arm
	.type	sum, %function
sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cmp	r1, #0
	vpush.64	{d8}
	ble	.L18
	mov	r4, r0
	vldr.32	s16, .L21
	add	r5, r0, r1, lsl #1
.L17:
	ldrh	r0, [r4], #2	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	cmp	r4, r5
	vadd.f32	s16, s16, s15
	bne	.L17
	vmov.f32	s0, s16
	vldm	sp!, {d8}
	pop	{r4, r5, r6, pc}
.L18:
	vldr.32	s16, .L21
	vmov.f32	s0, s16
	vldm	sp!, {d8}
	pop	{r4, r5, r6, pc}
.L22:
	.align	2
.L21:
	.word	0
	.size	sum, .-sum
	.align	2
	.global	whole
	.syntax unified
	.arm
	.type	whole, %function
whole:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #0
	bxle	lr
	push	{r4, r5, r6, lr}
	mov	r4, r1
	sub	r5, r0, #2
	add	r6, r1, r2, lsl #1
.L25:
	ldrh	r0, [r4], #2	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	cmp	r4, r6
	vcvt.s32.f32	s15, s15
	vmov	r3, s15	@ int
	strh	r3, [r5, #2]!	@ movhi
	bne	.L25
	pop	{r4, r5, r6, pc}
	.size	whole, .-whole
	.global	__aeabi_f2lz
	.global	__gnu_d2h_ieee
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L86
	movw	r0, #20077
	movt	r0, 16838
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
.LPIC0:
	add	r3, pc, r3
	movw	lr, #12345
	vpush.64	{d8}
	add	r4, r3, #48
	sub	sp, sp, #68
	mov	ip, lr
.L34:
	mla	lr, r0, lr, ip
	add	r3, r3, #2
	ubfx	r2, lr, #15, #16
	and	r1, r2, #31744
	cmp	r1, #31744
	eoreq	r2, r2, #16384
	strh	r2, [r3, #-2]	@ movhi
	cmp	r4, r3
	bne	.L34
	ldr	r3, .L86+4
	movw	r4, #52429
	movt	r4, 52428
	movw	r9, #52428
	movt	r9, 52428
.LPIC1:
	add	r3, pc, r3
	mov	r6, #0
	add	fp, sp, #63
	add	r8, sp, #40
	mov	r5, #5
	add	r2, r3, #48
	str	r3, [sp, #24]
	str	r2, [sp, #36]
	sub	r3, r3, #2
	str	lr, [sp, #32]
	strd	r2, [sp, #12]
	movw	r3, #43691
	movt	r3, 43690
	str	r3, [sp, #28]
.L55:
	ldr	ip, [sp, #16]
	add	r2, r6, #7
	ldr	lr, [sp, #28]
	mov	r1, #24
	add	r3, r6, #13
	ldrh	r0, [ip, #2]!
	str	ip, [sp, #16]
	vmov	s0, r0
	mov	r7, r0	@ __fp16
	strh	r0, [sp]	@ __fp16
	umull	ip, r0, lr, r2
	ldr	ip, [sp, #24]
	lsr	r0, r0, #4
	mls	r2, r1, r0, r2
	lsl	r2, r2, #1
	ldrh	r10, [ip, r2]	@ __fp16
	umull	r0, r2, lr, r3
	vmov	s1, r10
	strh	r10, [sp, #4]	@ __fp16
	lsr	r2, r2, #4
	mls	r3, r1, r2, r3
	lsl	r3, r3, #1
	ldrh	r3, [ip, r3]	@ __fp16
	vmov	s2, r3
	strh	r3, [sp, #8]	@ __fp16
	bl	poly(PLT)
	vmov.f32	s15, s0
	vmov	s1, r10
	vmov	s0, r7
	mov	r7, fp
	vmov	r10, s15
	bl	larger(PLT)
	vmov	r3, s0
	mov	ip, #0
	mov	r2, #23
	strh	r3, [sp, #20]	@ __fp16
	mov	r3, #10
	strb	r3, [sp, #63]
	ldrh	r3, [sp, #20]
	str	r6, [sp, #20]
	orr	r3, r3, r10, lsl #16
.L37:
	adds	r1, r3, ip
	mov	r6, r3
	adc	r1, r1, #0
	mov	lr, ip
	sub	r2, r2, #1
	umull	r0, r10, r4, r1
	bic	r0, r10, #3
	add	r0, r0, r10, lsr #2
	sub	r0, r1, r0
	subs	r3, r3, r0
	sbc	r1, ip, #0
	mul	ip, r9, r3
	umull	r10, r3, r3, r4
	mla	ip, r4, r1, ip
	and	r1, r10, #1
	add	ip, ip, r3
	lsr	r10, r10, #1
	orr	r3, r10, ip, lsl #31
	umull	r1, r10, r1, r5
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r6, #10
	add	r1, r1, #48
	sbcs	lr, lr, #0
	strb	r1, [r7, #-1]!
	bcs	.L37
	add	r1, r8, r2
	ldr	r6, [sp, #20]
	rsb	r2, r2, #24
	mov	r7, #4
	mov	r0, #1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldrh	r0, [sp]	@ __fp16
	mov	r7, fp
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	mov	r3, #10
	strb	r3, [sp, #63]
	vcvt.s32.f32	s15, s15
	mov	ip, #0
	mov	r2, #23
	str	r6, [sp, #20]
	vmov	r3, s15	@ int
.L40:
	adds	r1, r3, ip
	mov	r6, r3
	adc	r1, r1, #0
	mov	lr, ip
	sub	r2, r2, #1
	umull	r0, r10, r4, r1
	bic	r0, r10, #3
	add	r0, r0, r10, lsr #2
	sub	r0, r1, r0
	subs	r3, r3, r0
	sbc	r1, ip, #0
	mul	ip, r9, r3
	umull	r10, r3, r3, r4
	mla	ip, r4, r1, ip
	and	r1, r10, #1
	add	ip, ip, r3
	lsr	r10, r10, #1
	orr	r3, r10, ip, lsl #31
	umull	r1, r10, r1, r5
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r6, #10
	add	r1, r1, #48
	sbcs	lr, lr, #0
	strb	r1, [r7, #-1]!
	bcs	.L40
	add	r1, r8, r2
	ldr	r6, [sp, #20]
	rsb	r2, r2, #24
	mov	r7, #4
	mov	r0, #1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldrh	r0, [sp, #4]	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vcmpe.f32	s15, #0
	vmrs	APSR_nzcv, FPSCR
	bmi	.L85
	bl	__aeabi_f2lz(PLT)
.L43:
	mov	ip, #0
	mov	r7, fp
	mov	r2, #23
	mov	r3, #10
	str	r6, [sp, #20]
	strb	r3, [sp, #63]
.L46:
	adds	r3, r0, ip
	mov	r6, r0
	adc	r3, r3, #0
	mov	lr, ip
	sub	r2, r2, #1
	umull	r1, r10, r4, r3
	bic	r1, r10, #3
	add	r1, r1, r10, lsr #2
	sub	r1, r3, r1
	subs	r0, r0, r1
	sbc	r3, ip, #0
	mul	ip, r9, r0
	umull	r10, r0, r0, r4
	mla	ip, r4, r3, ip
	and	r3, r10, #1
	add	ip, ip, r0
	lsr	r10, r10, #1
	orr	r0, r10, ip, lsl #31
	umull	r3, r10, r3, r5
	lsr	ip, ip, #1
	adds	r3, r3, r1
	cmp	r6, #10
	add	r3, r3, #48
	sbcs	lr, lr, #0
	strb	r3, [r7, #-1]!
	bcs	.L46
	add	r1, r8, r2
	ldr	r6, [sp, #20]
	rsb	r2, r2, #24
	mov	r7, #4
	mov	r0, #1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, [sp, #32]
	lsr	r0, r3, r6
	vmov	s15, r0	@ int
	vcvt.f32.s32	s15, s15
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	lsl	r7, r0, #16
	ldrh	r0, [sp]	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vmov.f64	d17, #3.0e+0
	vcvt.f64.f32	d16, s15
	vmul.f64	d16, d16, d17
	vmov	r0, r1, d16
	bl	__gnu_d2h_ieee(PLT)
	uxth	r0, r0
	orr	r0, r7, r0
	mov	ip, #0
	mov	r7, fp
	mov	r2, #23
	mov	r3, #10
	str	r6, [sp, #20]
	strb	r3, [sp, #63]
.L49:
	adds	r3, r0, ip
	mov	r6, r0
	adc	r3, r3, #0
	mov	lr, ip
	sub	r2, r2, #1
	umull	r1, r10, r4, r3
	bic	r1, r10, #3
	add	r1, r1, r10, lsr #2
	sub	r1, r3, r1
	subs	r0, r0, r1
	sbc	r3, ip, #0
	mul	ip, r9, r0
	umull	r10, r0, r0, r4
	mla	ip, r4, r3, ip
	and	r3, r10, #1
	add	ip, ip, r0
	lsr	r10, r10, #1
	orr	r0, r10, ip, lsl #31
	umull	r3, r10, r3, r5
	lsr	ip, ip, #1
	adds	r3, r3, r1
	cmp	r6, #10
	add	r3, r3, #48
	sbcs	lr, lr, #0
	strb	r3, [r7, #-1]!
	bcs	.L49
	add	r1, r8, r2
	ldr	r6, [sp, #20]
	rsb	r2, r2, #24
	mov	r7, #4
	mov	r0, #1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldrh	r0, [sp]	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s16, r0
	ldrh	r0, [sp, #4]	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	ldrh	r0, [sp, #8]	@ __fp16
	vcmpe.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	movmi	r10, #1
	movpl	r10, #0
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vcmp.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	orreq	r10, r10, #2
	beq	.L51
	ldrh	r0, [sp, #8]	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	vcmpe.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	movge	r7, #1
	movlt	r7, #0
	lsl	r7, r7, #2
.L51:
	ldrh	r0, [sp]	@ __fp16
	orr	r7, r7, r10
	bl	__gnu_h2f_ieee(PLT)
	vmov	s16, r0
	ldrh	r0, [sp, #4]	@ __fp16
	bl	__gnu_h2f_ieee(PLT)
	vmov	s15, r0
	mov	r3, #10
	strb	r3, [sp, #63]
	vcmp.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	movne	r3, #1
	moveq	r3, #0
	orr	r2, r7, r3, lsl #3
	mov	r7, #4
	umull	r3, r0, r4, r2
	and	r3, r0, #12
	add	r3, r3, r0, lsr #2
	sub	r3, r2, r3
	subs	r3, r2, r3
	sbc	r0, r0, r0
	cmp	r2, #9
	umull	r3, r1, r3, r4
	lsr	r3, r3, #1
	mla	r1, r4, r0, r1
	mov	r0, #1
	orr	r3, r3, r1, lsl #31
	add	r3, r3, r3, lsl #2
	sub	r2, r2, r3, lsl #1
	movgt	r3, #49
	add	r2, r2, #48
	strb	r2, [fp, #-1]
	movgt	r2, #21
	movle	r2, #22
	add	r1, r8, r2
	strbgt	r3, [fp, #-2]
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r2, [sp, #12]
	add	r3, r6, r6, lsl #2
	add	r6, r6, #1
	lsl	r3, r3, #3
	cmp	r6, #24
	add	r3, r3, #15360
	strh	r3, [r2], #2	@ __fp16
	str	r2, [sp, #12]
	bne	.L55
	ldr	r1, .L86+8
	movw	r3, #13312
	mov	r2, r6
	vmov	s0, r3
.LPIC5:
	add	r1, pc, r1
	movw	r10, #52428
	movt	r10, 52428
	add	r0, r1, #48
	bl	axpy(PLT)
	ldr	r3, [sp, #36]
	movw	lr, #52429
	movt	lr, 52428
	add	r4, r3, #48
	mov	r6, #10
	str	r4, [sp, #8]
	mov	r5, #5
	mov	r4, r3
	str	r8, [sp, #4]
.L59:
	ldrh	r3, [r4], #2	@ __fp16
	mov	ip, #0
	mov	r8, fp
	mov	r2, #23
	strb	r6, [sp, #63]
	uxth	r3, r3
	str	r4, [sp]
.L58:
	adds	r1, r3, ip
	mov	r7, r3
	adc	r1, r1, #0
	mov	r4, ip
	sub	r2, r2, #1
	umull	r0, r9, lr, r1
	bic	r0, r9, #3
	add	r0, r0, r9, lsr #2
	sub	r0, r1, r0
	subs	r3, r3, r0
	sbc	r1, ip, #0
	mul	ip, r10, r3
	umull	r9, r3, r3, lr
	mla	ip, lr, r1, ip
	and	r1, r9, #1
	add	ip, ip, r3
	lsr	r9, r9, #1
	orr	r3, r9, ip, lsl #31
	umull	r1, r9, r1, r5
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r7, #10
	add	r1, r1, #48
	sbcs	r4, r4, #0
	strb	r1, [r8, #-1]!
	bcs	.L58
	ldr	r3, [sp, #4]
	mov	r7, #4
	ldr	r4, [sp]
	mov	r0, #1
	add	r1, r3, r2
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, [sp, #8]
	cmp	r4, r3
	bne	.L59
	ldr	r5, .L86+12
	mov	r4, #0
	ldr	r8, [sp, #4]
	vmov.f32	s17, #1.25e+0
.LPIC7:
	add	r5, pc, r5
	vmov.f32	s16, #9.0e+0
	add	r5, r5, #96
.L60:
	vmov	s15, r4	@ int
	vmov.f32	s14, s16
	add	r4, r4, #1
	vcvt.f32.s32	s15, s15
	vnmls.f32	s14, s15, s17
	vmov	r0, s14
	bl	__gnu_f2h_ieee(PLT)
	cmp	r4, #23
	strh	r0, [r5], #2	@ __fp16
	bne	.L60
	ldr	r0, .L86+16
	mov	r1, r4
	movw	r6, #52428
	movt	r6, 52428
.LPIC8:
	add	r0, pc, r0
	mov	r5, fp
	add	r0, r0, #96
	bl	sum(PLT)
	mov	r3, #10
	strb	r3, [sp, #63]
	vmov	r3, s0	@ int
	movw	r2, #52429
	movt	r2, 52428
	mov	r0, #0
	mov	lr, #5
.L63:
	adds	r9, r3, r0
	mov	r7, r3
	adc	r9, r9, #0
	sub	r4, r4, #1
	umull	r1, ip, r2, r9
	bic	r1, ip, #3
	add	r1, r1, ip, lsr #2
	mov	ip, r0
	sub	r9, r9, r1
	subs	r1, r3, r9
	sbc	r3, r0, #0
	mul	r0, r6, r1
	mla	r0, r2, r3, r0
	umull	r3, r1, r1, r2
	add	r0, r0, r1
	and	r1, r3, #1
	lsr	r3, r3, #1
	orr	r3, r3, r0, lsl #31
	lsr	r0, r0, #1
	umull	r1, r10, r1, lr
	adds	r1, r1, r9
	cmp	r7, #10
	add	r1, r1, #48
	sbcs	ip, ip, #0
	strb	r1, [r5, #-1]!
	bcs	.L63
	mov	r7, #4
	mov	r0, #1
	add	r1, r8, r4
	rsb	r2, r4, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, .L86+20
	mov	r2, #23
	movw	r10, #52428
	movt	r10, 52428
.LPIC9:
	add	r3, pc, r3
	mov	r5, #5
	add	r1, r3, #96
	add	r0, r3, #144
	mov	r4, r3
	bl	whole(PLT)
	movw	lr, #52429
	movt	lr, 52428
	add	r6, r4, #142
	add	r4, r4, #188
	str	r4, [sp, #4]
.L67:
	ldrsh	r3, [r6, #2]!
	mov	ip, #0
	mov	r7, fp
	mov	r2, #23
	mov	r1, #10
	str	r6, [sp]
	strb	r1, [sp, #63]
.L66:
	adds	r1, r3, ip
	mov	r6, r3
	adc	r1, r1, #0
	mov	r4, ip
	sub	r2, r2, #1
	umull	r0, r9, lr, r1
	bic	r0, r9, #3
	add	r0, r0, r9, lsr #2
	sub	r0, r1, r0
	subs	r3, r3, r0
	sbc	r1, ip, #0
	mul	ip, r10, r3
	umull	r9, r3, r3, lr
	mla	ip, lr, r1, ip
	and	r1, r9, #1
	add	ip, ip, r3
	lsr	r9, r9, #1
	orr	r3, r9, ip, lsl #31
	umull	r1, r9, r1, r5
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r6, #10
	add	r1, r1, #48
	sbcs	r4, r4, #0
	strb	r1, [r7, #-1]!
	bcs	.L66
	add	r1, r8, r2
	ldr	r6, [sp]
	mov	r7, #4
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, [sp, #4]
	cmp	r6, r3
	bne	.L67
	mov	r0, #0
	add	sp, sp, #68
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L85:
	vneg.f32	s15, s15
	vmov	r0, s15
	bl	__gnu_f2h_ieee(PLT)
	bl	__gnu_h2f_ieee(PLT)
	bl	__aeabi_f2lz(PLT)
	b	.L43
.L87:
	.align	2
.L86:
	.word	.LANCHOR0-(.LPIC0+8)
	.word	.LANCHOR0-(.LPIC1+8)
	.word	.LANCHOR0-(.LPIC5+8)
	.word	.LANCHOR0-(.LPIC7+8)
	.word	.LANCHOR0-(.LPIC8+8)
	.word	.LANCHOR0-(.LPIC9+8)
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	table.3, %object
	.size	table.3, 48
table.3:
	.space	48
	.type	out.2, %object
	.size	out.2, 48
out.2:
	.space	48
	.type	small.1, %object
	.size	small.1, 46
small.1:
	.space	46
	.space	2
	.type	ints.0, %object
	.size	ints.0, 46
ints.0:
	.space	46
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
