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
	.file	"long.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	" nan\000"
	.align	2
.LC1:
	.ascii	" %.13Lg\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	put, %function
put:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vcmp.f64	d0, d0
	vmrs	APSR_nzcv, FPSCR
	beq	.L2
	ldr	r0, .L4
.LPIC0:
	add	r0, pc
	b	printf(PLT)
.L2:
	ldr	r0, .L4+4
	vmov	r2, r3, d0
.LPIC1:
	add	r0, pc
	b	printf(PLT)
.L5:
	.align	2
.L4:
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.size	put, .-put
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"%s\000"
	.align	2
.LC3:
	.ascii	"\012\000"
	.align	2
.LC4:
	.ascii	"signgam %d\012\000"
	.align	2
.LC5:
	.ascii	" %d %d\000"
	.align	2
.LC6:
	.ascii	" %d\012\000"
	.align	2
.LC7:
	.ascii	" %d %d\012\000"
	.align	2
.LC8:
	.ascii	"%a %a\012\000"
	.align	2
.LC9:
	.ascii	"%d %ld %ld\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r9, .L23+48
	ldr	fp, .L23+52
	vpush.64	{d8, d9, d10}
	sub	sp, sp, #92
	ldr	r8, .L23+56
.LPIC2:
	add	r9, pc
	ldr	r7, .L23+60
.LPIC4:
	add	fp, pc
	ldr	r3, .L23+64
.LPIC6:
	add	r8, pc
	ldr	r5, .L23+68
.LPIC5:
	add	r7, pc
	add	r10, r9, #272
	add	r6, fp, #88
.LPIC14:
	add	r5, pc
