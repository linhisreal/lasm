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
	.file	"rounding.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	" invalid\000"
	.align	2
.LC1:
	.ascii	"\000"
	.align	2
.LC2:
	.ascii	" by zero\000"
	.align	2
.LC3:
	.ascii	" overflow\000"
	.align	2
.LC4:
	.ascii	" underflow\000"
	.align	2
.LC5:
	.ascii	" inexact\000"
	.align	2
.LC6:
	.ascii	"%s:%s%s%s%s%s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	flags, %function
flags:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movs	r0, #31
	sub	sp, sp, #16
	bl	fetestexcept(PLT)
	lsls	r6, r0, #31
	bpl	.L7
	ldr	r2, .L18
	lsls	r5, r0, #30
.LPIC0:
	add	r2, pc
	bpl	.L8
.L14:
	ldr	r3, .L18+4
	lsls	r1, r0, #29
.LPIC2:
	add	r3, pc
	bpl	.L9
.L15:
	ldr	r5, .L18+8
	lsls	r6, r0, #28
.LPIC4:
	add	r5, pc
	bpl	.L10
.L16:
	ldr	r6, .L18+12
	lsls	r1, r0, #27
.LPIC6:
	add	r6, pc
	bpl	.L11
.L17:
	ldr	r1, .L18+16
.LPIC8:
	add	r1, pc
