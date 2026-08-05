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
	ldr	r0, .L36
	ldr	r5, .L36+4
	ldr	r10, .L36+8
.LPIC0:
	add	r0, pc
	ldr	r8, .L36+12
.LPIC1:
	add	r5, pc
	ldr	r9, .L36+16
.LPIC3:
	add	r10, pc
	vpush.64	{d8}
	sub	sp, sp, #16
.LPIC2:
	add	r8, pc
.LPIC5:
	add	r9, pc
	mov	r6, r5
	add	r4, r5, #216
	mov	r7, r5
	bl	printf(PLT)
	b	.L6
.L29:
	bl	printf(PLT)
.L3:
	vcvt.f32.f64	s0, d8
	bl	erff(PLT)
	vcmp.f32	s0, s0
	ldr	r0, .L36+20
.LPIC4:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	beq	.L4
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L28
.L6:
	vldmia.64	r7!, {d8}
	vmov.f64	d0, d8
	bl	erf(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r8
	vmrs	APSR_nzcv, FPSCR
	bne	.L29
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
.L28:
	ldr	r0, .L36+24
	mov	r7, r5
	ldr	r10, .L36+28
.LPIC6:
	add	r0, pc
	ldr	r8, .L36+32
	bl	puts(PLT)
	ldr	r0, .L36+36
	ldr	r9, .L36+40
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
.L31:
	bl	printf(PLT)
.L8:
	vcvt.f32.f64	s0, d8
	bl	erfcf(PLT)
	vcmp.f32	s0, s0
	ldr	r0, .L36+44
.LPIC10:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	beq	.L9
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L30
.L11:
	vldmia.64	r7!, {d8}
	vmov.f64	d0, d8
	bl	erfc(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r8
	vmrs	APSR_nzcv, FPSCR
	bne	.L31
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
.L30:
	ldr	r0, .L36+48
	ldr	r9, .L36+52
.LPIC12:
	add	r0, pc
	ldr	r7, .L36+56
	bl	puts(PLT)
	ldr	r0, .L36+60
	ldr	r8, .L36+64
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
.L33:
	bl	printf(PLT)
.L13:
	vcvt.f32.f64	s0, d8
	bl	tgammaf(PLT)
	vcmp.f32	s0, s0
	ldr	r0, .L36+68
.LPIC16:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	beq	.L14
	bl	printf(PLT)
	cmp	r5, r4
	beq	.L32
.L16:
	vldmia.64	r5!, {d8}
	vmov.f64	d0, d8
	bl	tgamma(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r7
	vmrs	APSR_nzcv, FPSCR
	bne	.L33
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
.L32:
	ldr	r0, .L36+72
	ldr	r8, .L36+76
.LPIC18:
	add	r0, pc
	ldr	r5, .L36+80
	bl	puts(PLT)
	ldr	r0, .L36+84
	ldr	r7, .L36+88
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
.L35:
	bl	printf(PLT)
.L18:
	vcvt.f32.f64	s0, d8
	bl	lgammaf(PLT)
	vcmp.f32	s0, s0
	ldr	r0, .L36+92
.LPIC22:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	beq	.L19
	bl	printf(PLT)
	cmp	r6, r4
	beq	.L34
.L21:
	vldmia.64	r6!, {d8}
	vmov.f64	d0, d8
	bl	lgamma(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r5
	vmrs	APSR_nzcv, FPSCR
	bne	.L35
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
.L34:
	ldr	r0, .L36+96
.LPIC24:
	add	r0, pc
	bl	puts(PLT)
	add	r0, sp, #4
	vmov.f64	d0, #-5.0e-1
	bl	lgamma_r(PLT)
	add	r0, sp, #8
	vmov.f64	d0, #-1.5e+0
	bl	lgamma_r(PLT)
	add	r0, sp, #12
	vmov.f64	d0, #4.0e+0
	bl	lgamma_r(PLT)
	ldr	r0, .L36+100
	ldrd	r2, r3, [sp, #8]
.LPIC25:
	add	r0, pc
	ldr	r1, [sp, #4]
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L37:
	.align	2
.L36:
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
	.word	.LC5-(.LPIC24+4)
	.word	.LC9-(.LPIC25+4)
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
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
