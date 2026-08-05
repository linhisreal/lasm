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
	.file	"scan.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%s: %d %d\000"
	.align	2
.LC1:
	.ascii	" nan\000"
	.align	2
.LC2:
	.ascii	" %.17g %a %.9g\000"
	.align	2
.LC3:
	.ascii	"\000"
	.align	2
.LC4:
	.ascii	" %.15Lg\012\000"
	.align	2
.LC5:
	.ascii	"-12.75abc\000"
	.align	2
.LC6:
	.ascii	"%g\012\000"
	.align	2
.LC7:
	.ascii	"%d, %d %i\000"
	.align	2
.LC8:
	.ascii	"12, -34 0x1f\000"
	.align	2
.LC9:
	.ascii	"%d\000"
	.align	2
.LC10:
	.ascii	" %d %d %d\012\000"
	.align	2
.LC11:
	.ascii	"%[a-z]-%2d: %f%% %n%15s\000"
	.align	2
.LC12:
	.ascii	"part-07: 98.5% done\000"
	.align	2
.LC13:
	.ascii	" %s %d %g %d %s\012\000"
	.align	2
.LC14:
	.ascii	"%o %x %hd %hhd %ld\000"
	.align	2
.LC15:
	.ascii	"077 ff 70000 300 -5\000"
	.align	2
.LC16:
	.ascii	" %d %d %d %d %ld\012\000"
	.align	2
.LC17:
	.ascii	"%lld%lf%Lf%*d\000"
	.align	2
.LC18:
	.ascii	"-9223372036854775808 1e-3 2.5e10 7\000"
	.align	2
.LC19:
	.ascii	" %lld %g %Lg\012\000"
	.align	2
.LC20:
	.ascii	"x\000"
	.align	2
.LC21:
	.ascii	"%d %d\000"
	.align	2
.LC22:
	.ascii	"5 x\000"
	.align	2
.LC23:
	.ascii	"%lf\000"
	.align	2
.LC24:
	.ascii	"1e+\000"
	.align	2
.LC25:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC26:
	.ascii	"%3c\000"
	.align	2
.LC27:
	.ascii	"a b\000"
	.align	2
.LC28:
	.ascii	" %s\012\000"
	.align	2
.LC29:
	.ascii	"%[^=]=%[][v]%s\000"
	.align	2
.LC30:
	.ascii	"key=[v]alue\000"
	.align	2
.LC31:
	.ascii	" %s %s %s\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r9, .L13
	vpush.64	{d8}
	sub	sp, sp, #116
	ldr	r10, .L13+4
.LPIC0:
	add	r9, pc
	ldr	fp, .L13+8
	sub	r6, r9, #4
	ldr	r3, .L13+12
.LPIC2:
	add	r10, pc
.LPIC4:
	add	fp, pc
	add	r9, r9, #112