.L6:
	ldr	r0, .L18+20
	str	r1, [sp, #8]
	mov	r1, r4
	str	r6, [sp, #4]
.LPIC10:
	add	r0, pc
	str	r5, [sp]
	bl	printf(PLT)
	movs	r0, #31
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	feclearexcept(PLT)
.L7:
	ldr	r2, .L18+24
	lsls	r5, r0, #30
.LPIC1:
	add	r2, pc
	bmi	.L14
.L8:
	ldr	r3, .L18+28
	lsls	r1, r0, #29
.LPIC3:
	add	r3, pc
	bmi	.L15
.L9:
	ldr	r5, .L18+32
	lsls	r6, r0, #28
.LPIC5:
	add	r5, pc
	bmi	.L16
.L10:
	ldr	r6, .L18+36
	lsls	r1, r0, #27
.LPIC7:
	add	r6, pc
	bmi	.L17
.L11:
	ldr	r1, .L18+40
.LPIC9:
	add	r1, pc
	b	.L6
.L19:
	.align	2
.L18:
	.word	.LC0-(.LPIC0+4)
	.word	.LC2-(.LPIC2+4)
	.word	.LC3-(.LPIC4+4)
	.word	.LC4-(.LPIC6+4)
	.word	.LC5-(.LPIC8+4)
	.word	.LC6-(.LPIC10+4)
	.word	.LC1-(.LPIC1+4)
	.word	.LC1-(.LPIC3+4)
	.word	.LC1-(.LPIC5+4)
	.word	.LC1-(.LPIC7+4)
	.word	.LC1-(.LPIC9+4)
	.size	flags, .-flags
	.section	.rodata.str1.4
	.align	2
.LC7:
	.ascii	"%s %d\000"
	.align	2
.LC8:
	.ascii	" %d\012\000"
	.align	2
.LC9:
	.ascii	"%s %016llx %08x\012\000"
	.align	2
.LC10:
	.ascii	"%.2f %.0f %.1e %.3g %.0a\012\000"
	.align	2
.LC11:
	.ascii	"0.5\000"
	.align	2
.LC12:
	.ascii	"0.1\000"
	.align	2
.LC13:
	.ascii	"1e999\000"
	.align	2
.LC14:
	.ascii	"1e-999\000"
	.align	2
.LC15:
	.ascii	"%d\012\000"
	.align	2
.LC16:
	.ascii	"0x55\000"
	.align	2
.LC17:
	.ascii	"9\000"
	.align	2
.LC18:
	.ascii	"%016llx %016llx %08x\012\000"
	.align	2
.LC19:
	.ascii	"raised\000"
	.align	2
.LC20:
	.ascii	"set\000"
	.align	2
.LC21:
	.ascii	"held\000"
	.align	2
.LC22:
	.ascii	"updated\000"
	.align	2
.LC23:
	.ascii	"done\000"
	.align	2
.LC24:
	.ascii	"%d\000"
	.align	2
.LC25:
	.ascii	" %d %d %d\012\000"
	.align	2
.LC26:
	.ascii	"a third\000"
	.align	2
.LC27:
	.ascii	"over 0\000"
	.align	2
.LC28:
	.ascii	"0 / 0\000"
	.align	2
.LC29:
	.ascii	"exact\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 176
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	fp, .L32
	ldr	r6, .L32+4
	vpush.64	{d8}
	sub	sp, sp, #212
.LPIC12:
	add	r6, pc
.LPIC11:
	add	fp, pc
	ldr	r3, .L32+8
	add	r9, fp, #76
	add	r4, r6, #80
	mov	r5, r6
.LPIC13:
	add	r3, pc
	str	fp, [sp, #52]
	str	r3, [sp, #48]
	add	r3, fp, #16
	str	r6, [sp, #56]
	str	r3, [sp, #44]
	str	r6, [sp, #60]
.L23:
	ldr	r6, [r5], #4
	ldr	r7, [fp], #4
	mov	r0, r6
	ldr	r10, .L32+12
	bl	fesetround(PLT)
	mov	r1, r7
	mov	r2, r0
	ldr	r0, [sp, #48]
	bl	printf(PLT)
.LPIC16:
	add	r10, pc
	bl	fegetround(PLT)
	mov	r1, r0
	subs	r1, r6, r1
	ldr	r0, .L32+16
	clz	r1, r1
.LPIC14:
	add	r0, pc
	lsrs	r1, r1, #5
	bl	printf(PLT)
	ldr	r3, [sp, #52]
	str	r4, [sp, #40]
	add	r8, r3, #16
.L21:
	ldr	r4, [r8], #4
	movs	r1, #0
	mov	r0, r4
	bl	strtod(PLT)
	vmov	r6, r7, d0
	mov	r0, r4
	movs	r1, #0
	bl	strtof(PLT)
	vstr.32	s0, [sp, #36]
	mov	r1, r4
	ldr	r4, [sp, #36]
	mov	r2, r6
	mov	r3, r7
	mov	r0, r10
	str	r4, [sp]
	bl	printf(PLT)
	cmp	r8, r9
	bne	.L21
	ldr	r6, .L32+20
	ldr	r3, [sp, #56]
	ldr	r4, [sp, #40]
.LPIC18:
	add	r6, pc
	add	r7, r3, #16
.L22:
	ldrd	r2, [r7], #8
	mov	r0, r6
	strd	r2, [sp, #24]
	strd	r2, [sp, #16]
	strd	r2, [sp, #8]
	strd	r2, [sp]
	bl	printf(PLT)
	cmp	r7, r4
	bne	.L22
	ldr	r6, .L32+24
	movs	r0, #31
	bl	feclearexcept(PLT)
	movs	r1, #0
.LPIC19:
	add	r6, pc
	mov	r0, r6
	bl	strtod(PLT)
	mov	r0, r6
	ldr	r6, .L32+28
	bl	flags(PLT)
	movs	r1, #0
.LPIC21:
	add	r6, pc
	mov	r0, r6
	bl	strtod(PLT)
	mov	r0, r6
	ldr	r6, .L32+32
	bl	flags(PLT)
	movs	r1, #0
.LPIC23:
	add	r6, pc
	mov	r0, r6
	bl	strtod(PLT)
	mov	r0, r6
	ldr	r6, .L32+36
	bl	flags(PLT)
	movs	r1, #0
.LPIC25:
	add	r6, pc
	mov	r0, r6
	bl	strtod(PLT)
	mov	r0, r6
	bl	flags(PLT)
	ldr	r3, [sp, #44]
	cmp	fp, r3
	bne	.L23
	ldr	r4, .L32+40
	movs	r0, #0
	ldr	r6, [sp, #60]
	bl	fesetround(PLT)
	movs	r0, #5
.LPIC27:
	add	r4, pc
	bl	fesetround(PLT)
	subs	r1, r0, #0
	it	ne
	movne	r1, #1
	mov	r0, r4
	bl	printf(PLT)
	ldr	r0, .L32+44
	add	r5, sp, #96
.LPIC28:
	add	r0, pc
	bl	nan(PLT)
	ldr	r0, .L32+48
	vmov	r8, r9, d0
.LPIC29:
	add	r0, pc
	bl	nan(PLT)
	ldr	r0, .L32+52
	vmov.f64	d8, d0
.LPIC30:
	add	r0, pc
	bl	nanf(PLT)
	ldr	r0, .L32+56
	vstr.32	s0, [sp, #36]
	mov	r2, r8
	ldr	r1, [sp, #36]
	mov	r3, r9
	str	r1, [sp, #8]
.LPIC31:
	add	r0, pc
	vstr.64	d8, [sp]	@ int
	bl	printf(PLT)
	movs	r0, #3
	bl	feraiseexcept(PLT)
	movs	r1, #2
	mov	r0, r5
	bl	fegetexceptflag(PLT)
	ldr	r0, .L32+60
.LPIC32:
	add	r0, pc
	bl	flags(PLT)
	movs	r1, #3
	mov	r0, r5
	add	r5, sp, #144
	bl	fesetexceptflag(PLT)
	ldr	r0, .L32+64
.LPIC33:
	add	r0, pc
	bl	flags(PLT)
	movs	r0, #20
	bl	feraiseexcept(PLT)
	mov	r0, #4194304
	bl	fesetround(PLT)
	mov	r0, r5
	bl	feholdexcept(PLT)
	ldr	r0, .L32+68
.LPIC34:
	add	r0, pc
	bl	flags(PLT)
	movs	r0, #2
	bl	feraiseexcept(PLT)
	mov	r0, #8388608
	bl	fesetround(PLT)
	mov	r0, r5
	bl	feupdateenv(PLT)
	bl	fegetround(PLT)
	mov	r1, r0
	sub	r1, r1, #4194304
	mov	r0, r4
	clz	r1, r1
	lsrs	r1, r1, #5
	bl	printf(PLT)
	ldr	r0, .L32+72
.LPIC36:
	add	r0, pc
	bl	flags(PLT)
	mov	r0, r5
	bl	fegetenv(PLT)
	mov	r0, #-1
	bl	fesetenv(PLT)
	bl	fegetround(PLT)
	mov	r1, r0
	clz	r1, r1
	mov	r0, r4
	lsrs	r1, r1, #5
	bl	printf(PLT)
	mov	r0, r5
	bl	fesetenv(PLT)
	ldr	r5, .L32+76
	bl	fegetround(PLT)
	mov	r1, r0
	sub	r1, r1, #4194304
	mov	r0, r4
	clz	r1, r1
.LPIC40:
	add	r5, pc
	movs	r4, #0
	lsrs	r1, r1, #5
	bl	printf(PLT)
	ldr	r0, .L32+80
.LPIC39:
	add	r0, pc
	bl	flags(PLT)
	movs	r0, #0
	movs	r2, #0
	movs	r3, #0
	movs	r1, #0
	movt	r1, 16368
	strd	r0, [sp, #64]
	movs	r0, #0
	movs	r1, #0
	movt	r1, 16392
	strd	r0, [sp, #72]
	strd	r2, [sp, #80]
.L24:
	ldr	r0, [r6], #4
	bl	fesetround(PLT)
	vldr.64	d5, [sp, #64]
	vldr.64	d6, [sp, #72]
	add	r3, sp, #208
	add	r3, r3, r4, lsl #3
	mov	r0, r5
	adds	r4, r4, #1
	vdiv.f64	d7, d5, d6
	vstr.64	d7, [r3, #-96]
	vldr.64	d7, [sp, #64]
	vldr.64	d6, [sp, #64]
	vsub.f64	d7, d7, d6
	vstr.64	d7, [sp, #88]
	ldrd	r2, [sp, #88]
	lsrs	r1, r3, #31
	bl	printf(PLT)
	cmp	r4, #4
	bne	.L24
	movs	r0, #0
	bl	fesetround(PLT)
	vldr.64	d2, [sp, #120]
	vldr.64	d3, [sp, #128]
	vldr.64	d4, [sp, #136]
	vldr.64	d5, [sp, #120]
	vcmpe.f64	d2, d3
	vldr.64	d6, [sp, #112]
	vldr.64	d7, [sp, #120]
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d4, d5
	ite	mi
	movmi	r1, #1
	movpl	r1, #0
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d6, d7
	ite	eq
	moveq	r2, #1
	movne	r2, #0
	vmrs	APSR_nzcv, FPSCR
	it	eq
	moveq	r3, #1
	beq	.L25
	vldr.64	d6, [sp, #112]
	vldr.64	d7, [sp, #128]
	vcmp.f64	d6, d7
	vmrs	APSR_nzcv, FPSCR
	ite	eq
	moveq	r3, #1
	movne	r3, #0
.L25:
	ldr	r0, .L32+84
.LPIC41:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L32+88
.LPIC42:
	add	r0, pc
	bl	flags(PLT)
	vldr.64	d5, [sp, #64]
	vldr.64	d6, [sp, #80]
	ldr	r0, .L32+92
	vdiv.f64	d7, d5, d6
.LPIC43:
	add	r0, pc
	vstr.64	d7, [sp, #88]
	bl	flags(PLT)
	vldr.64	d5, [sp, #80]
	vldr.64	d6, [sp, #80]
	ldr	r0, .L32+96
	vdiv.f64	d7, d5, d6
.LPIC44:
	add	r0, pc
	vstr.64	d7, [sp, #88]
	bl	flags(PLT)
	vldr.64	d7, [sp, #64]
	vldr.64	d6, [sp, #72]
	ldr	r0, .L32+100
	vadd.f64	d7, d7, d6
.LPIC45:
	add	r0, pc
	vstr.64	d7, [sp, #88]
	bl	flags(PLT)
	movs	r0, #0
	add	sp, sp, #212
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L33:
	.align	2
.L32:
	.word	.LANCHOR0-(.LPIC11+4)
	.word	.LANCHOR1-(.LPIC12+4)
	.word	.LC7-(.LPIC13+4)
	.word	.LC9-(.LPIC16+4)
	.word	.LC8-(.LPIC14+4)
	.word	.LC10-(.LPIC18+4)
	.word	.LC11-(.LPIC19+4)
	.word	.LC12-(.LPIC21+4)
	.word	.LC13-(.LPIC23+4)
	.word	.LC14-(.LPIC25+4)
	.word	.LC15-(.LPIC27+4)
	.word	.LC1-(.LPIC28+4)
	.word	.LC16-(.LPIC29+4)
	.word	.LC17-(.LPIC30+4)
	.word	.LC18-(.LPIC31+4)
	.word	.LC19-(.LPIC32+4)
	.word	.LC20-(.LPIC33+4)
	.word	.LC21-(.LPIC34+4)
	.word	.LC22-(.LPIC36+4)
	.word	.LC24-(.LPIC40+4)
	.word	.LC23-(.LPIC39+4)
	.word	.LC25-(.LPIC41+4)
	.word	.LC26-(.LPIC42+4)
	.word	.LC27-(.LPIC43+4)
	.word	.LC28-(.LPIC44+4)
	.word	.LC29-(.LPIC45+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC30:
	.ascii	"-0.1\000"
	.align	2
.LC31:
	.ascii	"1e400\000"
	.align	2
.LC32:
	.ascii	"-1e400\000"
	.align	2
.LC33:
	.ascii	"1e-400\000"
	.align	2
.LC34:
	.ascii	"-1e-400\000"
	.align	2
.LC35:
	.ascii	"1e-310\000"
	.align	2
.LC36:
	.ascii	"3.5e38\000"
	.align	2
.LC37:
	.ascii	"16777217\000"
	.align	2
.LC38:
	.ascii	"9007199254740993\000"
	.align	2
.LC39:
	.ascii	"nan(123)\000"
	.align	2
.LC40:
	.ascii	"-nan(0x7ffff)\000"
	.align	2
.LC41:
	.ascii	"nan(077)\000"
	.align	2
.LC42:
	.ascii	"nan(12z)\000"
	.align	2
.LC43:
	.ascii	"nearest\000"
	.align	2
.LC44:
	.ascii	"down\000"
	.align	2
.LC45:
	.ascii	"up\000"
	.align	2
.LC46:
	.ascii	"zero\000"
	.section	.rodata
	.align	3
	.set	.LANCHOR1,. + 0
	.type	modes, %object
	.size	modes, 16
modes:
	.word	0
	.word	8388608
	.word	4194304
	.word	12582912
	.type	out.0, %object
	.size	out.0, 64
out.0:
	.word	0
	.word	1069547520
	.word	0
	.word	-1077936128
	.word	0
	.word	1074003968
	.word	0
	.word	-1073479680
	.word	-400107883
	.word	1041313291
	.word	-400107883
	.word	-1106170357
	.word	343597384
	.word	1083129774
	.word	0
	.word	1076363264
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	names, %object
	.size	names, 16
names:
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.type	in.1, %object
	.size	in.1, 60
in.1:
	.word	.LC12
	.word	.LC30
	.word	.LC11
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
