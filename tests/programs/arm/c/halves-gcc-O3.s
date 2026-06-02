	.arch armv8.2-a
	.fpu neon-fp-armv8
	.arch_extension fp16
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
	.align	2
	.global	poly
	.syntax unified
	.arm
	.type	poly, %function
poly:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vdiv.f16	s2, s0, s2
	vmul.f16	s15, s0, s0
	vmov.f16	s14, #1.5e+0	@ __fp16
	vnmls.f16	s2, s15, s1
	vadd.f16	s0, s2, s14
	bx	lr
	.size	poly, .-poly
	.align	2
	.global	larger
	.syntax unified
	.arm
	.type	larger, %function
larger:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vcvtb.f32.f16	s14, s0
	vcvtb.f32.f16	s15, s1
	vcmp.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	vselgt.f16	s0, s0, s1
	bx	lr
	.size	larger, .-larger
	.align	2
	.global	axpy
	.syntax unified
	.arm
	.type	axpy, %function
axpy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #0
	bxle	lr
	sub	r3, r2, #1
	push	{r4, r5, lr}
	cmp	r3, #6
	vmov.f16	r4, s0	@ __fp16
	bls	.L14
	lsr	lr, r2, #3
	vdup.16	q10, r4
	mov	r3, r0
	mov	ip, r1
	add	lr, r0, lr, lsl #4
.L10:
	vld1.16	{q8}, [r3]
	vld1.16	{q9}, [ip]!
	vmla.f16	q8, q9, q10
	vst1.16	{q8}, [r3]!
	cmp	lr, r3
	bne	.L10
	bic	ip, r2, #7
	cmp	r2, ip
	mov	r3, ip
	popeq	{r4, r5, pc}
.L9:
	sub	lr, r2, r3
	sub	r5, lr, #1
	cmp	r5, #2
	bls	.L12
	lsl	r3, r3, #1
	vdup.16	d17, r4
	add	r5, r0, r3
	add	r3, r1, r3
	tst	lr, #3
	vld1.16	{d18}, [r3]
	bic	r3, lr, #3
	vld1.16	{d16}, [r5]
	add	ip, ip, r3
	vmla.f16	d16, d18, d17
	vst1.16	{d16}, [r5]
	popeq	{r4, r5, pc}
.L12:
	lsl	r3, ip, #1
	vmov.f16	s13, r4	@ __fp16
	add	lr, r0, r3
	vld1.16	{d7[2]}, [lr]
	add	lr, r1, r3
	vld1.16	{d7[0]}, [lr]
	add	lr, r0, r3
	vmla.f16	s15, s13, s14
	vst1.16	{d7[2]}, [lr]
	add	lr, ip, #1
	cmp	r2, lr
	pople	{r4, r5, pc}
	add	ip, ip, #2
	cmp	r2, ip
	add	r2, r3, #2
	add	ip, r0, r2
	vld1.16	{d7[2]}, [ip]
	add	ip, r1, r2
	add	r2, r0, r2
	vld1.16	{d7[0]}, [ip]
	vmla.f16	s15, s13, s14
	vst1.16	{d7[2]}, [r2]
	pople	{r4, r5, pc}
	add	r3, r3, #4
	add	r2, r0, r3
	vld1.16	{d7[2]}, [r2]
	add	r2, r1, r3
	add	r3, r0, r3
	vld1.16	{d7[0]}, [r2]
	vmla.f16	s15, s13, s14
	vst1.16	{d7[2]}, [r3]
	pop	{r4, r5, pc}
.L14:
	mov	r3, #0
	mov	ip, r3
	b	.L9
	.size	axpy, .-axpy
	.align	2
	.global	sum
	.syntax unified
	.arm
	.type	sum, %function
sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #0
	vldr.32	s0, .L30
	bxle	lr
	add	r1, r0, r1, lsl #1
.L26:
	vld1.16	{d7[2]}, [r0]!
	vcvtb.f32.f16	s15, s15
	cmp	r1, r0
	vadd.f32	s0, s0, s15
	bne	.L26
	bx	lr
.L31:
	.align	2
.L30:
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
	@ link register save eliminated.
	cmp	r2, #0
	bxle	lr
	sub	r0, r0, #2
	add	r2, r1, r2, lsl #1
