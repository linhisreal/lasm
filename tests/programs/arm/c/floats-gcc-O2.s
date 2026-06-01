# exit: 0
	.arch armv7-a
	.fpu neon-vfpv4
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"floats.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	print_num, %function
print_num:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	movw	ip, #52429
	movt	ip, 52428
	sub	sp, sp, #24
	movw	r6, #52428
	movt	r6, 52428
	add	r5, sp, #23
	mov	r2, #23
	mov	r4, #5
	mov	r3, #10
	strb	r3, [sp, #23]
.L4:
	adds	r8, r0, r1
	mov	r7, r0
	adc	r8, r8, #0
	sub	r2, r2, #1
	umull	r3, lr, ip, r8
	bic	r3, lr, #3
	add	r3, r3, lr, lsr #2
	mov	lr, r1
	sub	r8, r8, r3
	subs	r3, r0, r8
	sbc	r10, r1, #0
	umull	r0, r9, r3, ip
	mul	r1, r6, r3
	and	r3, r0, #1
	mla	r1, ip, r10, r1
	lsr	r0, r0, #1
	add	r1, r1, r9
	umull	r3, r9, r3, r4
	orr	r0, r0, r1, lsl #31
	lsr	r1, r1, #1
	adds	r3, r3, r8
	cmp	r7, #10
	add	r3, r3, #48
	sbcs	lr, lr, #0
	strb	r3, [r5, #-1]!
	bcs	.L4
	mov	r1, sp
	mov	r7, #4
	add	r1, r1, r2
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	print_num, .-print_num
	.global	__aeabi_l2d
	.global	__aeabi_l2f
	.global	__aeabi_ul2d
	.global	__aeabi_ul2f
	.global	__aeabi_d2lz
	.global	__aeabi_d2ulz
	.global	__aeabi_f2lz
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	vmov.f32	s13, #3.0e+0
	ldr	r4, .L55+4
	vpush.64	{d8, d9, d10, d11, d12, d13, d14}
	sub	sp, sp, #8
.LPIC0:
	add	r4, pc, r4
	vldr.64	d8, [r4]
	vldr.64	d9, [r4, #8]
	vldr.64	d10, [r4, #16]
	vldr.64	d16, [r4, #24]
	vadd.f64	d19, d8, d9
	vldr.64	d13, [r4, #32]
	vldr.64	d18, [r4, #40]
	vmul.f64	d17, d16, d16
	vldr.32	s23, [r4, #88]
	vldr.32	s22, [r4, #92]
	vldr.32	s28, [r4, #96]
	vmov	r0, r1, d19
	vldr.32	s15, [r4, #100]
	vstr.64	d17, [sp]
	vldr.64	d12, [sp]
	vldr.64	d19, [sp]
	bl	print_num(PLT)
	vsub.f64	d12, d12, d19
	vsub.f64	d19, d8, d10
	vmov	r0, r1, d19
	bl	print_num(PLT)
	vmul.f64	d19, d8, d10
	vmov	r0, r1, d19
	bl	print_num(PLT)
	vdiv.f64	d19, d10, d18
	vmov	r0, r1, d19
	vmov.f64	d19, d10
	bl	print_num(PLT)
	vfma.f64	d19, d8, d9
	vmov	r0, r1, d19
	vmov.f64	d19, d10
	bl	print_num(PLT)
	vfnma.f64	d19, d8, d9
	vmov	r0, r1, d19
	bl	print_num(PLT)
	vsqrt.f64	d18, d18
	vmov	r0, r1, d18
	vabs.f64	d18, d9
	bl	print_num(PLT)
	vmov	r0, r1, d18
	vneg.f64	d18, d13
	bl	print_num(PLT)
	vmov	r0, r1, d18
	bl	print_num(PLT)
	vmov	r0, r1, d17	@ int
	bl	print_num(PLT)
	vmov	r0, r1, d12	@ int
	bl	print_num(PLT)
	vadd.f32	s14, s23, s22
	mov	r1, #0
	vmov	r0, s14	@ int
	vmov.f32	s14, s22
	bl	print_num(PLT)
	vfnms.f32	s14, s23, s28
	mov	r1, #0
	vmov	r0, s14	@ int
	bl	print_num(PLT)
	mov	r1, #0
	vdiv.f32	s14, s28, s13
	vmov	r0, s14	@ int
	vmov.f32	s14, #1.0e+1
	bl	print_num(PLT)
	mov	r1, #0
	vmul.f32	s15, s15, s14
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	mov	r1, #0
	vsqrt.f32	s15, s28
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vcvt.f64.f32	d17, s28
	vmov	r0, r1, d17
	bl	print_num(PLT)
	vcvt.f32.f64	s15, d10
	mov	r1, #0
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vcvt.f32.f64	s15, d16
	mov	r1, #0
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	ldrd	r0, [r4, #120]
	bl	__aeabi_l2d(PLT)
	bl	print_num(PLT)
	ldrd	r0, [r4, #128]
	bl	__aeabi_l2d(PLT)
	bl	print_num(PLT)
	ldrd	r0, [r4, #128]
	bl	__aeabi_l2f(PLT)
	mov	r1, #0
	bl	print_num(PLT)
	ldrd	r0, [r4, #144]
	bl	__aeabi_ul2d(PLT)
	bl	print_num(PLT)
	ldrd	r0, [r4, #152]
	bl	__aeabi_ul2d(PLT)
	bl	print_num(PLT)
	ldrd	r0, [r4, #152]
	bl	__aeabi_ul2f(PLT)
	mov	r1, #0
	bl	print_num(PLT)
	vldr.64	d7, [r4, #136]	@ int
	vcvt.f64.u32	d16, s14
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vldr.64	d7, [r4, #120]	@ int
	mov	r1, #0
	vcvt.f32.s32	s14, s14
	vmov	r0, s14	@ int
	bl	print_num(PLT)
	vmov	r0, r1, d9
	bl	__aeabi_d2lz(PLT)
	bl	print_num(PLT)
	vldr.64	d16, [r4, #56]
	vcvt.s32.f64	s15, d16
	vmov	r0, s15	@ int
	asr	r1, r0, #31
	bl	print_num(PLT)
	ldrd	r0, [r4, #64]
	bl	__aeabi_d2lz(PLT)
	bl	print_num(PLT)
	ldrd	r0, [r4, #72]
	bl	__aeabi_d2lz(PLT)
	bl	print_num(PLT)
	ldrd	r0, [r4, #64]
	bl	__aeabi_d2ulz(PLT)
	bl	print_num(PLT)
	vldr.64	d7, [r4, #80]
	mov	r1, #0
	vcvt.u32.f64	s15, d7
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vcvt.s32.f32	s15, s22
	vmov	r0, s15	@ int
	asr	r1, r0, #31
	bl	print_num(PLT)
	ldr	r0, [r4, #116]	@ float
	bl	__aeabi_f2lz(PLT)
	bl	print_num(PLT)
	vldr.64	d0, [r4, #48]
	bl	llround(PLT)
	bl	print_num(PLT)
	vldr.64	d0, [r4, #56]
	bl	llround(PLT)
	vmov.f64	d0, d9
	bl	print_num(PLT)
	bl	floor(PLT)
	vmov	r0, r1, d0	@ int
	vmov.f64	d0, d9
	bl	print_num(PLT)
	bl	ceil(PLT)
	vmov	r0, r1, d0	@ int
	vmov.f64	d0, d9
	bl	print_num(PLT)
	bl	trunc(PLT)
	vmov	r0, r1, d0	@ int
	bl	print_num(PLT)
	vldr.64	d0, [r4, #48]
	bl	round(PLT)
	vmov	r0, r1, d0	@ int
	bl	print_num(PLT)
	vldr.64	d0, [r4, #48]
	bl	rint(PLT)
	vmov	r0, r1, d0	@ int
	vmov.f32	s0, s22
	bl	print_num(PLT)
	bl	floorf(PLT)
	mov	r1, #0
	vmov	r0, s0	@ int
	vmov.f64	d1, d9
	vmov.f64	d0, d8
	bl	print_num(PLT)
	bl	fmin(PLT)
	vmov.f64	d1, d12
	vmov	r0, r1, d0	@ int
	vmov.f64	d0, d9
	bl	print_num(PLT)
	bl	fmax(PLT)
	vmov	r0, r1, d0	@ int
	vmov.f32	s1, s22
	vmov.f32	s0, s23
	bl	print_num(PLT)
	bl	fminf(PLT)
	mov	r1, #0
	vmov	r0, s0	@ int
	bl	print_num(PLT)
	vcmpe.f64	d8, d9
	vmrs	APSR_nzcv, FPSCR
	movmi	r3, #1
	movpl	r3, #0
	orrgt	r3, r3, #6
	bgt	.L11
	vcmpe.f64	d8, d8
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f64	d8, d9
	bls	.L53
	vmrs	APSR_nzcv, FPSCR
	bge	.L11
	vcmp.f64	d8, d8
	vmrs	APSR_nzcv, FPSCR
	beq	.L18
	mov	r3, #32
.L19:
	vcmp.f64	d12, d12
	vmrs	APSR_nzcv, FPSCR
	movne	r2, #512
	beq	.L22
.L25:
	vcmpe.f64	d8, d12
	orr	r3, r2, r3
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f32	s23, s22
	movhi	r2, #1
	movls	r2, #0
	vmrs	APSR_nzcv, FPSCR
	orr	r3, r3, r2, lsl #10
	orrmi	r3, r3, #2048
	movmi	r0, #0
	bmi	.L28
	movge	r0, #1
	movlt	r0, #0
	lsl	r0, r0, #12
.L28:
	vcmp.f64	d13, #0
	orr	r0, r0, r3
	vmov.i64	d16, #0	@ float
	vldr.32	s15, .L55
	vmov.f64	d19, #1.0e+0
	vmrs	APSR_nzcv, FPSCR
	moveq	r3, #1
	movne	r3, #0
	orr	r0, r0, r3, lsl #13
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r3, #1
.L29:
	vmov	s14, r3	@ int
	add	r3, r3, #1
	cmp	r3, #101
	vcvt.f64.s32	d18, s14
	vcvt.f32.s32	s14, s14
	vdiv.f64	d17, d19, d18
	vfma.f32	s15, s14, s28
	vadd.f64	d16, d16, d17
	bne	.L29
	vmov	r0, r1, d16	@ int
	bl	print_num(PLT)
	vmov	r0, s15	@ int
	mov	r1, #0
	bl	print_num(PLT)
	vcmp.f64	d8, d10
	vmrs	APSR_nzcv, FPSCR
	vmovgt	r0, r1, d8
	vmovle	r0, r1, d10
	bl	print_num(PLT)
	vcmp.f32	s23, s22
	mov	r1, #0
	vmrs	APSR_nzcv, FPSCR
	vmovmi	r0, s23
	vmovpl	r0, s22
	bl	print_num(PLT)
	mov	r0, #0
	add	sp, sp, #8
	@ sp needed
	vldm	sp!, {d8-d14}
	pop	{r4, r5, r6, pc}
.L11:
	orr	r3, r3, #8
.L18:
	vcmp.f64	d8, d9
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f64	d8, d12
	movne	r2, #1
	moveq	r2, #0
	vmrs	APSR_nzcv, FPSCR
	orr	r3, r3, r2, lsl #5
	orrgt	r3, r3, #80
	ble	.L54
.L22:
	orr	r3, r3, #256
	mov	r2, #0
	b	.L25
.L54:
	bpl	.L48
	orr	r3, r3, #144
	b	.L22
.L53:
	vmrs	APSR_nzcv, FPSCR
	orrge	r3, r3, #12
	orrlt	r3, r3, #4
	b	.L18
.L48:
	orr	r3, r3, #16
	b	.L19
.L56:
	.align	2
.L55:
	.word	0
	.word	.LANCHOR0-(.LPIC0+8)
	.size	main, .-main
	.data
	.align	3
	.set	.LANCHOR0,. + 0
	.type	vd, %object
	.size	vd, 88
vd:
	.word	0
	.word	1073217536
	.word	0
	.word	-1073610752
	.word	-1717986918
	.word	1069128089
	.word	-2013235812
	.word	2117592124
	.word	0
	.word	-2147483648
	.word	0
	.word	1074266112
	.word	0
	.word	1074003968
	.word	0
	.word	-1073479680
	.word	1620131072
	.word	1138841828
	.word	1620131072
	.word	-1008641820
	.word	0
	.word	1106103653
	.type	vf, %object
	.size	vf, 32
vf:
	.word	1069547520
	.word	-1072693248
	.word	1036831949
	.word	2137108966
	.word	-2147483648
	.word	1077936128
	.word	1075838976
	.word	-1057488896
	.type	vl, %object
	.size	vl, 24
vl:
	.word	-5
	.word	-1
	.word	1
	.word	2097152
	.word	-1
	.word	-1
	.type	vu, %object
	.size	vu, 16
vu:
	.word	-1
	.word	-1
	.word	1
	.word	-2147483648
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
