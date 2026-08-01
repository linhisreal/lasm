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
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 38, 1
	.eabi_attribute 18, 4
	.file	"halves.c"
	.text
	.global	__aeabi_uldivmod
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	print_num, %function
print_num:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	sub	sp, sp, #24
	movs	r4, #23
	mov	r8, sp
	movs	r3, #10
	strb	r3, [sp, #23]
.L2:
	subs	r4, r4, #1
	mov	r0, r6
	mov	r1, r5
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod(PLT)
	adds	r2, r2, #48
	strb	r2, [r4, r8]
	mov	r2, r6
	mov	r3, r5
	cmp	r2, #10
	mov	r6, r0
	mov	r5, r1
	sbcs	r3, r3, #0
	bcs	.L2
	movs	r7, #4
	movs	r0, #1
	add	r1, r8, r4
	rsb	r2, r4, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	print_num, .-print_num
	.align	1
	.global	poly
	.syntax unified
	.thumb
	.thumb_func
	.type	poly, %function
poly:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vmul.f16	s15, s0, s0
	vdiv.f16	s0, s0, s2
	vnmls.f16	s0, s15, s1
	vmov.f16	s15, #1.5e+0	@ __fp16
	vadd.f16	s0, s0, s15
	bx	lr
	.size	poly, .-poly
	.align	1
	.global	larger
	.syntax unified
	.thumb
	.thumb_func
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
	.align	1
	.global	axpy
	.syntax unified
	.thumb
	.thumb_func
	.type	axpy, %function
axpy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
.L10:
	cmp	r3, r2
	blt	.L11
	bx	lr
.L11:
	add	ip, r1, r3, lsl #1
	vld1.16	{d7[2]}, [r0]
	adds	r3, r3, #1
	vld1.16	{d7[0]}, [ip]
	vmla.f16	s15, s0, s14
	vst1.16	{d7[2]}, [r0]!
	b	.L10
	.size	axpy, .-axpy
	.align	1
	.global	sum
	.syntax unified
	.thumb
	.thumb_func
	.type	sum, %function
sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	vldr.32	s0, .L15
.L13:
	cmp	r3, r1
	blt	.L14
	bx	lr
.L14:
	add	r2, r0, r3, lsl #1
	adds	r3, r3, #1
	vld1.16	{d7[2]}, [r2]
	vcvtb.f32.f16	s15, s15
	vadd.f32	s0, s0, s15
	b	.L13
.L16:
	.align	2
.L15:
	.word	0
	.size	sum, .-sum
	.align	1
	.global	whole
	.syntax unified
	.thumb
	.thumb_func
	.type	whole, %function
whole:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
.L18:
	cmp	r3, r2
	blt	.L19
	bx	lr
.L19:
	add	ip, r1, r3, lsl #1
	vld1.16	{d7[2]}, [ip]
	vcvtb.f32.f16	s15, s15
	vcvt.s32.f32	s15, s15
	vmov	ip, s15	@ int
	strh	ip, [r0, r3, lsl #1]	@ movhi
	adds	r3, r3, #1
	b	.L18
	.size	whole, .-whole
	.global	__aeabi_f2lz
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	movw	r5, #12345
	ldr	r7, .L40+4
	ldr	r1, .L40
	movs	r4, #0
.LPIC0:
	add	r7, pc
	vpush.64	{d8, d9, d10}
	mov	r2, r7
	sub	sp, sp, #8
	mov	r0, r5
.L23:
	mla	r5, r1, r5, r0
	ubfx	r3, r5, #15, #16
	and	r6, r3, #31744
	cmp	r6, #31744
	beq	.L21
.L38:
	adds	r4, r4, #1
	strh	r3, [r2]	@ movhi
	cmp	r4, #24
	add	r2, r2, #2
	bne	.L23
	ldr	r8, .L40+8
	mov	r10, #0
.LPIC1:
	add	r8, pc
	add	r6, r8, #48
	mov	r9, r6
.L27:
	ldrh	r3, [r7], #2
	movs	r1, #0
	vmov.f16	s16, r3	@ __fp16
	add	r3, r10, #7
	vmov	s0, s16	@ __fp16
	udiv	r2, r3, r4
	mls	r3, r4, r2, r3
	add	r3, r8, r3, lsl #1
	vld1.16	{d9[2]}, [r3]
	add	r3, r10, #13
	udiv	r2, r3, r4
	vmov	s1, s19	@ __fp16
	mls	r3, r4, r2, r3
	add	r3, r8, r3, lsl #1
	vld1.16	{d9[0]}, [r3]
	add	r3, sp, #4
	vmov	s2, s18	@ __fp16
	bl	poly(PLT)
	vmov.f16	r0, s0	@ __fp16
	vmov	s0, s16	@ __fp16
	bl	larger(PLT)
	vst1.16	{d0[0]}, [r3]
	ldrh	r3, [sp, #4]
	orr	r0, r3, r0, lsl #16
	bl	print_num(PLT)
	vcvtb.f32.f16	s17, s16
	movs	r1, #0
	vcvt.s32.f32	s15, s17
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vcvtb.f32.f16	s20, s19
	vcmpe.f32	s20, #0
	vmrs	APSR_nzcv, FPSCR
	bpl	.L37
	vneg.f16	s19, s19
	vcvtb.f32.f16	s15, s19
	vmov	r0, s15
.L39:
	bl	__aeabi_f2lz(PLT)
	movs	r1, #0
	bl	print_num(PLT)
	vcvtb.f64.f16	d0, s16
	vmov.f64	d16, #3.0e+0
	lsr	r3, r5, r10
	vmov	s15, r3	@ int
	movs	r1, #0
	vmul.f64	d0, d0, d16
	vcvt.f32.s32	s15, s15
	vcvtb.f16.f64	s0, d0
	vcvtb.f16.f32	s15, s15
	vmov.f16	r3, s0	@ int
	vmov.f16	r0, s15	@ __fp16
	uxth	r3, r3
	orr	r0, r3, r0, lsl #16
	bl	print_num(PLT)
	vcvtb.f32.f16	s18, s18
	movs	r2, #1
	movs	r3, #1
	movs	r0, #1
	movs	r1, #0
	vcmpe.f32	s17, s18
	vmrs	APSR_nzcv, FPSCR
	vcmp.f32	s17, s18
	it	lt
	movlt	r2, #0
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f32	s17, s20
	it	ne
	movne	r3, #0
	vmrs	APSR_nzcv, FPSCR
	vcmp.f32	s17, s20
	lsl	r3, r3, #1
	orr	r3, r3, r2, lsl #2
	orr	r2, r3, #1
	it	pl
	movpl	r2, r3
	vmrs	APSR_nzcv, FPSCR
	it	eq
	moveq	r0, #0
	orr	r0, r2, r0, lsl #3
	bl	print_num(PLT)
	add	r3, r10, r10, lsl #2
	add	r10, r10, #1
	lsls	r3, r3, #3
	cmp	r10, #24
	add	r3, r3, #15360
	strh	r3, [r9], #2	@ __fp16
	bne	.L27
	ldr	r1, .L40+12
	movs	r4, #0
	mov	r2, r10
	vmov.f16	s0, #2.5e-1	@ __fp16
.LPIC4:
	add	r1, pc
	add	r0, r1, #48
	bl	axpy(PLT)
.L28:
	ldrh	r0, [r6], #2	@ __fp16
	movs	r1, #0
	adds	r4, r4, #1
	uxth	r0, r0
	bl	print_num(PLT)
	cmp	r4, #24
	bne	.L28
	ldr	r3, .L40+16
	movs	r4, #0
	vmov.f32	s13, #1.25e+0
	vmov.f32	s14, #9.0e+0
.LPIC6:
	add	r3, pc
	adds	r3, r3, #96
.L29:
	vmov	s15, r4	@ int
	adds	r4, r4, #1
	cmp	r4, #23
	vcvt.f32.s32	s12, s15
	vmov.f32	s15, s14
	vnmls.f32	s15, s12, s13
	vcvtb.f16.f32	s15, s15
	vst1.16	{d7[2]}, [r3]!
	bne	.L29
	ldr	r5, .L40+20
	mov	r1, r4
.LPIC7:
	add	r5, pc
	add	r6, r5, #96
	mov	r0, r6
	bl	sum(PLT)
	vstr.32	s0, [sp, #4]
	ldr	r0, [sp, #4]
	movs	r1, #0
	bl	print_num(PLT)
	add	r0, r5, #142
	mov	r2, r4
	mov	r5, r0
	movs	r4, #0
	mov	r1, r6
	bl	whole(PLT)
.L30:
	ldrsh	r0, [r5], #2
	movs	r1, #0
	adds	r4, r4, #1
	bl	print_num(PLT)
	cmp	r4, #23
	bne	.L30
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	vldm	sp!, {d8-d10}
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L21:
	eor	r3, r3, #16384
	b	.L38
.L37:
	vmov	r0, s20
	b	.L39
.L41:
	.align	2
.L40:
	.word	1103515245
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LANCHOR0-(.LPIC4+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LANCHOR0-(.LPIC7+4)
	.size	main, .-main
	.bss
	.align	1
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
	.type	ints.0, %object
	.size	ints.0, 46
ints.0:
	.space	46
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
