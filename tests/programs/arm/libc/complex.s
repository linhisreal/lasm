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
	.file	"complex.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	" %s(%.*g, %.*g)\000"
	.text
	.align	1
	.p2align 2,,3
	.global	show
	.syntax unified
	.thumb
	.thumb_func
	.type	show, %function
show:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	vcmp.f64	d0, d0
	push	{lr}
	mov	r2, r1
	sub	sp, sp, #28
	mov	r1, r0
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d1, d1
	bne	.L2
	vmrs	APSR_nzcv, FPSCR
	vldr.64	d7, .L8
	it	ne
	vmovne.f64	d1, d7
.L3:
	ldr	r0, .L8+8
	str	r2, [sp, #8]
	vstr.64	d1, [sp, #16]
.LPIC0:
	add	r0, pc
	vstr.64	d0, [sp]
	bl	printf(PLT)
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
.L2:
	vmrs	APSR_nzcv, FPSCR
	vldr.64	d0, .L8
	beq	.L3
	vmov.f64	d1, d0
	b	.L3
.L9:
	.align	3
.L8:
	.word	0
	.word	2146959360
	.word	.LC0-(.LPIC0+4)
	.size	show, .-show
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"\000"
	.align	2
.LC2:
	.ascii	" %.12g %.12g %g %g\012\000"
	.align	2
.LC5:
	.ascii	"cpow\000"
	.align	2
.LC9:
	.ascii	"\012\000"
	.align	2
.LC13:
	.ascii	"\012%g %g %g %.12g\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 240
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r0, #0
	ldr	fp, .L46+56
	vpush.64	{d8, d9, d10, d11, d12, d13, d14, d15}
	sub	sp, sp, #268
	adr	r3, .L46+16
	ldrd	r2, [r3]
.LPIC1:
	add	fp, pc
	vldr.64	d10, .L46
	add	r9, sp, #24
	strd	r2, [sp, #80]
	add	r10, sp, #264
	adr	r3, .L46+24
	ldrd	r2, [r3]
	strd	r2, [sp, #88]
	movs	r2, #0
	movs	r3, #0
	movt	r3, 16368
	strd	r2, [sp, #96]
	strd	r2, [sp, #112]
	movs	r1, #0
	movt	r1, 16352
	strd	r2, [sp, #168]
	strd	r2, [sp, #208]
	movs	r2, #0
	movs	r3, #0
	movt	r3, 65520
	strd	r2, [sp, #216]
	movs	r2, #0
	mov	r3, #12288
	movt	r3, 16518
	strd	r2, [sp, #104]
	movs	r2, #0
	mov	r3, #-1073741824
	strd	r2, [sp, #120]
	strd	r2, [sp, #136]
	movs	r2, #0
	mov	r3, #-2147483648
	strd	r2, [sp, #144]
	strd	r2, [sp, #160]
	adr	r3, .L46+32
	ldrd	r2, [r3]
	strd	r2, [sp, #184]
	adr	r5, .L46+40
	ldrd	r4, [r5]
	strd	r0, [sp, #24]
	adr	r3, .L46+48
	ldrd	r2, [r3]
	strd	r2, [sp, #192]
	movs	r0, #0
	movs	r2, #0
	movs	r1, #0
	movt	r1, 16336
	movs	r3, #0
	movt	r3, 32752
	strd	r0, [sp, #32]
	movs	r0, #0
	strd	r2, [sp, #200]
	movs	r1, #0
	movt	r1, 49144
	strd	r2, [sp, #224]
	strd	r0, [sp, #40]
	movs	r2, #0
	movs	r3, #0
	movs	r0, #0
	mov	r1, #1073741824
	strd	r4, [sp, #72]
	strd	r0, [sp, #48]
	movs	r0, #0
	movs	r1, #0
	movt	r1, 16392
	strd	r2, [sp, #128]
	strd	r0, [sp, #56]
	movs	r0, #0
	movs	r1, #0
	movt	r1, 49168
	strd	r2, [sp, #152]
	strd	r0, [sp, #64]
	vstr.64	d10, [sp, #240]
	vstr.64	d10, [sp, #248]
	strd	r2, [sp, #176]
	strd	r2, [sp, #232]
	strd	r2, [sp, #256]
.L26:
	vldr.64	d9, [r9]
	vldr.64	d8, [r9, #8]
	vcmp.f64	d9, d9
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d8, d8
	bne	.L11
	vmrs	APSR_nzcv, FPSCR
	vmov.f64	d7, d9
	ite	ne
	vmovne.f64	d6, d10
	vmoveq.f64	d6, d8
.L12:
	ldr	r0, .L46+60
	movs	r2, #6
	mov	r1, fp
	str	r2, [sp, #8]
	vstr.64	d6, [sp, #16]
.LPIC2:
	add	r0, pc
	vstr.64	d7, [sp]
	bl	printf(PLT)
	vmov.f64	d1, d8
	vmov.f64	d0, d9
	bl	cabs(PLT)
	vmov.f64	d7, d0
	vmov.f64	d1, d8
	vmov.f64	d0, d9
	vmov	r4, r5, d7
	bl	carg(PLT)
	vmov.f64	d11, d0
	vmov.f64	d1, d8
	vmov.f64	d0, d9
	bl	carg(PLT)
	vcmp.f64	d11, d0
	vmrs	APSR_nzcv, FPSCR
	beq	.L41
	vldr.64	d11, .L46+8
.L13:
	vmov.f64	d1, d8
	vmov.f64	d0, d9
	bl	creal(PLT)
	vmov.f64	d12, d0
	vmov.f64	d1, d8
	vmov.f64	d0, d9
	bl	creal(PLT)
	vcmp.f64	d12, d0
	vmrs	APSR_nzcv, FPSCR
	beq	.L42
	vldr.64	d12, .L46+8
.L14:
	vmov.f64	d1, d8
	vmov.f64	d0, d9
	bl	cimag(PLT)
	vmov.f64	d13, d0
	vmov.f64	d1, d8
	vmov.f64	d0, d9
	bl	cimag(PLT)
	vcmp.f64	d13, d0
	vmrs	APSR_nzcv, FPSCR
	beq	.L43
	vldr.64	d0, .L46+8
.L15:
	mov	r2, r4
	ldr	r0, .L46+64
	ldr	r4, .L46+68
	mov	r3, r5
	ldr	r8, .L46+72
.LPIC3:
	add	r0, pc
	vstr.64	d11, [sp]
.LPIC4:
	add	r4, pc
	vstr.64	d0, [sp, #16]
.LPIC5:
	add	r8, pc
	vstr.64	d12, [sp, #8]
	add	r7, r4, #272
	bl	printf(PLT)
	movs	r6, #12
	vcvt.f32.f64	s23, d9
	vcvt.f32.f64	s22, d8
	b	.L25
.L45:
	vmrs	APSR_nzcv, FPSCR
	beq	.L32
	vmov.f64	d0, d10
	vldr.64	d1, .L46
.L17:
	vstr.64	d0, [sp]
	movs	r2, #12
	mov	r1, r5
	vstr.64	d1, [sp, #16]
	mov	r0, r8
	str	r6, [sp, #8]
	bl	printf(PLT)
	ldr	r3, [r4, #8]
	vmov.f32	s0, s23
	vmov.f32	s1, s22
	blx	r3
	vcmp.f32	s0, s0
	vmrs	APSR_nzcv, FPSCR
	beq	.L18
	vcmp.f32	s1, s1
	vldr.64	d6, .L46
	vmrs	APSR_nzcv, FPSCR
	beq	.L19
.L34:
	vldr.64	d7, .L46
.L22:
	ldr	r1, .L46+76
	movs	r2, #5
	ldr	r0, .L46+80
.LPIC6:
	add	r1, pc
	str	r2, [sp, #8]
	vstr.64	d7, [sp, #16]
.LPIC7:
	add	r0, pc
	vstr.64	d6, [sp]
	bl	printf(PLT)
	ldr	r3, [r4, #12]
	vmov.f64	d0, d9
	vmov.f64	d1, d8
	blx	r3
	vcmp.f64	d0, d0
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d1, d1
	beq	.L23
	vmrs	APSR_nzcv, FPSCR
	beq	.L37
	vmov.f64	d0, d10
	vldr.64	d1, .L46
.L24:
	ldr	r5, .L46+84
	movs	r2, #12
	ldr	r0, .L46+88
	adds	r4, r4, #16
.LPIC8:
	add	r5, pc
	vstr.64	d1, [sp, #16]
	mov	r1, r5
	vstr.64	d0, [sp]
.LPIC9:
	add	r0, pc
	str	r6, [sp, #8]
	bl	printf(PLT)
	mov	r0, r5
	bl	puts(PLT)
	cmp	r4, r7
	beq	.L44
.L25:
	ldr	r3, [r4, #4]
	vmov.f64	d0, d9
	vmov.f64	d1, d8
	ldr	r5, [r4]
	blx	r3
	vcmp.f64	d0, d0
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d1, d1
	bne	.L45
	vmrs	APSR_nzcv, FPSCR
	it	ne
	vmovne.f64	d1, d10
	b	.L17
.L23:
	vmrs	APSR_nzcv, FPSCR
	it	ne
	vmovne.f64	d1, d10
	b	.L24
.L21:
	vmrs	APSR_nzcv, FPSCR
	it	ne
	vmovne.f64	d6, d7
.L19:
	vcvt.f64.f32	d7, s1
	vabs.f64	d5, d7
	vcmp.f64	d5, d5
	vmrs	APSR_nzcv, FPSCR
	it	ne
	vmovne.f64	d7, d5
	b	.L22
.L47:
	.align	3
.L46:
	.word	0
	.word	2146959360
	.word	0
	.word	0
	.word	-817266993
	.word	-1075209831
	.word	-400107883
	.word	1041313291
	.word	-673750438
	.word	1769269016
	.word	858993459
	.word	-1075629261
	.word	-673750438
	.word	-378214632
	.word	.LC1-(.LPIC1+4)
	.word	.LC0-(.LPIC2+4)
	.word	.LC2-(.LPIC3+4)
	.word	.LANCHOR0-(.LPIC4+4)
	.word	.LC0-(.LPIC5+4)
	.word	.LC1-(.LPIC6+4)
	.word	.LC0-(.LPIC7+4)
	.word	.LC1-(.LPIC8+4)
	.word	.LC0-(.LPIC9+4)
.L18:
	vcmp.f32	s1, s1
	vcvt.f64.f32	d6, s0
	vmrs	APSR_nzcv, FPSCR
	vabs.f64	d7, d6
	vcmp.f64	d7, d7
	beq	.L21
	vmrs	APSR_nzcv, FPSCR
	beq	.L34
	vmov.f64	d6, d7
	b	.L34
.L32:
	vmov.f64	d0, d10
	b	.L17
.L37:
	vmov.f64	d0, d10
	b	.L24
.L44:
	add	r9, r9, #16
	cmp	r9, r10
	bne	.L26
	ldr	r4, .L48+24
.LPIC11:
	add	r4, pc
	vldr.64	d8, [r4, #16]
	vldr.64	d10, [r4]
	vldr.64	d11, [r4, #8]
	vldr.64	d12, [r4, #24]
	vmov.f64	d0, d8
	vmov.f64	d2, d10
	vmov.f64	d3, d11
	vmov.f64	d1, d12
	bl	cpow(PLT)
	ldr	r0, .L48+28
	movs	r1, #11
.LPIC13:
	add	r0, pc
	bl	show(PLT)
	vldr.32	s29, [r4, #40]
	vldr.32	s30, [r4, #44]
	vldr.32	s2, [r4, #32]
	vldr.32	s3, [r4, #36]
	vmov.f32	s0, s29
	vmov.f32	s1, s30
	bl	cpowf(PLT)
	vmov.f32	s2, s1
	mov	r0, r5
	movs	r1, #5
	vcvt.f64.f32	d0, s0
	vcvt.f64.f32	d1, s2
	bl	show(PLT)
	vmov.f64	d2, d10
	vmov.f64	d3, d11
	vmov.f64	d0, d8
	vmov.f64	d1, d12
	bl	cpowl(PLT)
	mov	r0, r5
	movs	r1, #11
	bl	show(PLT)
	ldr	r0, .L48+32
	vldr.64	d0, [r4, #48]
	movs	r1, #12
	vldr.64	d1, [r4, #56]
.LPIC21:
	add	r0, pc
	bl	show(PLT)
	mov	r0, r5
	movs	r1, #12
	vldr.64	d0, [r4, #64]
	vldr.64	d1, [r4, #72]
	bl	show(PLT)
	vldr.64	d7, .L48
	vldr.64	d3, .L48+8
	vmov.f64	d1, #2.5e+0
	vldr.64	d2, .L48+16
	vmov.f64	d0, #1.5e+0
	vmul.f64	d3, d7, d3
	vmul.f64	d2, d7, d2
	vmul.f64	d3, d3, d7
	bl	__divdc3(PLT)
	movs	r1, #12
	mov	r0, r5
	bl	show(PLT)
	vldr.32	s1, [r4, #84]
	vldr.32	s0, [r4, #80]
	bl	cabsf(PLT)
	vldr.32	s1, [r4, #92]
	vmov.f32	s18, s0
	vldr.32	s0, [r4, #88]
	bl	cargf(PLT)
	vmov.f32	s1, s30
	vmov.f32	s26, s0
	vmov.f32	s0, s29
	bl	crealf(PLT)
	vmov.f32	s1, s30
	vmov.f32	s28, s0
	vmov.f32	s0, s29
	bl	cimagf(PLT)
	vmov.f32	s15, s0
	vmov.f64	d1, d12
	vmov.f64	d0, d8
	vcvt.f64.f32	d9, s18
	vcvt.f64.f32	d13, s26
	vadd.f32	s16, s28, s15
	bl	cabsl(PLT)
	vmov.f64	d7, d0
	vmov.f64	d0, d10
	vmov.f64	d1, d11
	vcvt.f64.f32	d8, s16
	vmov.f64	d10, d7
	bl	cargl(PLT)
	vmov	r2, r3, d9
	ldr	r0, .L48+36
	vstr.64	d13, [sp]
	vstr.64	d8, [sp, #8]
.LPIC31:
	add	r0, pc
	vadd.f64	d10, d10, d0
	vstr.64	d10, [sp, #16]
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #268
	@ sp needed
	vldm	sp!, {d8-d15}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L11:
	vmrs	APSR_nzcv, FPSCR
	bne	.L28
	vmov.f64	d6, d8
	vmov.f64	d7, d10
	b	.L12
.L41:
	vmov.f64	d0, d9
	vmov.f64	d1, d8
	bl	carg(PLT)
	vmov.f64	d11, d0
	b	.L13
.L43:
	vmov.f64	d0, d9
	vmov.f64	d1, d8
	bl	cimag(PLT)
	b	.L15
.L42:
	vmov.f64	d0, d9
	vmov.f64	d1, d8
	bl	creal(PLT)
	vmov.f64	d12, d0
	b	.L14
.L28:
	vmov.f64	d7, d10
	vmov.f64	d6, d10
	b	.L12
.L49:
	.align	3
.L48:
	.word	-2013235812
	.word	2117592124
	.word	-2013235812
	.word	-29891524
	.word	1711298613
	.word	2119297837
	.word	.LANCHOR1-(.LPIC11+4)
	.word	.LC5-(.LPIC13+4)
	.word	.LC9-(.LPIC21+4)
	.word	.LC13-(.LPIC31+4)
	.size	main, .-main
	.global	all
	.section	.rodata.str1.4
	.align	2
.LC14:
	.ascii	"cexp\000"
	.align	2
.LC15:
	.ascii	"clog\000"
	.align	2
.LC16:
	.ascii	"csqrt\000"
	.align	2
.LC17:
	.ascii	"csin\000"
	.align	2
.LC18:
	.ascii	"ccos\000"
	.align	2
.LC19:
	.ascii	"ctan\000"
	.align	2
.LC20:
	.ascii	"csinh\000"
	.align	2
.LC21:
	.ascii	"ccosh\000"
	.align	2
.LC22:
	.ascii	"ctanh\000"
	.align	2
.LC23:
	.ascii	"casin\000"
	.align	2
.LC24:
	.ascii	"cacos\000"
	.align	2
.LC25:
	.ascii	"catan\000"
	.align	2
.LC26:
	.ascii	"casinh\000"
	.align	2
.LC27:
	.ascii	"cacosh\000"
	.align	2
.LC28:
	.ascii	"catanh\000"
	.align	2
.LC29:
	.ascii	"conj\000"
	.align	2
.LC30:
	.ascii	"cproj\000"
	.section	.rodata
	.align	3
	.set	.LANCHOR1,. + 0
.LC3:
	.word	0
	.word	-1075838976
	.word	0
	.word	1072693248
.LC4:
	.word	0
	.word	1073217536
	.word	0
	.word	1074003968
.LC6:
	.word	-1090519040
	.word	1065353216
.LC7:
	.word	1069547520
	.word	1075838976
.LC8:
	.word	1717986918
	.word	-1071815066
	.word	0
	.word	1074987008
.LC10:
	.word	-1279840209
	.word	-2118465113
	.word	-767904126
	.word	28316311
.LC11:
	.word	1077936128
	.word	1082130432
.LC12:
	.word	0
	.word	1065353216
	.section	.data.rel,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	all, %object
	.size	all, 272
all:
	.word	.LC14
	.word	cexp
	.word	cexpf
	.word	cexpl
	.word	.LC15
	.word	clog
	.word	clogf
	.word	clogl
	.word	.LC16
	.word	csqrt
	.word	csqrtf
	.word	csqrtl
	.word	.LC17
	.word	csin
	.word	csinf
	.word	csinl
	.word	.LC18
	.word	ccos
	.word	ccosf
	.word	ccosl
	.word	.LC19
	.word	ctan
	.word	ctanf
	.word	ctanl
	.word	.LC20
	.word	csinh
	.word	csinhf
	.word	csinhl
	.word	.LC21
	.word	ccosh
	.word	ccoshf
	.word	ccoshl
	.word	.LC22
	.word	ctanh
	.word	ctanhf
	.word	ctanhl
	.word	.LC23
	.word	casin
	.word	casinf
	.word	casinl
	.word	.LC24
	.word	cacos
	.word	cacosf
	.word	cacosl
	.word	.LC25
	.word	catan
	.word	catanf
	.word	catanl
	.word	.LC26
	.word	casinh
	.word	casinhf
	.word	casinhl
	.word	.LC27
	.word	cacosh
	.word	cacoshf
	.word	cacoshl
	.word	.LC28
	.word	catanh
	.word	catanhf
	.word	catanhl
	.word	.LC29
	.word	conj
	.word	conjf
	.word	conjl
	.word	.LC30
	.word	cproj
	.word	cprojf
	.word	cprojl
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
