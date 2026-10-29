	.arch armv7-a
	.fpu vfpv3-d16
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
	.file	"special.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"erf\000"
	.align	2
.LC1:
	.ascii	" nan\000"
	.align	2
.LC2:
	.ascii	" %.14g\000"
	.align	2
.LC3:
	.ascii	"/nan\000"
	.align	2
.LC4:
	.ascii	"/%.5g\000"
	.align	2
.LC5:
	.ascii	"\000"
	.align	2
.LC6:
	.ascii	"erfc\000"
	.align	2
.LC7:
	.ascii	"tgamma\000"
	.align	2
.LC8:
	.ascii	"lgamma\000"
	.align	2
.LC9:
	.ascii	"%.12g %.12g %.12g %.12g %.5g %.5g\000"
	.align	2
.LC10:
	.ascii	" %.12g %.12g %.12g %.12g\012\000"
	.align	2
.LC11:
	.ascii	"%g %g %g\012\000"
	.align	2
.LC12:
	.ascii	"%d %d %d\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r0, .L38+8
	ldr	r5, .L38+12
	ldr	r10, .L38+16
.LPIC0:
	add	r0, pc
	ldr	r8, .L38+20
.LPIC1:
	add	r5, pc
	ldr	r9, .L38+24
.LPIC3:
	add	r10, pc
	vpush.64	{d8, d9, d10, d11, d12}
	sub	sp, sp, #56
.LPIC2:
	add	r8, pc
.LPIC5:
	add	r9, pc
	mov	r6, r5
	add	r4, r5, #216
	mov	r7, r5
	bl	printf(PLT)
	b	.L6
.L31:
	bl	printf(PLT)
.L3:
	vcvt.f32.f64	s0, d8
	bl	erff(PLT)
	vcmp.f32	s0, s0
	ldr	r0, .L38+28
