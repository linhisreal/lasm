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
	.file	"maths.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"sin\000"
	.align	2
.LC1:
	.ascii	" nan\000"
	.align	2
.LC2:
	.ascii	" %.14g\000"
	.align	2
.LC3:
	.ascii	" |\000"
	.align	2
.LC4:
	.ascii	" %.5g\000"
	.align	2
.LC5:
	.ascii	"\000"
	.align	2
.LC6:
	.ascii	"cos\000"
	.align	2
.LC7:
	.ascii	"tan\000"
	.align	2
.LC8:
	.ascii	"asin\000"
	.align	2
.LC9:
	.ascii	"acos\000"
	.align	2
.LC10:
	.ascii	"atan\000"
	.align	2
.LC11:
	.ascii	"sinh\000"
	.align	2
.LC12:
	.ascii	"cosh\000"
	.align	2
.LC13:
	.ascii	"tanh\000"
	.align	2
.LC14:
	.ascii	"asinh\000"
	.align	2
.LC15:
	.ascii	"acosh\000"
	.align	2
.LC16:
	.ascii	"atanh\000"
	.align	2
.LC17:
	.ascii	"exp\000"
	.align	2
.LC18:
	.ascii	"exp2\000"
	.align	2
.LC19:
	.ascii	"expm1\000"
	.align	2
.LC20:
	.ascii	"log\000"
	.align	2
.LC21:
	.ascii	"log2\000"
	.align	2
.LC22:
	.ascii	"log10\000"
	.align	2
.LC23:
	.ascii	"log1p\000"
	.align	2
.LC24:
	.ascii	"cbrt\000"
	.align	2
.LC25:
	.ascii	"sqrt\000"
	.align	2
.LC26:
	.ascii	"fabs\000"
	.align	2
.LC27:
	.ascii	"floor\000"
	.align	2
.LC28:
	.ascii	"ceil\000"
	.align	2
.LC29:
	.ascii	"trunc\000"
	.align	2
.LC30:
	.ascii	"round\000"
	.align	2
.LC31:
	.ascii	"rint\000"
	.align	2
.LC32:
	.ascii	"nearbyint\000"
	.align	2
.LC33:
	.ascii	"logb\000"
	.align	2
.LC34:
	.ascii	"pow\000"
	.align	2
.LC35:
	.ascii	"atan2\000"
	.align	2
.LC36:
	.ascii	"hypot\000"
	.align	2
.LC37:
	.ascii	"fmod\000"
	.align	2
.LC38:
	.ascii	"remainder\000"
	.align	2
.LC39:
	.ascii	"copysign\000"
	.align	2
.LC40:
	.ascii	"fmin\000"
	.align	2
.LC41:
	.ascii	"fmax\000"
	.align	2
.LC42:
	.ascii	"fdim\000"
	.align	2
.LC43:
	.ascii	"nextafter\000"
	.align	2
.LC44:
	.ascii	"%g %d %g %d\012\000"
	.align	2
.LC45:
	.ascii	"%g %g %.14g %.14g\012\000"
	.align	2
.LC46:
	.ascii	"%ld %lld %ld %.17g\012\000"
	.align	2
.LC47:
	.ascii	"%Lg %Lg %Lg %Lg %Lg %Lg\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r0, .L462
	ldr	r5, .L462+4
	ldr	r9, .L462+8
.LPIC0:
	add	r0, pc
	ldr	r7, .L462+12
.LPIC1:
	add	r5, pc
	vpush.64	{d8, d9, d10, d11}
	sub	sp, sp, #92
.LPIC3:
	add	r9, pc
.LPIC2:
	add	r7, pc
	mov	r8, r5
	add	r4, r5, #144
	mov	r6, r5
	bl	printf(PLT)
	b	.L4
.L317:
	bl	printf(PLT)
	cmp	r6, r4
	beq	.L316