.LPIC3:
	add	r3, pc
	str	r5, [sp, #16]
	str	r3, [sp, #12]
.L10:
	ldr	r1, [r9]
	mov	r4, fp
	ldr	r0, [sp, #12]
	bl	printf(PLT)
	ldr	r5, [r9, #4]
	b	.L9
.L21:
	bl	printf(PLT)
	cmp	r4, r6
	beq	.L20
.L9:
	vldmia.64	r4!, {d0}
	blx	r5
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r7
	vmrs	APSR_nzcv, FPSCR
	bne	.L21
	mov	r0, r8
	bl	printf(PLT)
	cmp	r4, r6
	bne	.L9
.L20:
	ldr	r0, .L23+72
	add	r9, r9, #8
.LPIC7:
	add	r0, pc
	bl	printf(PLT)
	cmp	r9, r10
	bne	.L10
	ldr	r10, .L23+76
	movw	r6, #35747
	movt	r6, 47662
	ldr	r8, .L23+80
.LPIC8:
	add	r10, pc
	ldr	r7, .L23+84
	add	r3, r10, #344
	str	r3, [sp, #12]
	ldr	r3, .L23+88
	add	r9, r10, #272
	ldr	r5, [sp, #16]
.LPIC11:
	add	r8, pc
.LPIC10:
	add	r7, pc
.LPIC9:
	add	r3, pc
	str	r5, [sp, #20]
	str	r3, [sp, #16]
.L15:
	ldr	r1, [r9]
	mov	r4, fp
	ldr	r0, [sp, #16]
	mov	r10, #8
	bl	printf(PLT)
	ldr	r5, [r9, #4]
	vmov.f64	d1, #1.0625e+0
	b	.L14
.L22:
	bl	printf(PLT)
.L12:
	umull	r2, r3, r6, r10
	ldr	r2, .L23+92
	movs	r1, #11
	cmp	r10, #38
.LPIC12:
	add	r2, pc
	beq	.L13
	lsrs	r3, r3, #3
	mls	r3, r1, r3, r10
	add	r10, r10, #3
	add	r2, r2, r3, lsl #3
	vldr.64	d1, [r2]
.L14:
	vldmia.64	r4!, {d0}
	blx	r5
	vcmp.f64	d0, d0
	vmov	r2, r3, d0
	mov	r0, r7
	vmrs	APSR_nzcv, FPSCR
	bne	.L22
	mov	r0, r8
	bl	printf(PLT)
	b	.L12
.L13:
	ldr	r0, .L23+96
	add	r9, r9, #8
.LPIC13:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, [sp, #12]
	cmp	r9, r3
	bne	.L15
	vmov.f64	d9, #1.0e+0
	movs	r0, #0
	adr	r3, .L23+40
	ldrd	r2, [r3]
	strd	r2, [sp, #32]
	movs	r1, #0
	movt	r1, 16392
	movs	r2, #0
	strd	r0, [sp, #40]
	movs	r3, #0
	movt	r3, 16413
	strd	r2, [sp, #48]
	vmov.f64	d8, #5.0e-1
	vstr.64	d9, [sp, #56]
	vldr.64	d0, [sp, #56]
	ldr	r5, [sp, #20]
	vnmul.f64	d0, d0, d8
	bl	lgammal(PLT)
	ldr	r3, .L23+100
	ldr	r0, .L23+104
.LPIC15:
	add	r0, pc
	ldr	r3, [r5, r3]
	ldr	r1, [r3]
	bl	printf(PLT)
	vldr.64	d0, [sp, #32]
	add	r0, sp, #24
	vneg.f64	d0, d0
	bl	frexpl(PLT)
	bl	put(PLT)
	vldr.64	d0, [sp, #32]
	add	r0, sp, #64
	vneg.f64	d0, d0
	bl	modfl(PLT)
	bl	put(PLT)
	vldr.64	d0, [sp, #64]
	bl	put(PLT)
	vldr.64	d0, [sp, #40]
	vmov.f64	d7, #1.25e-1
	ldr	r4, [sp, #24]
	vmul.f64	d0, d0, d7
	bl	ilogbl(PLT)
	mov	r2, r0
	ldr	r0, .L23+108
	mov	r1, r4
.LPIC16:
	add	r0, pc
	bl	printf(PLT)
	vldr.64	d0, [sp, #40]
	movw	r0, #64636
	movt	r0, 65535
	vmul.f64	d0, d0, d8
	bl	ldexpl(PLT)
	bl	put(PLT)
	vldr.64	d0, [sp, #40]
	movs	r0, #100
	vmul.f64	d0, d0, d8
	bl	scalblnl(PLT)
	bl	put(PLT)
	add	r0, sp, #28
	vldr.64	d0, [sp, #32]
	vldr.64	d1, [sp, #40]
	bl	remquol(PLT)
	bl	put(PLT)
	ldr	r0, .L23+112
	ldr	r1, [sp, #28]
.LPIC17:
	add	r0, pc
	bl	printf(PLT)
	vldr.64	d7, .L23
	vldr.64	d0, [sp, #56]
	add	r1, sp, #80
	add	r0, sp, #72
	vmul.f64	d0, d0, d7
	bl	sincosl(PLT)
	vldr.64	d0, [sp, #72]
	bl	put(PLT)
	vldr.64	d0, [sp, #80]
	bl	put(PLT)
	mov	r0, #1000
	vldr.64	d0, [sp, #56]
	bl	ldexpl(PLT)
	bl	sinl(PLT)
	bl	put(PLT)
	movs	r0, #3
	vldr.64	d0, [sp, #48]
	bl	jnl(PLT)
	bl	put(PLT)
	movs	r0, #20
	vldr.64	d0, [sp, #48]
	bl	jnl(PLT)
	bl	put(PLT)
	movs	r0, #4
	vldr.64	d0, [sp, #48]
	bl	ynl(PLT)
	bl	put(PLT)
	mvn	r0, #2
	vldr.64	d0, .L23+8
	bl	ynl(PLT)
	bl	put(PLT)
	vldr.64	d0, [sp, #56]
	vmov.f64	d1, #2.0e+0
	bl	nextafterl(PLT)
	vmov.f64	d1, #2.0e+0
	vmov.f64	d10, d0
	vldr.64	d0, [sp, #56]
	bl	nextafterl(PLT)
	vldr.64	d1, .L23+16
	bl	nextafterl(PLT)
	vcmp.f64	d0, d9
	ldr	r0, .L23+116
.LPIC18:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f64	d10, d9
	ite	eq
	moveq	r2, #1
	movne	r2, #0
	vmrs	APSR_nzcv, FPSCR
	ite	gt
	movgt	r1, #1
	movle	r1, #0
	bl	printf(PLT)
	vldr.64	d0, [sp, #56]
	vmov.f64	d1, #2.0e+0
	bl	nexttoward(PLT)
	vldr.64	d7, [sp, #56]
	vmov	r4, r5, d0
	vmov.f64	d1, d8
	vcvt.f32.f64	s0, d7
	bl	nexttowardf(PLT)
	vcvt.f64.f32	d0, s0
	ldr	r0, .L23+120
	mov	r2, r4
	mov	r3, r5
.LPIC19:
	add	r0, pc
	vstr.64	d0, [sp]
	bl	printf(PLT)
	vldr.64	d0, [sp, #56]
	vldr.64	d7, .L23+24
	vmov.f64	d2, #-1.0e+0
	vldr.64	d1, [sp, #56]
	vadd.f64	d0, d0, d7
	vsub.f64	d1, d1, d7
	bl	fmal(PLT)
	vldr.64	d7, [sp, #40]
	vmov.f64	d9, d0
	vnmul.f64	d0, d7, d8
	bl	lroundl(PLT)
	vldr.64	d0, [sp, #40]
	mov	r4, r0
	vmul.f64	d0, d0, d8
	bl	lrintl(PLT)
	vldr.64	d7, .L23+32
	mov	r3, r0
	ldr	r0, .L23+124
	mov	r2, r4
	vcmp.f64	d9, d7
.LPIC20:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	ite	eq
	moveq	r1, #1
	movne	r1, #0
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #92
	@ sp needed
	vldm	sp!, {d8-d10}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L24:
	.align	3
.L23:
	.word	0
	.word	1090021888
	.word	0
	.word	1078870016
	.word	0
	.word	0
	.word	0
	.word	1030750208
	.word	0
	.word	-1158676480
	.word	0
	.word	1078247424
	.word	.LANCHOR0-(.LPIC2+4)
	.word	.LANCHOR1-(.LPIC4+4)
	.word	.LC1-(.LPIC6+4)
	.word	.LC0-(.LPIC5+4)
	.word	.LC2-(.LPIC3+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC14+4)
	.word	.LC3-(.LPIC7+4)
	.word	.LANCHOR0-(.LPIC8+4)
	.word	.LC1-(.LPIC11+4)
	.word	.LC0-(.LPIC10+4)
	.word	.LC2-(.LPIC9+4)
	.word	.LANCHOR1-(.LPIC12+4)
	.word	.LC3-(.LPIC13+4)
	.word	signgam(GOT)
	.word	.LC4-(.LPIC15+4)
	.word	.LC5-(.LPIC16+4)
	.word	.LC6-(.LPIC17+4)
	.word	.LC7-(.LPIC18+4)
	.word	.LC8-(.LPIC19+4)
	.word	.LC9-(.LPIC20+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC10:
	.ascii	"atan2l\000"
	.align	2
.LC11:
	.ascii	"powl\000"
	.align	2
.LC12:
	.ascii	"hypotl\000"
	.align	2
.LC13:
	.ascii	"fmodl\000"
	.align	2
.LC14:
	.ascii	"remainderl\000"
	.align	2
.LC15:
	.ascii	"fdiml\000"
	.align	2
.LC16:
	.ascii	"fminl\000"
	.align	2
.LC17:
	.ascii	"fmaxl\000"
	.align	2
.LC18:
	.ascii	"copysignl\000"
	.align	2
.LC19:
	.ascii	"expl\000"
	.align	2
.LC20:
	.ascii	"expm1l\000"
	.align	2
.LC21:
	.ascii	"exp2l\000"
	.align	2
.LC22:
	.ascii	"logl\000"
	.align	2
.LC23:
	.ascii	"log2l\000"
	.align	2
.LC24:
	.ascii	"log10l\000"
	.align	2
.LC25:
	.ascii	"log1pl\000"
	.align	2
.LC26:
	.ascii	"sinl\000"
	.align	2
.LC27:
	.ascii	"cosl\000"
	.align	2
.LC28:
	.ascii	"tanl\000"
	.align	2
.LC29:
	.ascii	"asinl\000"
	.align	2
.LC30:
	.ascii	"acosl\000"
	.align	2
.LC31:
	.ascii	"atanl\000"
	.align	2
.LC32:
	.ascii	"sinhl\000"
	.align	2
.LC33:
	.ascii	"coshl\000"
	.align	2
.LC34:
	.ascii	"tanhl\000"
	.align	2
.LC35:
	.ascii	"asinhl\000"
	.align	2
.LC36:
	.ascii	"acoshl\000"
	.align	2
.LC37:
	.ascii	"atanhl\000"
	.align	2
.LC38:
	.ascii	"cbrtl\000"
	.align	2
.LC39:
	.ascii	"erfl\000"
	.align	2
.LC40:
	.ascii	"erfcl\000"
	.align	2
.LC41:
	.ascii	"tgammal\000"
	.align	2
.LC42:
	.ascii	"lgammal\000"
	.align	2
.LC43:
	.ascii	"sqrtl\000"
	.align	2
.LC44:
	.ascii	"j0l\000"
	.align	2
.LC45:
	.ascii	"j1l\000"
	.align	2
.LC46:
	.ascii	"y0l\000"
	.align	2
.LC47:
	.ascii	"y1l\000"
	.align	2
.LC48:
	.ascii	"rintl\000"
	.align	2
.LC49:
	.ascii	"nearbyintl\000"
	.align	2
.LC50:
	.ascii	"roundl\000"
	.align	2
.LC51:
	.ascii	"roundevenl\000"
	.align	2
.LC52:
	.ascii	"logbl\000"
	.section	.rodata
	.align	3
	.set	.LANCHOR1,. + 0
	.type	in.0, %object
	.size	in.0, 88
in.0:
	.word	0
	.word	0
	.word	0
	.word	-2147483648
	.word	0
	.word	1071120384
	.word	0
	.word	-1075314688
	.word	0
	.word	1072693248
	.word	0
	.word	1072758784
	.word	0
	.word	-1073479680
	.word	0
	.word	1075642368
	.word	0
	.word	1077182464
	.word	0
	.word	999292928
	.word	0
	.word	2146435072
	.section	.data.rel.ro,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	one, %object
	.size	one, 272
one:
	.word	.LC19
	.word	expl
	.word	.LC20
	.word	expm1l
	.word	.LC21
	.word	exp2l
	.word	.LC22
	.word	logl
	.word	.LC23
	.word	log2l
	.word	.LC24
	.word	log10l
	.word	.LC25
	.word	log1pl
	.word	.LC26
	.word	sinl
	.word	.LC27
	.word	cosl
	.word	.LC28
	.word	tanl
	.word	.LC29
	.word	asinl
	.word	.LC30
	.word	acosl
	.word	.LC31
	.word	atanl
	.word	.LC32
	.word	sinhl
	.word	.LC33
	.word	coshl
	.word	.LC34
	.word	tanhl
	.word	.LC35
	.word	asinhl
	.word	.LC36
	.word	acoshl
	.word	.LC37
	.word	atanhl
	.word	.LC38
	.word	cbrtl
	.word	.LC39
	.word	erfl
	.word	.LC40
	.word	erfcl
	.word	.LC41
	.word	tgammal
	.word	.LC42
	.word	lgammal
	.word	.LC43
	.word	sqrtl
	.word	.LC44
	.word	j0l
	.word	.LC45
	.word	j1l
	.word	.LC46
	.word	y0l
	.word	.LC47
	.word	y1l
	.word	.LC48
	.word	rintl
	.word	.LC49
	.word	nearbyintl
	.word	.LC50
	.word	roundl
	.word	.LC51
	.word	roundevenl
	.word	.LC52
	.word	logbl
	.type	two, %object
	.size	two, 72
two:
	.word	.LC10
	.word	atan2l
	.word	.LC11
	.word	powl
	.word	.LC12
	.word	hypotl
	.word	.LC13
	.word	fmodl
	.word	.LC14
	.word	remainderl
	.word	.LC15
	.word	fdiml
	.word	.LC16
	.word	fminl
	.word	.LC17
	.word	fmaxl
	.word	.LC18
	.word	copysignl
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