.LPIC6:
	add	r3, pc
	add	r8, sp, #96
	str	r3, [sp, #20]
	b	.L6
.L12:
	ldr	r0, .L13+16
.LPIC5:
	add	r0, pc
	bl	puts(PLT)
.L3:
	cmp	r6, r9
	beq	.L10
.L6:
	ldr	r4, [r6, #4]!
	bl	__errno_location(PLT)
	mov	r3, r0
	mov	r1, r8
	movs	r7, #0
	mov	r0, r4
	str	r7, [r3]
	bl	strtod(PLT)
	vmov.f64	d8, d0
	bl	__errno_location(PLT)
	mov	r3, r0
	ldr	r2, [sp, #96]
	mov	r1, r4
	mov	r0, r10
	ldr	r5, [r3]
	subs	r2, r2, r4
	mov	r3, r5
	bl	printf(PLT)
	vcmp.f64	d8, d8
	mov	r1, r7
	mov	r0, r4
	vmrs	APSR_nzcv, FPSCR
	bne	.L11
	bl	strtof(PLT)
	vcvt.f64.f32	d0, s0
	vmov	r2, r3, d8
	mov	r0, fp
	vstr.64	d8, [sp]
	vstr.64	d0, [sp, #8]
	bl	printf(PLT)
	mov	r1, r5
	mov	r0, r4
	cmp	r5, #0
	bne	.L12
	bl	strtold(PLT)
	ldr	r0, [sp, #20]
	vmov	r2, r3, d0
	bl	printf(PLT)
	cmp	r6, r9
	bne	.L6
.L10:
	ldr	r0, .L13+20
	add	r7, sp, #32
	ldr	r6, .L13+24
	add	r9, sp, #36
.LPIC7:
	add	r0, pc
	movs	r4, #0
	bl	atof(PLT)
	ldr	r0, .L13+28
	vmov	r2, r3, d0
.LPIC11:
	add	r6, pc
.LPIC8:
	add	r0, pc
	add	r5, sp, #80
	bl	printf(PLT)
	ldr	r1, .L13+32
	ldr	r0, .L13+36
	mov	r2, r7
	strd	r4, r4, [sp, #92]
	add	r3, sp, #40
.LPIC9:
	add	r1, pc
	str	r3, [sp]
.LPIC10:
	add	r0, pc
	mov	r3, r9
	strd	r4, r4, [r8, #4]
	add	r10, sp, #64
	str	r4, [r8, #12]
	strd	r4, r4, [sp, #32]
	str	r4, [sp, #40]
	str	r4, [sp, #80]
	strd	r4, r4, [sp, #84]
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	ldr	r0, .L13+40
	ldrd	r2, r3, [sp, #36]
.LPIC12:
	add	r0, pc
	ldr	r1, [sp, #32]
	bl	printf(PLT)
	ldr	r1, .L13+44
	ldr	r0, .L13+48
	mov	r2, r5
	add	r3, sp, #44
.LPIC13:
	add	r1, pc
	str	r3, [sp, #4]
.LPIC14:
	add	r0, pc
	add	r3, sp, #52
	str	r8, [sp, #8]
	str	r3, [sp]
	mov	r3, r7
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	vldr.32	s14, [sp, #52]
	ldr	r0, .L13+52
	mov	r1, r5
	ldr	r3, [sp, #44]
	vcvt.f64.f32	d7, s14
	ldr	r2, [sp, #32]
	str	r3, [sp, #8]
.LPIC16:
	add	r0, pc
	str	r8, [sp, #12]
	vstr.64	d7, [sp]
	bl	printf(PLT)
	ldr	r1, .L13+56
	ldr	r0, .L13+60
	mov	r2, r7
	add	r3, sp, #48
.LPIC17:
	add	r1, pc
	str	r3, [sp, #8]
.LPIC18:
	add	r0, pc
	add	r3, sp, #29
	str	r3, [sp, #4]
	add	r3, sp, #30
	str	r3, [sp]
	mov	r3, r9
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	ldr	r3, [sp, #48]
	ldr	r0, .L13+64
	str	r3, [sp, #4]
	ldrsb	r3, [sp, #29]
.LPIC20:
	add	r0, pc
	ldrd	r1, r2, [sp, #32]
	str	r3, [sp]
	ldrsh	r3, [sp, #30]
	bl	printf(PLT)
	ldr	r1, .L13+68
	ldr	r0, .L13+72
	add	r2, sp, #56
	add	r3, sp, #72
.LPIC21:
	add	r1, pc
	str	r3, [sp]
.LPIC22:
	add	r0, pc
	mov	r3, r10
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	ldr	r0, .L13+76
	ldrd	r2, [sp, #72]
	strd	r2, [sp, #8]
	ldrd	r2, [sp, #64]
	strd	r2, [sp]
.LPIC24:
	add	r0, pc
	ldrd	r2, [sp, #56]
	bl	printf(PLT)
	ldr	r0, .L13+80
	mov	r2, r7
	mov	r1, r6
.LPIC26:
	add	r0, pc
	bl	sscanf(PLT)
	mov	fp, r0
	ldr	r0, .L13+84
	mov	r2, r7
	mov	r1, r6
.LPIC28:
	add	r0, pc
	bl	sscanf(PLT)
	mov	r2, r7
	ldr	r1, .L13+88
	mov	r7, r0
	ldr	r0, .L13+92
	mov	r3, r9
.LPIC29:
	add	r1, pc
.LPIC30:
	add	r0, pc
	bl	sscanf(PLT)
	ldr	r1, .L13+96
	mov	r9, r0
	ldr	r0, .L13+100
	mov	r2, r10
.LPIC31:
	add	r1, pc
.LPIC32:
	add	r0, pc
	bl	sscanf(PLT)
	str	r0, [sp]
	ldr	r0, .L13+104
	mov	r3, r9
	mov	r2, r7
	mov	r1, fp
.LPIC33:
	add	r0, pc
	add	r7, sp, #104
	bl	printf(PLT)
	ldr	r1, .L13+108
	ldr	r0, .L13+112
	mov	r2, r5
.LPIC34:
	add	r1, pc
	strb	r4, [sp, #83]
.LPIC35:
	add	r0, pc
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	ldr	r0, .L13+116
	mov	r1, r5
.LPIC37:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L13+120
	ldr	r0, .L13+124
	mov	r3, r8
	mov	r2, r5
.LPIC38:
	add	r1, pc
	str	r7, [sp]
.LPIC39:
	add	r0, pc
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	ldr	r0, .L13+128
	mov	r3, r7
	mov	r2, r8
	mov	r1, r5
.LPIC41:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	add	sp, sp, #116
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L11:
	ldr	r0, .L13+132
.LPIC3:
	add	r0, pc
	bl	puts(PLT)
	b	.L3
.L14:
	.align	2
.L13:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC0-(.LPIC2+4)
	.word	.LC2-(.LPIC4+4)
	.word	.LC4-(.LPIC6+4)
	.word	.LC3-(.LPIC5+4)
	.word	.LC5-(.LPIC7+4)
	.word	.LC9-(.LPIC11+4)
	.word	.LC6-(.LPIC8+4)
	.word	.LC7-(.LPIC9+4)
	.word	.LC8-(.LPIC10+4)
	.word	.LC10-(.LPIC12+4)
	.word	.LC11-(.LPIC13+4)
	.word	.LC12-(.LPIC14+4)
	.word	.LC13-(.LPIC16+4)
	.word	.LC14-(.LPIC17+4)
	.word	.LC15-(.LPIC18+4)
	.word	.LC16-(.LPIC20+4)
	.word	.LC17-(.LPIC21+4)
	.word	.LC18-(.LPIC22+4)
	.word	.LC19-(.LPIC24+4)
	.word	.LC3-(.LPIC26+4)
	.word	.LC20-(.LPIC28+4)
	.word	.LC21-(.LPIC29+4)
	.word	.LC22-(.LPIC30+4)
	.word	.LC23-(.LPIC31+4)
	.word	.LC24-(.LPIC32+4)
	.word	.LC25-(.LPIC33+4)
	.word	.LC26-(.LPIC34+4)
	.word	.LC27-(.LPIC35+4)
	.word	.LC28-(.LPIC37+4)
	.word	.LC29-(.LPIC38+4)
	.word	.LC30-(.LPIC39+4)
	.word	.LC31-(.LPIC41+4)
	.word	.LC1-(.LPIC3+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC32:
	.ascii	"0\000"
	.align	2
.LC33:
	.ascii	"-0\000"
	.align	2
.LC34:
	.ascii	" 1.5x\000"
	.align	2
.LC35:
	.ascii	"0x1.8p3\000"
	.align	2
.LC36:
	.ascii	"0x.p1\000"
	.align	2
.LC37:
	.ascii	"infinity\000"
	.align	2
.LC38:
	.ascii	"-inF\000"
	.align	2
.LC39:
	.ascii	"nan\000"
	.align	2
.LC40:
	.ascii	".\000"
	.align	2
.LC41:
	.ascii	"-.5e2\000"
	.align	2
.LC42:
	.ascii	"1e400\000"
	.align	2
.LC43:
	.ascii	"1e-400\000"
	.align	2
.LC44:
	.ascii	"2.4703282292062327e-324\000"
	.align	2
.LC45:
	.ascii	"2.4703282292062328e-324\000"
	.align	2
.LC46:
	.ascii	"2.2250738585072011e-308\000"
	.align	2
.LC47:
	.ascii	"1.7976931348623157e308\000"
	.align	2
.LC48:
	.ascii	"9007199254740993\000"
	.align	2
.LC49:
	.ascii	"9007199254740993.00000000000000000000000000000001\000"
	.align	2
.LC50:
	.ascii	"3.1415926535897932384626433832795\000"
	.align	2
.LC51:
	.ascii	"16777217\000"
	.align	2
.LC52:
	.ascii	"16777217.0000000000001\000"
	.align	2
.LC53:
	.ascii	"3.4028235677973366e38\000"
	.align	2
.LC54:
	.ascii	"1.4e-45\000"
	.align	2
.LC55:
	.ascii	"0x1.fffffefp0\000"
	.align	2
.LC56:
	.ascii	"123456789012345678901234567890\000"
	.align	2
.LC57:
	.ascii	"0.1\000"
	.align	2
.LC58:
	.ascii	"1e23\000"
	.align	2
.LC59:
	.ascii	"8.5e-5\000"
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	numbers, %object
	.size	numbers, 116
numbers:
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC24
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	.LC55
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	.LC59
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