.L4:
	vldmia.64	r6!, {d0}
	bl	sin(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r7
	vmrs	APSR_nzcv, FPSCR
	bne	.L317
	mov	r0, r9
	bl	printf(PLT)
	cmp	r6, r4
	bne	.L4
.L316:
	ldr	r0, .L462+16
	add	r6, r5, #72
	ldr	r10, .L462+20
	mov	r7, r5
	ldr	r9, .L462+24
.LPIC4:
	add	r0, pc
.LPIC6:
	add	r10, pc
	bl	printf(PLT)
.LPIC5:
	add	r9, pc
	b	.L7
.L319:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L318
.L7:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	sinf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L319
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L7
.L318:
	ldr	r0, .L462+28
	mov	r7, r5
	ldr	r10, .L462+32
.LPIC7:
	add	r0, pc
	ldr	r9, .L462+36
	bl	puts(PLT)
	ldr	r0, .L462+40
.LPIC10:
	add	r10, pc
.LPIC9:
	add	r9, pc
.LPIC8:
	add	r0, pc
	bl	printf(PLT)
	b	.L10
.L321:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L320
.L10:
	vldmia.64	r7!, {d0}
	bl	cos(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L321
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L10
.L320:
	ldr	r0, .L462+44
	mov	r7, r5
	ldr	r10, .L462+48
	ldr	r9, .L462+52
.LPIC11:
	add	r0, pc
.LPIC13:
	add	r10, pc
	bl	printf(PLT)
.LPIC12:
	add	r9, pc
	b	.L13
.L323:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L322
.L13:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	cosf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L323
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L13
.L322:
	ldr	r0, .L462+56
	mov	r7, r5
	ldr	r10, .L462+60
.LPIC14:
	add	r0, pc
	ldr	r9, .L462+64
	bl	puts(PLT)
	ldr	r0, .L462+68
.LPIC17:
	add	r10, pc
.LPIC16:
	add	r9, pc
.LPIC15:
	add	r0, pc
	bl	printf(PLT)
	b	.L16
.L325:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L324
.L16:
	vldmia.64	r7!, {d0}
	bl	tan(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L325
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L16
.L324:
	ldr	r0, .L462+72
	mov	r7, r5
	ldr	r10, .L462+76
	ldr	r9, .L462+80
.LPIC18:
	add	r0, pc
.LPIC20:
	add	r10, pc
	bl	printf(PLT)
.LPIC19:
	add	r9, pc
	b	.L19
.L327:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L326
.L19:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	tanf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L327
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L19
.L326:
	ldr	r0, .L462+84
	mov	r7, r5
	ldr	r10, .L462+88
.LPIC21:
	add	r0, pc
	ldr	r9, .L462+92
	bl	puts(PLT)
	ldr	r0, .L462+96
.LPIC24:
	add	r10, pc
.LPIC23:
	add	r9, pc
.LPIC22:
	add	r0, pc
	bl	printf(PLT)
	b	.L22
.L329:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L328
.L22:
	vldmia.64	r7!, {d0}
	bl	asin(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L329
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L22
.L328:
	ldr	r0, .L462+100
	mov	r7, r5
	ldr	r10, .L462+104
	ldr	r9, .L462+108
.LPIC25:
	add	r0, pc
.LPIC27:
	add	r10, pc
	bl	printf(PLT)
.LPIC26:
	add	r9, pc
	b	.L25
.L331:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L330
.L25:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	asinf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L331
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L25
.L330:
	ldr	r0, .L462+112
	mov	r7, r5
	ldr	r10, .L462+116
.LPIC28:
	add	r0, pc
	ldr	r9, .L462+120
	bl	puts(PLT)
	ldr	r0, .L462+124
.LPIC31:
	add	r10, pc
.LPIC30:
	add	r9, pc
.LPIC29:
	add	r0, pc
	bl	printf(PLT)
	b	.L28
.L333:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L332
.L28:
	vldmia.64	r7!, {d0}
	bl	acos(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L333
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L28
.L332:
	ldr	r0, .L462+128
	mov	r7, r5
	ldr	r10, .L462+132
	ldr	r9, .L462+136
.LPIC32:
	add	r0, pc
.LPIC34:
	add	r10, pc
	bl	printf(PLT)
.LPIC33:
	add	r9, pc
	b	.L31
.L335:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L334
.L31:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	acosf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L335
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L31
.L334:
	ldr	r0, .L462+140
	mov	r7, r5
	ldr	r10, .L462+144
.LPIC35:
	add	r0, pc
	ldr	r9, .L462+148
	bl	puts(PLT)
	ldr	r0, .L462+152
.LPIC38:
	add	r10, pc
.LPIC37:
	add	r9, pc
.LPIC36:
	add	r0, pc
	bl	printf(PLT)
	b	.L34
.L337:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L336
.L34:
	vldmia.64	r7!, {d0}
	bl	atan(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L337
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L34
.L336:
	ldr	r0, .L462+156
	mov	r7, r5
	ldr	r10, .L462+160
	ldr	r9, .L462+164
.LPIC39:
	add	r0, pc
.LPIC41:
	add	r10, pc
	bl	printf(PLT)
.LPIC40:
	add	r9, pc
	b	.L37
.L339:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L338
.L37:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	atanf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L339
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L37
.L338:
	ldr	r0, .L462+168
	mov	r7, r5
	ldr	r10, .L462+172
.LPIC42:
	add	r0, pc
	ldr	r9, .L462+176
	bl	puts(PLT)
	ldr	r0, .L462+180
.LPIC45:
	add	r10, pc
.LPIC44:
	add	r9, pc
.LPIC43:
	add	r0, pc
	bl	printf(PLT)
	b	.L40
.L341:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L340
.L40:
	vldmia.64	r7!, {d0}
	bl	sinh(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L341
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L40
.L340:
	ldr	r0, .L462+184
	mov	r7, r5
	ldr	r10, .L462+188
	ldr	r9, .L462+192
.LPIC46:
	add	r0, pc
.LPIC48:
	add	r10, pc
	bl	printf(PLT)
.LPIC47:
	add	r9, pc
	b	.L43
.L343:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L342
.L43:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	sinhf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L343
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L43
.L342:
	ldr	r0, .L462+196
	mov	r7, r5
	ldr	r10, .L462+200
.LPIC49:
	add	r0, pc
	ldr	r9, .L462+204
	bl	puts(PLT)
	ldr	r0, .L462+208
.LPIC52:
	add	r10, pc
.LPIC51:
	add	r9, pc
.LPIC50:
	add	r0, pc
	bl	printf(PLT)
	b	.L46
.L345:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L344
.L46:
	vldmia.64	r7!, {d0}
	bl	cosh(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L345
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L46
.L344:
	ldr	r0, .L462+212
	mov	r7, r5
	ldr	r10, .L462+216
	ldr	r9, .L462+220
.LPIC53:
	add	r0, pc
.LPIC55:
	add	r10, pc
	bl	printf(PLT)
.LPIC54:
	add	r9, pc
	b	.L49
.L347:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L346
.L49:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	coshf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L347
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L49
.L346:
	ldr	r0, .L462+224
	mov	r7, r5
	ldr	r10, .L462+228
.LPIC56:
	add	r0, pc
	ldr	r9, .L462+232
	bl	puts(PLT)
	ldr	r0, .L462+236
.LPIC59:
	add	r10, pc
.LPIC58:
	add	r9, pc
.LPIC57:
	add	r0, pc
	bl	printf(PLT)
	b	.L52
.L349:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L348
.L52:
	vldmia.64	r7!, {d0}
	bl	tanh(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L349
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L52
.L348:
	ldr	r0, .L462+240
	mov	r7, r5
	ldr	r10, .L462+244
	ldr	r9, .L462+248
.LPIC60:
	add	r0, pc
.LPIC62:
	add	r10, pc
	bl	printf(PLT)
.LPIC61:
	add	r9, pc
	b	.L55
.L351:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L350
.L55:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	tanhf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L351
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L55
.L350:
	ldr	r0, .L462+252
	mov	r7, r5
	ldr	r10, .L462+256
.LPIC63:
	add	r0, pc
	ldr	r9, .L462+260
	bl	puts(PLT)
	ldr	r0, .L462+264
.LPIC66:
	add	r10, pc
.LPIC65:
	add	r9, pc
.LPIC64:
	add	r0, pc
	bl	printf(PLT)
	b	.L58
.L353:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L352
.L58:
	vldmia.64	r7!, {d0}
	bl	asinh(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L353
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L58
.L352:
	ldr	r0, .L462+268
	mov	r7, r5
	ldr	r10, .L462+272
	ldr	r9, .L462+276
.LPIC67:
	add	r0, pc
.LPIC69:
	add	r10, pc
	bl	printf(PLT)
.LPIC68:
	add	r9, pc
	b	.L61
.L355:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L354
.L61:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	asinhf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L355
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L61
.L354:
	ldr	r0, .L462+280
	mov	r7, r5
	ldr	r10, .L462+284
.LPIC70:
	add	r0, pc
	ldr	r9, .L462+288
	bl	puts(PLT)
	ldr	r0, .L462+292
.LPIC73:
	add	r10, pc
.LPIC72:
	add	r9, pc
.LPIC71:
	add	r0, pc
	bl	printf(PLT)
	b	.L64
.L357:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L356
.L64:
	vldmia.64	r7!, {d0}
	bl	acosh(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L357
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L64
.L356:
	ldr	r0, .L462+296
	mov	r7, r5
	ldr	r10, .L462+300
	ldr	r9, .L462+304
.LPIC74:
	add	r0, pc
.LPIC76:
	add	r10, pc
	bl	printf(PLT)
.LPIC75:
	add	r9, pc
	b	.L67
.L359:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L358
.L67:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	acoshf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L359
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L67
.L358:
	ldr	r0, .L462+308
	mov	r7, r5
	ldr	r10, .L462+312
.LPIC77:
	add	r0, pc
	ldr	r9, .L462+316
	bl	puts(PLT)
	ldr	r0, .L462+320
.LPIC80:
	add	r10, pc
.LPIC79:
	add	r9, pc
.LPIC78:
	add	r0, pc
	bl	printf(PLT)
	b	.L70
.L361:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L360
.L70:
	vldmia.64	r7!, {d0}
	bl	atanh(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L361
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L70
.L360:
	ldr	r0, .L462+324
	mov	r7, r5
	ldr	r10, .L462+328
	ldr	r9, .L462+332
.LPIC81:
	add	r0, pc
.LPIC83:
	add	r10, pc
	bl	printf(PLT)
.LPIC82:
	add	r9, pc
	b	.L73
.L363:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L362
.L73:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	atanhf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L363
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L73
.L362:
	ldr	r0, .L462+336
	mov	r7, r5
	ldr	r10, .L462+340
.LPIC84:
	add	r0, pc
	ldr	r9, .L462+344
	bl	puts(PLT)
	ldr	r0, .L462+348
.LPIC87:
	add	r10, pc
.LPIC86:
	add	r9, pc
.LPIC85:
	add	r0, pc
	bl	printf(PLT)
	b	.L76
.L365:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L364
.L76:
	vldmia.64	r7!, {d0}
	bl	exp(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L365
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L76
.L364:
	ldr	r0, .L462+352
	mov	r7, r5
	ldr	r10, .L462+356
	ldr	r9, .L462+360
.LPIC88:
	add	r0, pc
.LPIC90:
	add	r10, pc
	bl	printf(PLT)
.LPIC89:
	add	r9, pc
	b	.L79
.L367:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L366
.L79:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	expf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L367
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L79
.L366:
	ldr	r0, .L462+364
	mov	r7, r5
	ldr	r10, .L462+368
.LPIC91:
	add	r0, pc
	ldr	r9, .L462+372
	bl	puts(PLT)
	ldr	r0, .L462+376
.LPIC94:
	add	r10, pc
.LPIC93:
	add	r9, pc
.LPIC92:
	add	r0, pc
	bl	printf(PLT)
	b	.L82
.L369:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L368
.L82:
	vldmia.64	r7!, {d0}
	bl	exp2(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L369
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L82
.L368:
	ldr	r0, .L462+380
	mov	r7, r5
	ldr	r10, .L462+384
	ldr	r9, .L462+388
.LPIC95:
	add	r0, pc
.LPIC97:
	add	r10, pc
	bl	printf(PLT)
.LPIC96:
	add	r9, pc
	b	.L85
.L371:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L370
.L85:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	exp2f(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L371
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L85
.L370:
	ldr	r0, .L462+392
	mov	r7, r5
	ldr	r10, .L462+396
.LPIC98:
	add	r0, pc
	ldr	r9, .L462+400
	bl	puts(PLT)
	ldr	r0, .L462+404
.LPIC101:
	add	r10, pc
.LPIC100:
	add	r9, pc
.LPIC99:
	add	r0, pc
	bl	printf(PLT)
	b	.L88
.L373:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L372
.L88:
	vldmia.64	r7!, {d0}
	bl	expm1(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L373
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L88
.L372:
	ldr	r0, .L462+408
	mov	r7, r5
	ldr	r10, .L462+412
	ldr	r9, .L462+416
.LPIC102:
	add	r0, pc
.LPIC104:
	add	r10, pc
	bl	printf(PLT)
.LPIC103:
	add	r9, pc
	b	.L91
.L375:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L374
.L91:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	expm1f(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L375
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L91
.L374:
	ldr	r0, .L462+420
	mov	r7, r5
	ldr	r10, .L462+424
.LPIC105:
	add	r0, pc
	ldr	r9, .L462+428
	bl	puts(PLT)
	ldr	r0, .L462+432
.LPIC108:
	add	r10, pc
.LPIC107:
	add	r9, pc
.LPIC106:
	add	r0, pc
	bl	printf(PLT)
	b	.L94
.L377:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L376
.L94:
	vldmia.64	r7!, {d0}
	bl	log(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L377
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L94
.L376:
	ldr	r0, .L462+436
	mov	r7, r5
	ldr	r10, .L462+440
	ldr	r9, .L462+444
.LPIC109:
	add	r0, pc
.LPIC111:
	add	r10, pc
	bl	printf(PLT)
.LPIC110:
	add	r9, pc
	b	.L97
.L379:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L378
.L97:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	logf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L379
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L97
.L378:
	ldr	r0, .L462+448
	mov	r7, r5
	ldr	r10, .L462+452
.LPIC112:
	add	r0, pc
	ldr	r9, .L462+456
	bl	puts(PLT)
	ldr	r0, .L462+460
.LPIC115:
	add	r10, pc
.LPIC114:
	add	r9, pc
.LPIC113:
	add	r0, pc
	bl	printf(PLT)
	b	.L100
.L381:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L380
.L100:
	vldmia.64	r7!, {d0}
	bl	log2(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L381
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L100
.L380:
	ldr	r0, .L462+464
	mov	r7, r5
	ldr	r10, .L462+468
	ldr	r9, .L462+472
.LPIC116:
	add	r0, pc
.LPIC118:
	add	r10, pc
	bl	printf(PLT)
.LPIC117:
	add	r9, pc
	b	.L103
.L383:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L382
.L103:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	log2f(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L383
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L103
.L382:
	ldr	r0, .L462+476
	mov	r7, r5
	ldr	r10, .L462+480
.LPIC119:
	add	r0, pc
	ldr	r9, .L462+484
	bl	puts(PLT)
	ldr	r0, .L462+488
.LPIC122:
	add	r10, pc
.LPIC121:
	add	r9, pc
.LPIC120:
	add	r0, pc
	bl	printf(PLT)
	b	.L106
.L385:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L384
.L106:
	vldmia.64	r7!, {d0}
	bl	log10(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L385
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L106
.L384:
	ldr	r0, .L462+492
	mov	r7, r5
	ldr	r10, .L462+496
	ldr	r9, .L462+500
.LPIC123:
	add	r0, pc
.LPIC125:
	add	r10, pc
	bl	printf(PLT)
.LPIC124:
	add	r9, pc
	b	.L109
.L387:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L386
.L109:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	log10f(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L387
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L109
.L386:
	ldr	r0, .L462+504
	mov	r7, r5
	ldr	r10, .L462+508
.LPIC126:
	add	r0, pc
	ldr	r9, .L462+512
	bl	puts(PLT)
	ldr	r0, .L462+516
.LPIC129:
	add	r10, pc
.LPIC128:
	add	r9, pc
.LPIC127:
	add	r0, pc
	bl	printf(PLT)
	b	.L112
.L389:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L388
.L112:
	vldmia.64	r7!, {d0}
	bl	log1p(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L389
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L112
.L388:
	ldr	r0, .L462+520
	mov	r7, r5
	ldr	r10, .L462+524
	ldr	r9, .L462+528
.LPIC130:
	add	r0, pc
.LPIC132:
	add	r10, pc
	bl	printf(PLT)
.LPIC131:
	add	r9, pc
	b	.L115
.L391:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L390
.L115:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	log1pf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L391
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L115
.L390:
	ldr	r0, .L462+532
	mov	r7, r5
	ldr	r10, .L462+536
.LPIC133:
	add	r0, pc
	ldr	r9, .L462+540
	bl	puts(PLT)
	ldr	r0, .L462+544
.LPIC136:
	add	r10, pc
.LPIC135:
	add	r9, pc
.LPIC134:
	add	r0, pc
	bl	printf(PLT)
	b	.L118
.L393:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L392
.L118:
	vldmia.64	r7!, {d0}
	bl	cbrt(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L393
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L118
.L392:
	ldr	r0, .L462+548
	mov	r7, r5
	ldr	r10, .L462+552
	ldr	r9, .L462+556
.LPIC137:
	add	r0, pc
.LPIC139:
	add	r10, pc
	bl	printf(PLT)
.LPIC138:
	add	r9, pc
	b	.L121
.L395:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L394
.L121:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	cbrtf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L395
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L121
.L394:
	ldr	r0, .L462+560
	mov	r7, r5
	ldr	r10, .L462+564
.LPIC140:
	add	r0, pc
	ldr	r9, .L462+568
	bl	puts(PLT)
	ldr	r0, .L462+572
.LPIC143:
	add	r10, pc
.LPIC142:
	add	r9, pc
.LPIC141:
	add	r0, pc
	bl	printf(PLT)
	b	.L124
.L397:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L396
.L124:
	vldmia.64	r7!, {d0}
	bl	sqrt(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L397
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L124
.L396:
	ldr	r0, .L462+576
	mov	r7, r5
	ldr	r10, .L462+580
	ldr	r9, .L462+584
.LPIC144:
	add	r0, pc
.LPIC146:
	add	r10, pc
	bl	printf(PLT)
.LPIC145:
	add	r9, pc
	b	.L127
.L399:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L398
.L127:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	sqrtf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L399
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L127
.L398:
	ldr	r0, .L462+588
	mov	r7, r5
	ldr	r10, .L462+592
.LPIC147:
	add	r0, pc
	ldr	r9, .L462+596
	bl	puts(PLT)
	ldr	r0, .L462+600
.LPIC150:
	add	r10, pc
.LPIC149:
	add	r9, pc
.LPIC148:
	add	r0, pc
	bl	printf(PLT)
	b	.L130
.L401:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L400
.L130:
	vldmia.64	r7!, {d0}
	bl	fabs(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L401
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L130
.L400:
	ldr	r0, .L462+604
	mov	r7, r5
	ldr	r10, .L462+608
	ldr	r9, .L462+612
.LPIC151:
	add	r0, pc
.LPIC153:
	add	r10, pc
	bl	printf(PLT)
.LPIC152:
	add	r9, pc
	b	.L133
.L403:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L402
.L133:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	fabsf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L403
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L133
.L402:
	ldr	r0, .L462+616
	mov	r7, r5
	ldr	r10, .L462+620
.LPIC154:
	add	r0, pc
	ldr	r9, .L462+624
	bl	puts(PLT)
	ldr	r0, .L462+628
.LPIC157:
	add	r10, pc
.LPIC156:
	add	r9, pc
.LPIC155:
	add	r0, pc
	bl	printf(PLT)
	b	.L136
.L463:
	.align	2
.L462:
	.word	.LC0-(.LPIC0+4)
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LC2-(.LPIC3+4)
	.word	.LC1-(.LPIC2+4)
	.word	.LC3-(.LPIC4+4)
	.word	.LC4-(.LPIC6+4)
	.word	.LC1-(.LPIC5+4)
	.word	.LC5-(.LPIC7+4)
	.word	.LC2-(.LPIC10+4)
	.word	.LC1-(.LPIC9+4)
	.word	.LC6-(.LPIC8+4)
	.word	.LC3-(.LPIC11+4)
	.word	.LC4-(.LPIC13+4)
	.word	.LC1-(.LPIC12+4)
	.word	.LC5-(.LPIC14+4)
	.word	.LC2-(.LPIC17+4)
	.word	.LC1-(.LPIC16+4)
	.word	.LC7-(.LPIC15+4)
	.word	.LC3-(.LPIC18+4)
	.word	.LC4-(.LPIC20+4)
	.word	.LC1-(.LPIC19+4)
	.word	.LC5-(.LPIC21+4)
	.word	.LC2-(.LPIC24+4)
	.word	.LC1-(.LPIC23+4)
	.word	.LC8-(.LPIC22+4)
	.word	.LC3-(.LPIC25+4)
	.word	.LC4-(.LPIC27+4)
	.word	.LC1-(.LPIC26+4)
	.word	.LC5-(.LPIC28+4)
	.word	.LC2-(.LPIC31+4)
	.word	.LC1-(.LPIC30+4)
	.word	.LC9-(.LPIC29+4)
	.word	.LC3-(.LPIC32+4)
	.word	.LC4-(.LPIC34+4)
	.word	.LC1-(.LPIC33+4)
	.word	.LC5-(.LPIC35+4)
	.word	.LC2-(.LPIC38+4)
	.word	.LC1-(.LPIC37+4)
	.word	.LC10-(.LPIC36+4)
	.word	.LC3-(.LPIC39+4)
	.word	.LC4-(.LPIC41+4)
	.word	.LC1-(.LPIC40+4)
	.word	.LC5-(.LPIC42+4)
	.word	.LC2-(.LPIC45+4)
	.word	.LC1-(.LPIC44+4)
	.word	.LC11-(.LPIC43+4)
	.word	.LC3-(.LPIC46+4)
	.word	.LC4-(.LPIC48+4)
	.word	.LC1-(.LPIC47+4)
	.word	.LC5-(.LPIC49+4)
	.word	.LC2-(.LPIC52+4)
	.word	.LC1-(.LPIC51+4)
	.word	.LC12-(.LPIC50+4)
	.word	.LC3-(.LPIC53+4)
	.word	.LC4-(.LPIC55+4)
	.word	.LC1-(.LPIC54+4)
	.word	.LC5-(.LPIC56+4)
	.word	.LC2-(.LPIC59+4)
	.word	.LC1-(.LPIC58+4)
	.word	.LC13-(.LPIC57+4)
	.word	.LC3-(.LPIC60+4)
	.word	.LC4-(.LPIC62+4)
	.word	.LC1-(.LPIC61+4)
	.word	.LC5-(.LPIC63+4)
	.word	.LC2-(.LPIC66+4)
	.word	.LC1-(.LPIC65+4)
	.word	.LC14-(.LPIC64+4)
	.word	.LC3-(.LPIC67+4)
	.word	.LC4-(.LPIC69+4)
	.word	.LC1-(.LPIC68+4)
	.word	.LC5-(.LPIC70+4)
	.word	.LC2-(.LPIC73+4)
	.word	.LC1-(.LPIC72+4)
	.word	.LC15-(.LPIC71+4)
	.word	.LC3-(.LPIC74+4)
	.word	.LC4-(.LPIC76+4)
	.word	.LC1-(.LPIC75+4)
	.word	.LC5-(.LPIC77+4)
	.word	.LC2-(.LPIC80+4)
	.word	.LC1-(.LPIC79+4)
	.word	.LC16-(.LPIC78+4)
	.word	.LC3-(.LPIC81+4)
	.word	.LC4-(.LPIC83+4)
	.word	.LC1-(.LPIC82+4)
	.word	.LC5-(.LPIC84+4)
	.word	.LC2-(.LPIC87+4)
	.word	.LC1-(.LPIC86+4)
	.word	.LC17-(.LPIC85+4)
	.word	.LC3-(.LPIC88+4)
	.word	.LC4-(.LPIC90+4)
	.word	.LC1-(.LPIC89+4)
	.word	.LC5-(.LPIC91+4)
	.word	.LC2-(.LPIC94+4)
	.word	.LC1-(.LPIC93+4)
	.word	.LC18-(.LPIC92+4)
	.word	.LC3-(.LPIC95+4)
	.word	.LC4-(.LPIC97+4)
	.word	.LC1-(.LPIC96+4)
	.word	.LC5-(.LPIC98+4)
	.word	.LC2-(.LPIC101+4)
	.word	.LC1-(.LPIC100+4)
	.word	.LC19-(.LPIC99+4)
	.word	.LC3-(.LPIC102+4)
	.word	.LC4-(.LPIC104+4)
	.word	.LC1-(.LPIC103+4)
	.word	.LC5-(.LPIC105+4)
	.word	.LC2-(.LPIC108+4)
	.word	.LC1-(.LPIC107+4)
	.word	.LC20-(.LPIC106+4)
	.word	.LC3-(.LPIC109+4)
	.word	.LC4-(.LPIC111+4)
	.word	.LC1-(.LPIC110+4)
	.word	.LC5-(.LPIC112+4)
	.word	.LC2-(.LPIC115+4)
	.word	.LC1-(.LPIC114+4)
	.word	.LC21-(.LPIC113+4)
	.word	.LC3-(.LPIC116+4)
	.word	.LC4-(.LPIC118+4)
	.word	.LC1-(.LPIC117+4)
	.word	.LC5-(.LPIC119+4)
	.word	.LC2-(.LPIC122+4)
	.word	.LC1-(.LPIC121+4)
	.word	.LC22-(.LPIC120+4)
	.word	.LC3-(.LPIC123+4)
	.word	.LC4-(.LPIC125+4)
	.word	.LC1-(.LPIC124+4)
	.word	.LC5-(.LPIC126+4)
	.word	.LC2-(.LPIC129+4)
	.word	.LC1-(.LPIC128+4)
	.word	.LC23-(.LPIC127+4)
	.word	.LC3-(.LPIC130+4)
	.word	.LC4-(.LPIC132+4)
	.word	.LC1-(.LPIC131+4)
	.word	.LC5-(.LPIC133+4)
	.word	.LC2-(.LPIC136+4)
	.word	.LC1-(.LPIC135+4)
	.word	.LC24-(.LPIC134+4)
	.word	.LC3-(.LPIC137+4)
	.word	.LC4-(.LPIC139+4)
	.word	.LC1-(.LPIC138+4)
	.word	.LC5-(.LPIC140+4)
	.word	.LC2-(.LPIC143+4)
	.word	.LC1-(.LPIC142+4)
	.word	.LC25-(.LPIC141+4)
	.word	.LC3-(.LPIC144+4)
	.word	.LC4-(.LPIC146+4)
	.word	.LC1-(.LPIC145+4)
	.word	.LC5-(.LPIC147+4)
	.word	.LC2-(.LPIC150+4)
	.word	.LC1-(.LPIC149+4)
	.word	.LC26-(.LPIC148+4)
	.word	.LC3-(.LPIC151+4)
	.word	.LC4-(.LPIC153+4)
	.word	.LC1-(.LPIC152+4)
	.word	.LC5-(.LPIC154+4)
	.word	.LC2-(.LPIC157+4)
	.word	.LC1-(.LPIC156+4)
	.word	.LC27-(.LPIC155+4)
.L405:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L404
.L136:
	vldmia.64	r7!, {d0}
	bl	floor(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L405
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L136
.L404:
	ldr	r0, .L464+8
	mov	r7, r5
	ldr	r10, .L464+12
	ldr	r9, .L464+16
.LPIC158:
	add	r0, pc
.LPIC160:
	add	r10, pc
	bl	printf(PLT)
.LPIC159:
	add	r9, pc
	b	.L139
.L407:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L406
.L139:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	floorf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L407
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L139
.L406:
	ldr	r0, .L464+20
	mov	r7, r5
	ldr	r10, .L464+24
.LPIC161:
	add	r0, pc
	ldr	r9, .L464+28
	bl	puts(PLT)
	ldr	r0, .L464+32
.LPIC164:
	add	r10, pc
.LPIC163:
	add	r9, pc
.LPIC162:
	add	r0, pc
	bl	printf(PLT)
	b	.L142
.L409:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L408
.L142:
	vldmia.64	r7!, {d0}
	bl	ceil(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L409
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L142
.L408:
	ldr	r0, .L464+36
	mov	r7, r5
	ldr	r10, .L464+40
	ldr	r9, .L464+44
.LPIC165:
	add	r0, pc
.LPIC167:
	add	r10, pc
	bl	printf(PLT)
.LPIC166:
	add	r9, pc
	b	.L145
.L411:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L410
.L145:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	ceilf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L411
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L145
.L410:
	ldr	r0, .L464+48
	mov	r7, r5
	ldr	r10, .L464+52
.LPIC168:
	add	r0, pc
	ldr	r9, .L464+56
	bl	puts(PLT)
	ldr	r0, .L464+60
.LPIC171:
	add	r10, pc
.LPIC170:
	add	r9, pc
.LPIC169:
	add	r0, pc
	bl	printf(PLT)
	b	.L148
.L413:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L412
.L148:
	vldmia.64	r7!, {d0}
	bl	trunc(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L413
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L148
.L412:
	ldr	r0, .L464+64
	mov	r7, r5
	ldr	r10, .L464+68
	ldr	r9, .L464+72
.LPIC172:
	add	r0, pc
.LPIC174:
	add	r10, pc
	bl	printf(PLT)
.LPIC173:
	add	r9, pc
	b	.L151
.L415:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L414
.L151:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	truncf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L415
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L151
.L414:
	ldr	r0, .L464+76
	mov	r7, r5
	ldr	r10, .L464+80
.LPIC175:
	add	r0, pc
	ldr	r9, .L464+84
	bl	puts(PLT)
	ldr	r0, .L464+88
.LPIC178:
	add	r10, pc
.LPIC177:
	add	r9, pc
.LPIC176:
	add	r0, pc
	bl	printf(PLT)
	b	.L154
.L417:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L416
.L154:
	vldmia.64	r7!, {d0}
	bl	round(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L417
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L154
.L416:
	ldr	r0, .L464+92
	mov	r7, r5
	ldr	r10, .L464+96
	ldr	r9, .L464+100
.LPIC179:
	add	r0, pc
.LPIC181:
	add	r10, pc
	bl	printf(PLT)
.LPIC180:
	add	r9, pc
	b	.L157
.L419:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L418
.L157:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	roundf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L419
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L157
.L418:
	ldr	r0, .L464+104
	mov	r7, r5
	ldr	r10, .L464+108
.LPIC182:
	add	r0, pc
	ldr	r9, .L464+112
	bl	puts(PLT)
	ldr	r0, .L464+116
.LPIC185:
	add	r10, pc
.LPIC184:
	add	r9, pc
.LPIC183:
	add	r0, pc
	bl	printf(PLT)
	b	.L160
.L421:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L420
.L160:
	vldmia.64	r7!, {d0}
	bl	rint(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L421
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L160
.L420:
	ldr	r0, .L464+120
	mov	r7, r5
	ldr	r10, .L464+124
	ldr	r9, .L464+128
.LPIC186:
	add	r0, pc
.LPIC188:
	add	r10, pc
	bl	printf(PLT)
.LPIC187:
	add	r9, pc
	b	.L163
.L423:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L422
.L163:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	rintf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L423
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L163
.L422:
	ldr	r0, .L464+132
	mov	r7, r5
	ldr	r10, .L464+136
.LPIC189:
	add	r0, pc
	ldr	r9, .L464+140
	bl	puts(PLT)
	ldr	r0, .L464+144
.LPIC192:
	add	r10, pc
.LPIC191:
	add	r9, pc
.LPIC190:
	add	r0, pc
	bl	printf(PLT)
	b	.L166
.L425:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L424
.L166:
	vldmia.64	r7!, {d0}
	bl	nearbyint(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L425
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L166
.L424:
	ldr	r0, .L464+148
	mov	r7, r5
	ldr	r10, .L464+152
	ldr	r9, .L464+156
.LPIC193:
	add	r0, pc
.LPIC195:
	add	r10, pc
	bl	printf(PLT)
.LPIC194:
	add	r9, pc
	b	.L169
.L427:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L426
.L169:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	nearbyintf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L427
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L169
.L426:
	ldr	r0, .L464+160
	mov	r7, r5
	ldr	r10, .L464+164
.LPIC196:
	add	r0, pc
	ldr	r9, .L464+168
	bl	puts(PLT)
	ldr	r0, .L464+172
.LPIC199:
	add	r10, pc
.LPIC198:
	add	r9, pc
.LPIC197:
	add	r0, pc
	bl	printf(PLT)
	b	.L172
.L429:
	bl	printf(PLT)
	cmp	r7, r4
	beq	.L428
.L172:
	vldmia.64	r7!, {d0}
	bl	logb(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L429
	mov	r0, r10
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L172
.L428:
	ldr	r0, .L464+176
	mov	r7, r5
	ldr	r10, .L464+180
	ldr	r9, .L464+184
.LPIC200:
	add	r0, pc
.LPIC202:
	add	r10, pc
	bl	printf(PLT)
.LPIC201:
	add	r9, pc
	b	.L175
.L431:
	bl	printf(PLT)
	cmp	r7, r6
	beq	.L430
.L175:
	vldmia.64	r7!, {d0}
	vcvt.f32.f64	s0, d0
	bl	logbf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L431
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L175
.L430:
	ldr	r0, .L464+188
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L464+192
.LPIC203:
	add	r0, pc
	ldr	r9, .L464+196
	bl	puts(PLT)
	ldr	r0, .L464+200
	movs	r6, #10
.LPIC206:
	add	r10, pc
.LPIC204:
	add	r0, pc
	mov	r7, r5
	bl	printf(PLT)
.LPIC205:
	add	r9, pc
	vldr.64	d1, .L464
	b	.L179
.L432:
	bl	printf(PLT)
.L177:
	umull	r2, r3, fp, r6
	ldr	r2, .L464+204
	movs	r1, #18
	cmp	r7, r4
.LPIC207:
	add	r2, pc
	beq	.L178
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L179:
	vldmia.64	r7!, {d0}
	bl	pow(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L432
	mov	r0, r10
	bl	printf(PLT)
	b	.L177
.L178:
	ldr	r0, .L464+208
	add	r7, r5, #64
	ldr	fp, .L464+212
.LPIC208:
	add	r0, pc
	ldr	r10, .L464+216
	bl	printf(PLT)
	ldr	r3, .L464+220
.LPIC212:
	add	fp, pc
.LPIC211:
	add	r10, pc
.LPIC209:
	add	r3, pc
	add	r6, r3, #16
	adds	r3, r3, #64
	mov	r9, r3
	str	r6, [sp, #48]
	str	r3, [sp, #44]
	b	.L182
.L434:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L433
.L182:
	vldmia.64	r6!, {d0}
	vldmdb.64	r9!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	powf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L434
	vcvt.f64.f32	d7, s0
	mov	r0, fp
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L182
.L433:
	ldr	r0, .L464+224
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L464+228
.LPIC213:
	add	r0, pc
	mov	r9, r5
	bl	puts(PLT)
	ldr	r0, .L464+232
.LPIC215:
	add	r10, pc
	movs	r6, #10
.LPIC214:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L464+236
	str	r8, [sp, #52]
.LPIC216:
	add	r3, pc
	vldr.64	d1, .L464
	mov	r8, r3
	b	.L186
.L435:
	bl	printf(PLT)
.L184:
	umull	r2, r3, fp, r6
	ldr	r2, .L464+240
	movs	r1, #18
	cmp	r9, r4
.LPIC217:
	add	r2, pc
	beq	.L185
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L186:
	vldmia.64	r9!, {d0}
	bl	atan2(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L435
	mov	r0, r8
	bl	printf(PLT)
	b	.L184
.L185:
	ldr	r0, .L464+244
	ldr	fp, .L464+248
	ldr	r10, .L464+252
.LPIC218:
	add	r0, pc
	ldr	r8, [sp, #52]
.LPIC220:
	add	fp, pc
	bl	printf(PLT)
.LPIC219:
	add	r10, pc
	ldrd	r9, r6, [sp, #44]
	b	.L189
.L437:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L436
.L189:
	vldmia.64	r6!, {d0}
	vldmdb.64	r9!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	atan2f(PLT)
	vcmp.f32	s0, s0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L437
	vcvt.f64.f32	d7, s0
	mov	r0, fp
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L189
.L436:
	ldr	r0, .L464+256
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L464+260
.LPIC221:
	add	r0, pc
	mov	r9, r5
	bl	puts(PLT)
	ldr	r0, .L464+264
.LPIC223:
	add	r10, pc
	movs	r6, #10
.LPIC222:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L464+268
	str	r8, [sp, #52]
.LPIC224:
	add	r3, pc
	vldr.64	d1, .L464
	mov	r8, r3
	b	.L193
.L438:
	bl	printf(PLT)
.L191:
	umull	r2, r3, fp, r6
	ldr	r2, .L464+272
	movs	r1, #18
	cmp	r9, r4
.LPIC225:
	add	r2, pc
	beq	.L192
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L193:
	vldmia.64	r9!, {d0}
	bl	hypot(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L438
	mov	r0, r8
	bl	printf(PLT)
	b	.L191
.L192:
	ldr	r0, .L464+276
	ldr	fp, .L464+280
	ldr	r10, .L464+284
.LPIC226:
	add	r0, pc
	ldr	r8, [sp, #52]
.LPIC228:
	add	fp, pc
	bl	printf(PLT)
.LPIC227:
	add	r10, pc
	ldrd	r9, r6, [sp, #44]
	b	.L196
.L440:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L439
.L196:
	vldmia.64	r6!, {d0}
	vldmdb.64	r9!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	hypotf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L440
	vcvt.f64.f32	d7, s0
	mov	r0, fp
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L196
.L439:
	ldr	r0, .L464+288
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L464+292
.LPIC229:
	add	r0, pc
	mov	r9, r5
	bl	puts(PLT)
	ldr	r0, .L464+296
.LPIC231:
	add	r10, pc
	movs	r6, #10
.LPIC230:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L464+300
	str	r8, [sp, #52]
.LPIC232:
	add	r3, pc
	vldr.64	d1, .L464
	mov	r8, r3
	b	.L200
.L441:
	bl	printf(PLT)
.L198:
	umull	r2, r3, fp, r6
	ldr	r2, .L464+304
	movs	r1, #18
	cmp	r9, r4
.LPIC233:
	add	r2, pc
	beq	.L199
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L200:
	vldmia.64	r9!, {d0}
	bl	fmod(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L441
	mov	r0, r8
	bl	printf(PLT)
	b	.L198
.L199:
	ldr	r0, .L464+308
	ldr	fp, .L464+312
	ldr	r10, .L464+316
.LPIC234:
	add	r0, pc
	ldr	r8, [sp, #52]
.LPIC236:
	add	fp, pc
	bl	printf(PLT)
.LPIC235:
	add	r10, pc
	ldrd	r9, r6, [sp, #44]
	b	.L203
.L443:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L442
.L203:
	vldmia.64	r6!, {d0}
	vldmdb.64	r9!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	fmodf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L443
	vcvt.f64.f32	d7, s0
	mov	r0, fp
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L203
.L442:
	ldr	r0, .L464+320
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L464+324
.LPIC237:
	add	r0, pc
	mov	r9, r5
	bl	puts(PLT)
	ldr	r0, .L464+328
.LPIC239:
	add	r10, pc
	movs	r6, #10
.LPIC238:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L464+332
	str	r8, [sp, #52]
.LPIC240:
	add	r3, pc
	vldr.64	d1, .L464
	mov	r8, r3
	b	.L207
.L465:
	.align	3
.L464:
	.word	1717986918
	.word	-1075419546
	.word	.LC3-(.LPIC158+4)
	.word	.LC4-(.LPIC160+4)
	.word	.LC1-(.LPIC159+4)
	.word	.LC5-(.LPIC161+4)
	.word	.LC2-(.LPIC164+4)
	.word	.LC1-(.LPIC163+4)
	.word	.LC28-(.LPIC162+4)
	.word	.LC3-(.LPIC165+4)
	.word	.LC4-(.LPIC167+4)
	.word	.LC1-(.LPIC166+4)
	.word	.LC5-(.LPIC168+4)
	.word	.LC2-(.LPIC171+4)
	.word	.LC1-(.LPIC170+4)
	.word	.LC29-(.LPIC169+4)
	.word	.LC3-(.LPIC172+4)
	.word	.LC4-(.LPIC174+4)
	.word	.LC1-(.LPIC173+4)
	.word	.LC5-(.LPIC175+4)
	.word	.LC2-(.LPIC178+4)
	.word	.LC1-(.LPIC177+4)
	.word	.LC30-(.LPIC176+4)
	.word	.LC3-(.LPIC179+4)
	.word	.LC4-(.LPIC181+4)
	.word	.LC1-(.LPIC180+4)
	.word	.LC5-(.LPIC182+4)
	.word	.LC2-(.LPIC185+4)
	.word	.LC1-(.LPIC184+4)
	.word	.LC31-(.LPIC183+4)
	.word	.LC3-(.LPIC186+4)
	.word	.LC4-(.LPIC188+4)
	.word	.LC1-(.LPIC187+4)
	.word	.LC5-(.LPIC189+4)
	.word	.LC2-(.LPIC192+4)
	.word	.LC1-(.LPIC191+4)
	.word	.LC32-(.LPIC190+4)
	.word	.LC3-(.LPIC193+4)
	.word	.LC4-(.LPIC195+4)
	.word	.LC1-(.LPIC194+4)
	.word	.LC5-(.LPIC196+4)
	.word	.LC2-(.LPIC199+4)
	.word	.LC1-(.LPIC198+4)
	.word	.LC33-(.LPIC197+4)
	.word	.LC3-(.LPIC200+4)
	.word	.LC4-(.LPIC202+4)
	.word	.LC1-(.LPIC201+4)
	.word	.LC5-(.LPIC203+4)
	.word	.LC2-(.LPIC206+4)
	.word	.LC1-(.LPIC205+4)
	.word	.LC34-(.LPIC204+4)
	.word	.LANCHOR0-(.LPIC207+4)
	.word	.LC3-(.LPIC208+4)
	.word	.LC4-(.LPIC212+4)
	.word	.LC1-(.LPIC211+4)
	.word	.LANCHOR0-(.LPIC209+4)
	.word	.LC5-(.LPIC213+4)
	.word	.LC1-(.LPIC215+4)
	.word	.LC35-(.LPIC214+4)
	.word	.LC2-(.LPIC216+4)
	.word	.LANCHOR0-(.LPIC217+4)
	.word	.LC3-(.LPIC218+4)
	.word	.LC4-(.LPIC220+4)
	.word	.LC1-(.LPIC219+4)
	.word	.LC5-(.LPIC221+4)
	.word	.LC1-(.LPIC223+4)
	.word	.LC36-(.LPIC222+4)
	.word	.LC2-(.LPIC224+4)
	.word	.LANCHOR0-(.LPIC225+4)
	.word	.LC3-(.LPIC226+4)
	.word	.LC4-(.LPIC228+4)
	.word	.LC1-(.LPIC227+4)
	.word	.LC5-(.LPIC229+4)
	.word	.LC1-(.LPIC231+4)
	.word	.LC37-(.LPIC230+4)
	.word	.LC2-(.LPIC232+4)
	.word	.LANCHOR0-(.LPIC233+4)
	.word	.LC3-(.LPIC234+4)
	.word	.LC4-(.LPIC236+4)
	.word	.LC1-(.LPIC235+4)
	.word	.LC5-(.LPIC237+4)
	.word	.LC1-(.LPIC239+4)
	.word	.LC38-(.LPIC238+4)
	.word	.LC2-(.LPIC240+4)
.L444:
	bl	printf(PLT)
.L205:
	umull	r2, r3, fp, r6
	ldr	r2, .L466+8
	movs	r1, #18
	cmp	r9, r4
.LPIC241:
	add	r2, pc
	beq	.L206
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L207:
	vldmia.64	r9!, {d0}
	bl	remainder(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L444
	mov	r0, r8
	bl	printf(PLT)
	b	.L205
.L206:
	ldr	r0, .L466+12
	ldr	fp, .L466+16
	ldr	r10, .L466+20
.LPIC242:
	add	r0, pc
	ldr	r8, [sp, #52]
.LPIC244:
	add	fp, pc
	bl	printf(PLT)
.LPIC243:
	add	r10, pc
	ldrd	r9, r6, [sp, #44]
	b	.L210
.L446:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L445
.L210:
	vldmia.64	r6!, {d0}
	vldmdb.64	r9!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	remainderf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L446
	vcvt.f64.f32	d7, s0
	mov	r0, fp
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L210
.L445:
	ldr	r0, .L466+24
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L466+28
.LPIC245:
	add	r0, pc
	mov	r9, r5
	bl	puts(PLT)
	ldr	r0, .L466+32
.LPIC247:
	add	r10, pc
	movs	r6, #10
.LPIC246:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L466+36
	str	r8, [sp, #52]
.LPIC248:
	add	r3, pc
	vldr.64	d1, .L466
	mov	r8, r3
	b	.L214
.L447:
	bl	printf(PLT)
.L212:
	umull	r2, r3, fp, r6
	ldr	r2, .L466+40
	movs	r1, #18
	cmp	r9, r4
.LPIC249:
	add	r2, pc
	beq	.L213
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L214:
	vldmia.64	r9!, {d0}
	bl	copysign(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L447
	mov	r0, r8
	bl	printf(PLT)
	b	.L212
.L213:
	ldr	r0, .L466+44
	ldr	fp, .L466+48
	ldr	r10, .L466+52
.LPIC250:
	add	r0, pc
	ldr	r8, [sp, #52]
.LPIC252:
	add	fp, pc
	bl	printf(PLT)
.LPIC251:
	add	r10, pc
	ldrd	r9, r6, [sp, #44]
	b	.L217
.L449:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L448
.L217:
	vldmia.64	r6!, {d0}
	vldmdb.64	r9!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	copysignf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L449
	vcvt.f64.f32	d7, s0
	mov	r0, fp
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L217
.L448:
	ldr	r0, .L466+56
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L466+60
.LPIC253:
	add	r0, pc
	mov	r9, r5
	bl	puts(PLT)
	ldr	r0, .L466+64
.LPIC255:
	add	r10, pc
	movs	r6, #10
.LPIC254:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L466+68
	str	r8, [sp, #52]
.LPIC256:
	add	r3, pc
	vldr.64	d1, .L466
	mov	r8, r3
	b	.L221
.L450:
	bl	printf(PLT)
.L219:
	umull	r2, r3, fp, r6
	ldr	r2, .L466+72
	movs	r1, #18
	cmp	r9, r4
.LPIC257:
	add	r2, pc
	beq	.L220
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L221:
	vldmia.64	r9!, {d0}
	bl	fmin(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L450
	mov	r0, r8
	bl	printf(PLT)
	b	.L219
.L220:
	ldr	r0, .L466+76
	ldr	fp, .L466+80
	ldr	r10, .L466+84
.LPIC258:
	add	r0, pc
	ldr	r8, [sp, #52]
.LPIC260:
	add	fp, pc
	bl	printf(PLT)
.LPIC259:
	add	r10, pc
	ldrd	r9, r6, [sp, #44]
	b	.L224
.L452:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L451
.L224:
	vldmia.64	r6!, {d0}
	vldmdb.64	r9!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	fminf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L452
	vcvt.f64.f32	d7, s0
	mov	r0, fp
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L224
.L451:
	ldr	r0, .L466+88
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L466+92
.LPIC261:
	add	r0, pc
	mov	r9, r5
	bl	puts(PLT)
	ldr	r0, .L466+96
.LPIC263:
	add	r10, pc
	movs	r6, #10
.LPIC262:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L466+100
	str	r8, [sp, #52]
.LPIC264:
	add	r3, pc
	vldr.64	d1, .L466
	mov	r8, r3
	b	.L228
.L453:
	bl	printf(PLT)
.L226:
	umull	r2, r3, fp, r6
	ldr	r2, .L466+104
	movs	r1, #18
	cmp	r9, r4
.LPIC265:
	add	r2, pc
	beq	.L227
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L228:
	vldmia.64	r9!, {d0}
	bl	fmax(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L453
	mov	r0, r8
	bl	printf(PLT)
	b	.L226
.L227:
	ldr	r0, .L466+108
	ldr	fp, .L466+112
	ldr	r10, .L466+116
.LPIC266:
	add	r0, pc
	ldr	r8, [sp, #52]
.LPIC268:
	add	fp, pc
	bl	printf(PLT)
.LPIC267:
	add	r10, pc
	ldrd	r9, r6, [sp, #44]
	b	.L231
.L455:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L454
.L231:
	vldmia.64	r6!, {d0}
	vldmdb.64	r9!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	fmaxf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r10
	vmrs	APSR_nzcv, FPSCR
	bne	.L455
	vcvt.f64.f32	d7, s0
	mov	r0, fp
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L231
.L454:
	ldr	r0, .L466+120
	movw	fp, #36409
	movt	fp, 14563
	ldr	r10, .L466+124
.LPIC269:
	add	r0, pc
	ldr	r9, .L466+128
	bl	puts(PLT)
	ldr	r0, .L466+132
.LPIC272:
	add	r10, pc
.LPIC271:
	add	r9, pc
.LPIC270:
	add	r0, pc
	movs	r6, #10
	bl	printf(PLT)
	vldr.64	d1, .L466
	b	.L235
.L456:
	bl	printf(PLT)
.L233:
	umull	r2, r3, fp, r6
	ldr	r2, .L466+136
	movs	r1, #18
	cmp	r5, r4
.LPIC273:
	add	r2, pc
	beq	.L234
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r6
	adds	r6, r6, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L235:
	vldmia.64	r5!, {d0}
	bl	fdim(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L456
	mov	r0, r10
	bl	printf(PLT)
	b	.L233
.L234:
	ldr	r0, .L466+140
	ldr	r10, .L466+144
	ldr	r9, .L466+148
.LPIC274:
	add	r0, pc
	bl	printf(PLT)
.LPIC276:
	add	r10, pc
	ldrd	r6, r5, [sp, #44]
.LPIC275:
	add	r9, pc
	b	.L238
.L458:
	bl	printf(PLT)
	cmp	r5, r7
	beq	.L457
.L238:
	vldmia.64	r5!, {d0}
	vldmdb.64	r6!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	fdimf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r9
	vmrs	APSR_nzcv, FPSCR
	bne	.L458
	vcvt.f64.f32	d7, s0
	mov	r0, r10
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r5, r7
	bne	.L238
.L457:
	ldr	r0, .L466+152
	movw	r10, #36409
	movt	r10, 14563
	ldr	r9, .L466+156
.LPIC277:
	add	r0, pc
	ldr	r6, .L466+160
	bl	puts(PLT)
	ldr	r0, .L466+164
.LPIC280:
	add	r9, pc
.LPIC279:
	add	r6, pc
.LPIC278:
	add	r0, pc
	movs	r5, #10
	bl	printf(PLT)
	vldr.64	d1, .L466
	b	.L242
.L467:
	.align	3
.L466:
	.word	1717986918
	.word	-1075419546
	.word	.LANCHOR0-(.LPIC241+4)
	.word	.LC3-(.LPIC242+4)
	.word	.LC4-(.LPIC244+4)
	.word	.LC1-(.LPIC243+4)
	.word	.LC5-(.LPIC245+4)
	.word	.LC1-(.LPIC247+4)
	.word	.LC39-(.LPIC246+4)
	.word	.LC2-(.LPIC248+4)
	.word	.LANCHOR0-(.LPIC249+4)
	.word	.LC3-(.LPIC250+4)
	.word	.LC4-(.LPIC252+4)
	.word	.LC1-(.LPIC251+4)
	.word	.LC5-(.LPIC253+4)
	.word	.LC1-(.LPIC255+4)
	.word	.LC40-(.LPIC254+4)
	.word	.LC2-(.LPIC256+4)
	.word	.LANCHOR0-(.LPIC257+4)
	.word	.LC3-(.LPIC258+4)
	.word	.LC4-(.LPIC260+4)
	.word	.LC1-(.LPIC259+4)
	.word	.LC5-(.LPIC261+4)
	.word	.LC1-(.LPIC263+4)
	.word	.LC41-(.LPIC262+4)
	.word	.LC2-(.LPIC264+4)
	.word	.LANCHOR0-(.LPIC265+4)
	.word	.LC3-(.LPIC266+4)
	.word	.LC4-(.LPIC268+4)
	.word	.LC1-(.LPIC267+4)
	.word	.LC5-(.LPIC269+4)
	.word	.LC2-(.LPIC272+4)
	.word	.LC1-(.LPIC271+4)
	.word	.LC42-(.LPIC270+4)
	.word	.LANCHOR0-(.LPIC273+4)
	.word	.LC3-(.LPIC274+4)
	.word	.LC4-(.LPIC276+4)
	.word	.LC1-(.LPIC275+4)
	.word	.LC5-(.LPIC277+4)
	.word	.LC2-(.LPIC280+4)
	.word	.LC1-(.LPIC279+4)
	.word	.LC43-(.LPIC278+4)
.L459:
	bl	printf(PLT)
.L240:
	umull	r2, r3, r10, r5
	ldr	r2, .L468+32
	movs	r1, #18
	cmp	r8, r4
.LPIC281:
	add	r2, pc
	beq	.L241
	lsrs	r3, r3, #2
	mls	r3, r1, r3, r5
	adds	r5, r5, #7
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L242:
	vldmia.64	r8!, {d0}
	bl	nextafter(PLT)
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r6
	vmrs	APSR_nzcv, FPSCR
	bne	.L459
	mov	r0, r9
	bl	printf(PLT)
	b	.L240
.L241:
	ldr	r0, .L468+36
	ldr	r5, .L468+40
	ldr	r4, .L468+44
.LPIC282:
	add	r0, pc
	bl	printf(PLT)
.LPIC284:
	add	r5, pc
	ldrd	r8, r6, [sp, #44]
.LPIC283:
	add	r4, pc
	b	.L245
.L461:
	bl	printf(PLT)
	cmp	r6, r7
	beq	.L460
.L245:
	vldmia.64	r6!, {d0}
	vldmdb.64	r8!, {d7}
	vcvt.f32.f64	s0, d0
	vcvt.f32.f64	s1, d7
	bl	nextafterf(PLT)
	vcmp.f32	s0, s0
	mov	r0, r4
	vmrs	APSR_nzcv, FPSCR
	bne	.L461
	vcvt.f64.f32	d7, s0
	mov	r0, r5
	vmov	r2, r3, d7
	bl	printf(PLT)
	cmp	r6, r7
	bne	.L245
.L460:
	ldr	r0, .L468+48
.LPIC285:
	add	r0, pc
	bl	puts(PLT)
	add	r0, sp, #60
	vldr.64	d0, .L468
	bl	frexp(PLT)
	vmov.f64	d7, d0
	movw	r0, #64466
	movt	r0, 65535
	vmov.f64	d0, #7.5e-1
	ldr	r6, [sp, #60]
	vmov	r4, r5, d7
	bl	ldexp(PLT)
	vmov.f64	d8, d0
	vldr.64	d0, .L468+8
	bl	ilogb(PLT)
	mov	r1, r0
	ldr	r0, .L468+52
	mov	r2, r4
	mov	r3, r5
	str	r1, [sp, #16]
.LPIC286:
	add	r0, pc
	str	r6, [sp]
	vstr.64	d8, [sp, #8]
	bl	printf(PLT)
	add	r0, sp, #64
	vmov.f64	d0, #-3.75e+0
	bl	modf(PLT)
	vmov.f64	d7, d0
	add	r1, sp, #80
	add	r0, sp, #72
	vmov.f64	d0, #2.25e+0
	vmov	r4, r5, d7
	bl	sincos(PLT)
	ldr	r0, .L468+56
	ldrd	r6, [sp, #80]
	strd	r6, [sp, #16]
	mov	r2, r4
	mov	r3, r5
	ldrd	r4, [sp, #72]
	strd	r4, [sp, #8]
	ldrd	r4, [sp, #64]
	strd	r4, [sp]
.LPIC287:
	add	r0, pc
	bl	printf(PLT)
	vmov.f64	d0, #-2.5e+0
	bl	lround(PLT)
	vldr.64	d0, .L468+16
	mov	r5, r0
	bl	llround(PLT)
	vmov.f64	d0, #2.5e+0
	mov	r6, r1
	mov	r7, r0
	bl	lrint(PLT)
	vmov.f64	d2, #-1.0e+0
	vmov.f64	d1, #1.0e+1
	vldr.64	d0, .L468+24
	mov	r4, r0
	bl	fma(PLT)
	ldr	r0, .L468+60
	mov	r1, r5
	mov	r2, r7
	mov	r3, r6
	str	r4, [sp]
	vstr.64	d0, [sp, #8]
.LPIC288:
	add	r0, pc
	bl	printf(PLT)
	vmov.f64	d0, #-2.5e+0
	bl	floorl(PLT)
	vmov.f64	d7, d0
	vmov.f64	d0, #-2.5e+0
	vmov	r4, r5, d7
	bl	ceill(PLT)
	vmov.f64	d8, d0
	vmov.f64	d0, #-2.5e+0
	bl	truncl(PLT)
	vmov.f64	d9, d0
	vmov.f64	d0, #-2.5e+0
	bl	roundl(PLT)
	vmov.f64	d10, d0
	vmov.f64	d0, #-2.5e+0
	bl	fabsl(PLT)
	vmov.f64	d11, d0
	vmov.f64	d0, #6.25e+0
	bl	sqrtl(PLT)
	vmov.f64	d1, #-2.5e+0
	bl	copysignl(PLT)
	ldr	r0, .L468+64
	mov	r2, r4
	mov	r3, r5
	vstr.64	d11, [sp, #24]
.LPIC289:
	add	r0, pc
	vstr.64	d10, [sp, #16]
	vstr.64	d9, [sp, #8]
	vstr.64	d8, [sp]
	vstr.64	d0, [sp, #32]
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #92
	@ sp needed
	vldm	sp!, {d8-d11}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L469:
	.align	3
.L468:
	.word	0
	.word	-1064089088
	.word	-1955535317
	.word	4712
	.word	640942084
	.word	1124887541
	.word	-1717986918
	.word	1069128089
	.word	.LANCHOR0-(.LPIC281+4)
	.word	.LC3-(.LPIC282+4)
	.word	.LC4-(.LPIC284+4)
	.word	.LC1-(.LPIC283+4)
	.word	.LC5-(.LPIC285+4)
	.word	.LC44-(.LPIC286+4)
	.word	.LC45-(.LPIC287+4)
	.word	.LC46-(.LPIC288+4)
	.word	.LC47-(.LPIC289+4)
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
	.type	values, %object
	.size	values, 144
values:
	.word	0
	.word	0
	.word	0
	.word	-2147483648
	.word	858993459
	.word	1070805811
	.word	1717986918
	.word	-1075419546
	.word	0
	.word	1072693248
	.word	0
	.word	1073217536
	.word	0
	.word	-1073479680
	.word	0
	.word	1076101120
	.word	1834810029
	.word	1083394629
	.word	0
	.word	-1053916032
	.word	105764242
	.word	1149300943
	.word	-400107883
	.word	1041313291
	.word	0
	.word	1082536960
	.word	0
	.word	-1064876032
	.word	-2013235812
	.word	2117592124
	.word	-1955535317
	.word	4712
	.word	0
	.word	2146435072
	.word	0
	.word	2146959360
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