.LPIC4:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	beq	.L4
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L30
.L6:
	vldmia.64	r7!, {d8}
	vmov.f64	d0, d8
	bl	erf(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r8
	vmrs	APSR_nzcv, FPSCR
	bne	.L31
	mov	r0, r10
	bl	printf(PLT)
	b	.L3
.L4:
	vcvt.f64.f32	d7, s0
	mov	r0, r9
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L6
.L30:
	ldr	r0, .L38+32
	mov	r7, r5
	ldr	r10, .L38+36
.LPIC6:
	add	r0, pc
	ldr	r8, .L38+40
	bl	puts(PLT)
	ldr	r0, .L38+44
	ldr	r9, .L38+48
.LPIC9:
	add	r10, pc
.LPIC7:
	add	r0, pc
.LPIC8:
	add	r8, pc
.LPIC11:
	add	r9, pc
	bl	printf(PLT)
	b	.L11
.L33:
	bl	printf(PLT)
.L8:
	vcvt.f32.f64	s0, d8
	bl	erfcf(PLT)
	vcmp.f32	s0, s0
	ldr	r0, .L38+52
.LPIC10:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	beq	.L9
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L32
.L11:
	vldmia.64	r7!, {d8}
	vmov.f64	d0, d8
	bl	erfc(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r8
	vmrs	APSR_nzcv, FPSCR
	bne	.L33
	mov	r0, r10
	bl	printf(PLT)
	b	.L8
.L9:
	vcvt.f64.f32	d7, s0
	mov	r0, r9
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L11
.L32:
	ldr	r0, .L38+56
	ldr	r9, .L38+60
.LPIC12:
	add	r0, pc
	ldr	r7, .L38+64
	bl	puts(PLT)
	ldr	r0, .L38+68
	ldr	r8, .L38+72
.LPIC15:
	add	r9, pc
.LPIC13:
	add	r0, pc
.LPIC14:
	add	r7, pc
.LPIC17:
	add	r8, pc
	bl	printf(PLT)
	b	.L16
.L35:
	bl	printf(PLT)
.L13:
	vcvt.f32.f64	s0, d8
	bl	tgammaf(PLT)
	vcmp.f32	s0, s0
	ldr	r0, .L38+76
.LPIC16:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	beq	.L14
	bl	printf(PLT)
	cmp	r5, r4
	beq	.L34
.L16:
	vldmia.64	r5!, {d8}
	vmov.f64	d0, d8
	bl	tgamma(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r7
	vmrs	APSR_nzcv, FPSCR
	bne	.L35
	mov	r0, r9
	bl	printf(PLT)
	b	.L13
.L14:
	vcvt.f64.f32	d7, s0
	mov	r0, r8
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r5, r4
	bne	.L16
.L34:
	ldr	r0, .L38+80
	ldr	r8, .L38+84
.LPIC18:
	add	r0, pc
	ldr	r5, .L38+88
	bl	puts(PLT)
	ldr	r0, .L38+92
	ldr	r7, .L38+96
.LPIC21:
	add	r8, pc
.LPIC19:
	add	r0, pc
.LPIC20:
	add	r5, pc
.LPIC23:
	add	r7, pc
	bl	printf(PLT)
	b	.L21
.L37:
	bl	printf(PLT)
.L18:
	vcvt.f32.f64	s0, d8
	bl	lgammaf(PLT)
	vcmp.f32	s0, s0
	ldr	r0, .L38+100
.LPIC22:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	beq	.L19
	bl	printf(PLT)
	cmp	r6, r4
	beq	.L36
.L21:
	vldmia.64	r6!, {d8}
	vmov.f64	d0, d8
	bl	lgamma(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r5
	vmrs	APSR_nzcv, FPSCR
	bne	.L37
	mov	r0, r8
	bl	printf(PLT)
	b	.L18
.L19:
	vcvt.f64.f32	d7, s0
	mov	r0, r7
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r4
	bne	.L21
.L36:
	ldr	r7, .L38+104
	ldr	r9, .L38+108
	ldr	r8, .L38+112
.LPIC25:
	add	r7, pc
	ldr	r0, .L38+116
	add	r6, r7, #216
.LPIC26:
	add	r9, pc
.LPIC27:
	add	r8, pc
	add	r7, r7, #304
.LPIC24:
	add	r0, pc
	bl	puts(PLT)
.L22:
	vldmia.64	r6!, {d8}
	vmov.f64	d0, d8
	bl	j0(PLT)
	vmov.f64	d7, d0
	vneg.f64	d0, d8
	vmov	r4, r5, d7
	bl	j1(PLT)
	vmov.f64	d9, d0
	vmov.f64	d0, d8
	bl	y0(PLT)
	vmov.f64	d10, d0
	vmov.f64	d0, d8
	bl	y1(PLT)
	vcvt.f32.f64	s25, d8
	vmov.f64	d11, d0
	vmov.f32	s0, s25
	bl	j0f(PLT)
	vmov.f32	s24, s0
	vmov.f32	s0, s25
	bl	y1f(PLT)
	vcvt.f64.f32	d0, s0
	mov	r2, r4
	mov	r3, r5
	vcvt.f64.f32	d12, s24
	vstr.64	d9, [sp]
	mov	r0, r9
	vstr.64	d11, [sp, #16]
	vstr.64	d0, [sp, #32]
	vstr.64	d10, [sp, #8]
	vstr.64	d12, [sp, #24]
	bl	printf(PLT)
	vmov.f64	d0, d8
	movs	r0, #3
	bl	jn(PLT)
	vmov.f64	d7, d0
	mvn	r0, #19
	vmov.f64	d0, d8
	vmov	r4, r5, d7
	bl	jn(PLT)
	movs	r0, #2
	vmov.f64	d9, d0
	vmov.f64	d0, d8
	bl	yn(PLT)
	vmov.f64	d7, d0
	vmov.f64	d0, d8
	mvn	r0, #14
	vmov.f64	d8, d7
	bl	yn(PLT)
	mov	r2, r4
	mov	r3, r5
	mov	r0, r8
	vstr.64	d9, [sp]
	vstr.64	d0, [sp, #16]
	vstr.64	d8, [sp, #8]
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L22
	vldr.64	d0, .L38
	bl	j0(PLT)
	vmov.f64	d7, d0
	vldr.64	d0, .L38
	vmov	r4, r5, d7
	bl	y0(PLT)
	vmov.f64	d8, d0
	movs	r0, #5
	vldr.64	d0, .L38
	bl	jn(PLT)
	ldr	r0, .L38+120
	mov	r2, r4
	mov	r3, r5
	vstr.64	d0, [sp, #8]
.LPIC28:
	add	r0, pc
	vstr.64	d8, [sp]
	bl	printf(PLT)
	add	r0, sp, #44
	vmov.f64	d0, #-5.0e-1
	bl	lgamma_r(PLT)
	add	r0, sp, #48
	vmov.f64	d0, #-1.5e+0
	bl	lgamma_r(PLT)
	add	r0, sp, #52
	vmov.f64	d0, #4.0e+0
	bl	lgamma_r(PLT)
	ldr	r0, .L38+124
	ldrd	r2, r3, [sp, #48]
.LPIC29:
	add	r0, pc
	ldr	r1, [sp, #44]
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #56
	@ sp needed
	vldm	sp!, {d8-d12}
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L39:
	.align	3
.L38:
	.word	0
	.word	0
	.word	.LC0-(.LPIC0+4)
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LC2-(.LPIC3+4)
	.word	.LC1-(.LPIC2+4)
	.word	.LC4-(.LPIC5+4)
	.word	.LC3-(.LPIC4+4)
	.word	.LC5-(.LPIC6+4)
	.word	.LC2-(.LPIC9+4)
	.word	.LC1-(.LPIC8+4)
	.word	.LC6-(.LPIC7+4)
	.word	.LC4-(.LPIC11+4)
	.word	.LC3-(.LPIC10+4)
	.word	.LC5-(.LPIC12+4)
	.word	.LC2-(.LPIC15+4)
	.word	.LC1-(.LPIC14+4)
	.word	.LC7-(.LPIC13+4)
	.word	.LC4-(.LPIC17+4)
	.word	.LC3-(.LPIC16+4)
	.word	.LC5-(.LPIC18+4)
	.word	.LC2-(.LPIC21+4)
	.word	.LC1-(.LPIC20+4)
	.word	.LC8-(.LPIC19+4)
	.word	.LC4-(.LPIC23+4)
	.word	.LC3-(.LPIC22+4)
	.word	.LANCHOR0-(.LPIC25+4)
	.word	.LC9-(.LPIC26+4)
	.word	.LC10-(.LPIC27+4)
	.word	.LC5-(.LPIC24+4)
	.word	.LC11-(.LPIC28+4)
	.word	.LC12-(.LPIC29+4)
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
	.type	values, %object
	.size	values, 216
values:
	.word	0
	.word	0
	.word	0
	.word	-2147483648
	.word	0
	.word	1070596096
	.word	-1717986918
	.word	-1076258407
	.word	0
	.word	1071644672
	.word	0
	.word	1072168960
	.word	0
	.word	1072693248
	.word	-1821066134
	.word	1072694296
	.word	0
	.word	1073217536
	.word	0
	.word	1073741824
	.word	1717986918
	.word	-1073584538
	.word	0
	.word	1074659328
	.word	0
	.word	1075052544
	.word	0
	.word	1075445760
	.word	-1717986918
	.word	1076402585
	.word	0
	.word	1077608448
	.word	0
	.word	1077805056
	.word	0
	.word	1080381440
	.word	1717986918
	.word	1080391270
	.word	0
	.word	-1072300032
	.word	0
	.word	-1069277184
	.word	0
	.word	-1066979328
	.word	210911779
	.word	1002937505
	.word	536870912
	.word	1107468383
	.word	0
	.word	-1073217536
	.word	0
	.word	2146435072
	.word	0
	.word	2146959360
	.type	at.0, %object
	.size	at.0, 88
at.0:
	.word	0
	.word	1070596096
	.word	0
	.word	1072693248
	.word	0
	.word	1073741824
	.word	0
	.word	1074659328
	.word	0
	.word	1075445760
	.word	0
	.word	1076396032
	.word	0
	.word	1077411840
	.word	0
	.word	1077510144
	.word	0
	.word	1077805056
	.word	0
	.word	1079570432
	.word	0
	.word	1083130880
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
