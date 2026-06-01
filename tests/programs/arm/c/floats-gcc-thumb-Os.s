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
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"floats.c"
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
	.global	__aeabi_l2d
	.global	__aeabi_l2f
	.global	__aeabi_ul2d
	.global	__aeabi_ul2f
	.global	__aeabi_d2lz
	.global	__aeabi_d2ulz
	.global	__aeabi_f2lz
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L13+4
	vpush.64	{d8, d9, d10, d11, d12, d13, d14, d15}
	sub	sp, sp, #24
.LPIC0:
	add	r4, pc
	vldr.64	d13, [r4]
	vldr.64	d8, [r4, #8]
	vldr.64	d9, [r4, #16]
	vldr.64	d17, [r4, #24]
	vldr.64	d11, [r4, #32]
	vldr.64	d12, [r4, #40]
	vmul.f64	d16, d17, d17
	vldr.32	s29, [r4, #88]
	vldr.32	s28, [r4, #92]
	vldr.32	s30, [r4, #96]
	vldr.32	s31, [r4, #100]
	vstr.64	d16, [sp]
	vstr.64	d16, [sp, #16]
	vadd.f64	d16, d13, d8
	vldr.64	d10, [sp, #16]
	vldr.64	d18, [sp, #16]
	vstr.64	d17, [sp, #8]	@ int
	vmov	r0, r1, d16
	vsub.f64	d10, d10, d18
	bl	print_num(PLT)
	vsub.f64	d16, d13, d9
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vmul.f64	d16, d13, d9
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vdiv.f64	d16, d9, d12
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vmov.f64	d16, d9
	vfma.f64	d16, d13, d8
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vmov.f64	d16, d9
	vfnma.f64	d16, d13, d8
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vsqrt.f64	d16, d12
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vabs.f64	d16, d8
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vneg.f64	d16, d11
	vmov	r0, r1, d16
	bl	print_num(PLT)
	ldrd	r0, [sp]
	bl	print_num(PLT)
	vmov	r0, r1, d10	@ int
	bl	print_num(PLT)
	vadd.f32	s15, s29, s28
	movs	r1, #0
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vmov.f32	s15, s28
	vfnms.f32	s15, s29, s30
	movs	r1, #0
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vmov.f32	s14, #3.0e+0
	movs	r1, #0
	vdiv.f32	s15, s30, s14
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vmov.f32	s15, #1.0e+1
	movs	r1, #0
	vmul.f32	s15, s31, s15
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	movs	r1, #0
	vsqrt.f32	s15, s30
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vcvt.f64.f32	d16, s30
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vcvt.f32.f64	s15, d9
	movs	r1, #0
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vldr.64	d17, [sp, #8]	@ int
	movs	r1, #0
	vcvt.f32.f64	s15, d17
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
	movs	r1, #0
	bl	print_num(PLT)
	ldrd	r0, [r4, #144]
	bl	__aeabi_ul2d(PLT)
	bl	print_num(PLT)
	ldrd	r0, [r4, #152]
	bl	__aeabi_ul2d(PLT)
	bl	print_num(PLT)
	ldrd	r0, [r4, #152]
	bl	__aeabi_ul2f(PLT)
	movs	r1, #0
	bl	print_num(PLT)
	vldr.64	d7, [r4, #136]	@ int
	vcvt.f64.u32	d16, s14
	vmov	r0, r1, d16
	bl	print_num(PLT)
	vldr.64	d7, [r4, #120]	@ int
	movs	r1, #0
	vcvt.f32.s32	s14, s14
	vmov	r0, s14	@ int
	bl	print_num(PLT)
	vmov	r0, r1, d8
	bl	__aeabi_d2lz(PLT)
	bl	print_num(PLT)
	vldr.64	d17, [r4, #56]
	vcvt.s32.f64	s15, d17
	vmov	r0, s15	@ int
	asrs	r1, r0, #31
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
	movs	r1, #0
	vcvt.u32.f64	s15, d7
	vmov	r0, s15	@ int
	bl	print_num(PLT)
	vcvt.s32.f32	s15, s28
	vmov	r0, s15	@ int
	asrs	r1, r0, #31
	bl	print_num(PLT)
	ldr	r0, [r4, #116]	@ float
	bl	__aeabi_f2lz(PLT)
	bl	print_num(PLT)
	vldr.64	d0, [r4, #48]
	bl	llround(PLT)
	bl	print_num(PLT)
	vldr.64	d0, [r4, #56]
	bl	llround(PLT)
	bl	print_num(PLT)
	vmov.f64	d0, d8
	bl	floor(PLT)
	vmov	r0, r1, d0	@ int
	bl	print_num(PLT)
	vmov.f64	d0, d8
	bl	ceil(PLT)
	vmov	r0, r1, d0	@ int
	bl	print_num(PLT)
	vmov.f64	d0, d8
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
	bl	print_num(PLT)
	vmov.f32	s0, s28
	bl	floorf(PLT)
	vstr.32	s0, [sp]
	ldr	r0, [sp]
	movs	r1, #0
	bl	print_num(PLT)
	vmov.f64	d1, d8
	vmov.f64	d0, d13
	bl	fmin(PLT)
	vmov	r0, r1, d0	@ int
	bl	print_num(PLT)
	vmov.f64	d1, d10
	vmov.f64	d0, d8
	bl	fmax(PLT)
	vmov	r0, r1, d0	@ int
	bl	print_num(PLT)
	vmov.f32	s1, s28
	vmov.f32	s0, s29
	bl	fminf(PLT)
	vstr.32	s0, [sp]
	ldr	r0, [sp]
	movs	r1, #0
	bl	print_num(PLT)
	vcmpe.f64	d13, d13
	movs	r1, #0
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f64	d13, d8
	ite	ls
	movls	r2, #1
	movhi	r2, #0
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d13, d13
	ite	gt
	movgt	r3, #1
	movle	r3, #0
	lsl	r3, r3, #1
	orr	r3, r3, r2, lsl #2
	ite	ge
	movge	r2, #1
	movlt	r2, #0
	it	mi
	orrmi	r3, r3, #1
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d13, d8
	orr	r3, r3, r2, lsl #3
	vldr.32	s16, .L13
	ite	eq
	moveq	r2, #1
	movne	r2, #0
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f32	s29, s28
	orr	r3, r3, r2, lsl #4
	ite	ne
	movne	r2, #1
	moveq	r2, #0
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d11, #0
	orr	r3, r3, r2, lsl #5
	ite	mi
	movmi	r2, #1
	movpl	r2, #0
	orr	r3, r3, r2, lsl #11
	ite	ge
	movge	r2, #1
	movlt	r2, #0
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f64	d13, d10
	orr	r3, r3, r2, lsl #12
	ite	eq
	moveq	r2, #1
	movne	r2, #0
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d10, d10
	orr	r3, r3, r2, lsl #13
	ite	gt
	movgt	r2, #1
	movle	r2, #0
	orr	r3, r3, r2, lsl #6
	ite	mi
	movmi	r2, #1
	movpl	r2, #0
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f64	d13, d10
	orr	r3, r3, r2, lsl #7
	ite	eq
	moveq	r2, #1
	movne	r2, #0
	orr	r3, r3, r2, lsl #8
	ite	ne
	movne	r2, #1
	moveq	r2, #0
	vmrs	APSR_nzcv, FPSCR
	orr	r3, r3, r2, lsl #9
	ite	hi
	movhi	r0, #1
	movls	r0, #0
	orr	r0, r3, r0, lsl #10
	bl	print_num(PLT)
	vmov.i64	d17, #0	@ float
	movs	r3, #1
	vmov.f64	d20, #1.0e+0
.L5:
	vmov	s15, r3	@ int
	adds	r3, r3, #1
	cmp	r3, #101
	vcvt.f64.s32	d19, s15
	vcvt.f32.s32	s15, s15
	vdiv.f64	d18, d20, d19
	vfma.f32	s16, s15, s30
	vadd.f64	d17, d17, d18
	bne	.L5
	vmov	r0, r1, d17	@ int
	bl	print_num(PLT)
	vmov	r0, s16	@ int
	movs	r1, #0
	bl	print_num(PLT)
	vcmp.f64	d13, d9
	vmrs	APSR_nzcv, FPSCR
	ite	gt
	vmovgt	r0, r1, d13
	vmovle	r0, r1, d9
	bl	print_num(PLT)
	vcmp.f32	s29, s28
	movs	r1, #0
	vmrs	APSR_nzcv, FPSCR
	ite	mi
	vmovmi	r0, s29
	vmovpl	r0, s28
	bl	print_num(PLT)
	movs	r0, #0
	add	sp, sp, #24
	@ sp needed
	vldm	sp!, {d8-d15}
	pop	{r4, r5, r6, pc}
.L14:
	.align	2
.L13:
	.word	0
	.word	.LANCHOR0-(.LPIC0+4)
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