.L34:
	vld1.16	{d7[2]}, [r1]!
	vcvtb.f32.f16	s15, s15
	cmp	r1, r2
	vcvt.s32.f32	s15, s15
	vmov	r3, s15	@ int
	strh	r3, [r0, #2]!	@ movhi
	bne	.L34
	bx	lr
	.size	whole, .-whole
	.global	__aeabi_f2lz
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L91
	movw	r0, #20077
	movt	r0, 16838
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
.LPIC0:
	add	r3, pc, r3
	movw	r10, #12345
	vpush.64	{d8, d9}
	add	lr, r3, #48
	sub	sp, sp, #60
	mov	ip, r10
.L39:
	mla	r10, r0, r10, ip
	add	r3, r3, #2
	ubfx	r2, r10, #15, #16
	and	r1, r2, #31744
	cmp	r1, #31744
	eoreq	r2, r2, #16384
	strh	r2, [r3, #-2]	@ movhi
	cmp	lr, r3
	bne	.L39
	ldr	r3, .L91+4
	movw	r4, #52429
	movt	r4, 52428
	movw	r9, #52428
	movt	r9, 52428
.LPIC1:
	add	r3, pc, r3
	mov	r8, #0
	add	r5, sp, #55
	add	fp, sp, #32
	mov	r6, #5
	add	r2, r3, #48
	str	r3, [sp, #16]
	movw	lr, #43691
	movt	lr, 43690
	sub	r3, r3, #2
	str	r2, [sp, #28]
	strd	r2, [sp, #4]
	str	r10, [sp, #20]
	str	lr, [sp, #24]
.L60:
	ldr	ip, [sp, #8]
	add	r2, r8, #7
	ldr	lr, [sp, #24]
	mov	r1, #24
	add	r3, r8, #13
	mov	r7, r5
	ldrh	r0, [ip, #2]!
	str	ip, [sp, #8]
	vmov.f16	s16, r0	@ __fp16
	umull	ip, r0, lr, r2
	ldr	ip, [sp, #16]
	vmov	s0, s16	@ __fp16
	lsr	r0, r0, #4
	mls	r2, r1, r0, r2
	lsl	r2, r2, #1
	add	r2, ip, r2
	vld1.16	{d0[2]}, [r2]
	umull	r0, r2, lr, r3
	lsr	r2, r2, #4
	mls	r3, r1, r2, r3
	mov	r2, #23
	lsl	r3, r3, #1
	add	r3, ip, r3
	vld1.16	{d9[0]}, [r3]
	add	r3, sp, #12
	vmov	s2, s18	@ __fp16
	bl	poly(PLT)
	vmov	s15, s0	@ __fp16
	vmov	s0, s16	@ __fp16
	vmov.f16	r1, s15	@ __fp16
	bl	larger(PLT)
	vst1.16	{d0[0]}, [r3]
	mov	r3, #10
	strb	r3, [sp, #55]
	mov	ip, #0
	ldrh	r3, [sp, #12]
	str	r8, [sp, #12]
	orr	r3, r3, r1, lsl #16
.L42:
	adds	r1, r3, ip
	mov	r8, r3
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
	umull	r1, r10, r1, r6
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r8, #10
	add	r1, r1, #48
	sbcs	lr, lr, #0
	strb	r1, [r7, #-1]!
	bcs	.L42
	add	r1, fp, r2
	ldr	r8, [sp, #12]
	mov	r7, #4
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	vcvtb.f32.f16	s17, s16
	mov	r3, #10
	strb	r3, [sp, #55]
	mov	ip, #0
	mov	r7, r5
	mov	r2, #23
	str	r8, [sp, #12]
	vcvt.s32.f32	s15, s17
	vmov	r3, s15	@ int
.L45:
	adds	r1, r3, ip
	mov	r8, r3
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
	umull	r1, r10, r1, r6
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r8, #10
	add	r1, r1, #48
	sbcs	lr, lr, #0
	strb	r1, [r7, #-1]!
	bcs	.L45
	add	r1, fp, r2
	ldr	r8, [sp, #12]
	mov	r7, #4
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	vcvtb.f32.f16	s19, s1
	vcmpe.f32	s19, #0
	vmrs	APSR_nzcv, FPSCR
	bmi	.L90
	vmov	r0, s19
	bl	__aeabi_f2lz(PLT)
.L48:
	mov	ip, #0
	mov	r7, r5
	mov	r2, #23
	mov	r3, #10
	str	r8, [sp, #12]
	strb	r3, [sp, #55]
.L51:
	adds	r3, r0, ip
	mov	r8, r0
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
	umull	r3, r10, r3, r6
	lsr	ip, ip, #1
	adds	r3, r3, r1
	cmp	r8, #10
	add	r3, r3, #48
	sbcs	lr, lr, #0
	strb	r3, [r7, #-1]!
	bcs	.L51
	add	r1, fp, r2
	ldr	r8, [sp, #12]
	mov	r7, #4
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	mov	r3, #10
	vcvtb.f64.f16	d16, s16
	strb	r3, [sp, #55]
	vmov.f64	d17, #3.0e+0
	ldr	r3, [sp, #20]
	mov	ip, #0
	mov	r7, r5
	mov	r2, #23
	vmul.f64	d16, d16, d17
	str	r8, [sp, #12]
	lsr	r3, r3, r8
	vmov	s14, r3	@ int
	vcvt.f32.s32	s14, s14
	vcvtb.f16.f64	s15, d16
	vcvtb.f16.f32	s14, s14
	vmov.f16	r3, s15	@ int
	vmov	r1, s14	@ int
	uxth	r3, r3
	orr	r3, r3, r1, lsl #16
.L54:
	adds	r1, r3, ip
	mov	r8, r3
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
	umull	r1, r10, r1, r6
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r8, #10
	add	r1, r1, #48
	sbcs	lr, lr, #0
	strb	r1, [r7, #-1]!
	bcs	.L54
	add	r1, fp, r2
	ldr	r8, [sp, #12]
	mov	r7, #4
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	vcmpe.f32	s19, s17
	vcvtb.f32.f16	s18, s18
	vmrs	APSR_nzcv, FPSCR
	vcmp.f32	s18, s17
	movgt	r2, #1
	movle	r2, #0
	vmrs	APSR_nzcv, FPSCR
	orreq	r2, r2, #2
	beq	.L56
	vcmpe.f32	s18, s17
	vmrs	APSR_nzcv, FPSCR
	movls	r7, #1
	movhi	r7, #0
	lsl	r7, r7, #2
.L56:
	vcmp.f32	s19, s17
	mov	r3, #10
	strb	r3, [sp, #55]
	orr	r2, r2, r7
	mov	r7, #4
	vmrs	APSR_nzcv, FPSCR
	movne	r3, #1
	moveq	r3, #0
	orr	r2, r2, r3, lsl #3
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
	strb	r2, [r5, #-1]
	movgt	r2, #21
	movle	r2, #22
	add	r1, fp, r2
	strbgt	r3, [r5, #-2]
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r2, [sp, #4]
	add	r3, r8, r8, lsl #2
	add	r8, r8, #1
	lsl	r3, r3, #3
	cmp	r8, #24
	add	r3, r3, #15360
	strh	r3, [r2], #2	@ __fp16
	str	r2, [sp, #4]
	bne	.L60
	ldr	r1, .L91+8
	mov	r2, r8
	vmov.f16	s0, #2.5e-1	@ __fp16
	movw	r10, #52428
	movt	r10, 52428
.LPIC5:
	add	r1, pc, r1
	add	r0, r1, #48
	mov	r8, #10
	bl	axpy(PLT)
	ldr	r4, [sp, #28]
	movw	lr, #52429
	movt	lr, 52428
	add	r9, r4, #48
	mov	r6, #5
	str	r9, [sp, #12]
	mov	r9, r5
	str	fp, [sp, #8]
.L64:
	ldrh	r3, [r4], #2	@ __fp16
	mov	ip, #0
	mov	r7, r9
	mov	r2, #23
	strb	r8, [sp, #55]
	uxth	r3, r3
	str	r4, [sp, #4]
.L63:
	adds	r1, r3, ip
	mov	r5, r3
	adc	r1, r1, #0
	mov	r4, ip
	sub	r2, r2, #1
	umull	r0, fp, lr, r1
	bic	r0, fp, #3
	add	r0, r0, fp, lsr #2
	sub	r0, r1, r0
	subs	r3, r3, r0
	sbc	r1, ip, #0
	mul	ip, r10, r3
	umull	fp, r3, r3, lr
	mla	ip, lr, r1, ip
	and	r1, fp, #1
	add	ip, ip, r3
	lsr	fp, fp, #1
	orr	r3, fp, ip, lsl #31
	umull	r1, fp, r1, r6
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r5, #10
	add	r1, r1, #48
	sbcs	r4, r4, #0
	strb	r1, [r7, #-1]!
	bcs	.L63
	ldr	r3, [sp, #8]
	mov	r7, #4
	ldr	r4, [sp, #4]
	mov	r0, #1
	add	r1, r3, r2
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, [sp, #12]
	cmp	r4, r3
	bne	.L64
	ldr	r2, .L91+12
	mov	r5, r9
	ldr	fp, [sp, #8]
	mov	r3, #0
.LPIC7:
	add	r2, pc, r2
	vmov.f32	s12, #1.25e+0
	add	r2, r2, #96
	vmov.f32	s13, #9.0e+0
.L65:
	vmov	s15, r3	@ int
	add	r3, r3, #1
	cmp	r3, #23
	vcvt.f32.s32	s14, s15
	vmov.f32	s15, s13
	vnmls.f32	s15, s14, s12
	vcvtb.f16.f32	s15, s15
	vst1.16	{d7[2]}, [r2]!
	bne	.L65
	ldr	r0, .L91+16
	mov	r1, r3
	mov	r2, r3
	mov	r3, #10
.LPIC8:
	add	r0, pc, r0
	movw	r7, #52428
	movt	r7, 52428
	add	r0, r0, #96
	bl	sum(PLT)
	strb	r3, [sp, #55]
	vmov	r3, s0	@ int
	movw	ip, #52429
	movt	ip, 52428
	mov	r0, #0
	mov	r6, r5
	mov	r4, #5
.L68:
	adds	r9, r3, r0
	mov	r8, r3
	adc	r9, r9, #0
	sub	r2, r2, #1
	umull	r1, lr, ip, r9
	bic	r1, lr, #3
	add	r1, r1, lr, lsr #2
	mov	lr, r0
	sub	r9, r9, r1
	subs	r1, r3, r9
	sbc	r3, r0, #0
	mul	r0, r7, r1
	mla	r0, ip, r3, r0
	umull	r3, r1, r1, ip
	add	r0, r0, r1
	and	r1, r3, #1
	lsr	r3, r3, #1
	orr	r3, r3, r0, lsl #31
	lsr	r0, r0, #1
	umull	r1, r10, r1, r4
	adds	r1, r1, r9
	cmp	r8, #10
	add	r1, r1, #48
	sbcs	lr, lr, #0
	strb	r1, [r6, #-1]!
	bcs	.L68
	add	r1, fp, r2
	mov	r7, #4
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L91+20
	mov	r2, #23
	movw	r10, #52428
	movt	r10, 52428
.LPIC9:
	add	r4, pc, r4
	mov	r6, #5
	add	r1, r4, #96
	add	r0, r4, #144
	bl	whole(PLT)
	movw	lr, #52429
	movt	lr, 52428
	add	r8, r4, #142
	add	r4, r4, #188
	str	r4, [sp, #8]
.L72:
	ldrsh	r3, [r8, #2]!
	mov	ip, #0
	mov	r7, r5
	mov	r2, #23
	mov	r1, #10
	str	r8, [sp, #4]
	strb	r1, [sp, #55]
.L71:
	adds	r1, r3, ip
	mov	r8, r3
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
	umull	r1, r9, r1, r6
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r8, #10
	add	r1, r1, #48
	sbcs	r4, r4, #0
	strb	r1, [r7, #-1]!
	bcs	.L71
	add	r1, fp, r2
	ldr	r8, [sp, #4]
	mov	r7, #4
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, [sp, #8]
	cmp	r8, r3
	bne	.L72
	mov	r0, #0
	add	sp, sp, #60
	@ sp needed
	vldm	sp!, {d8-d9}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L90:
	vneg.f16	s1, s1
	vcvtb.f32.f16	s15, s1
	vmov	r0, s15
	bl	__aeabi_f2lz(PLT)
	b	.L48
.L92:
	.align	2
.L91:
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
