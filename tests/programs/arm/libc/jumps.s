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
	.file	"jumps.c"
	.text
	.align	1
	.p2align 2,,3
	.global	leave
	.syntax unified
	.thumb
	.thumb_func
	.type	leave, %function
leave:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r1, r0
	ldr	r3, .L4
.LPIC0:
	add	r3, pc
	mov	r0, r3
	ldr	r3, [r3]
	adds	r3, r3, #1
	str	r3, [r0], #8
	bl	siglongjmp(PLT)
.L5:
	.align	2
.L4:
	.word	.LANCHOR0-(.LPIC0+4)
	.size	leave, .-leave
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d\000"
	.text
	.align	1
	.p2align 2,,3
	.global	climb
	.syntax unified
	.thumb
	.thumb_func
	.type	climb, %function
climb:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r3, r0
	ldr	r2, .L10
	sub	sp, sp, #68
	mov	r5, r1
.LPIC3:
	add	r2, pc
	mov	r4, r0
	movs	r1, #64
	mov	r0, sp
	bl	snprintf(PLT)
	ldrb	r2, [sp]	@ zero_extendqisi2
	vldr.64	d6, [r5]
	sub	r3, r2, #48
	vmov	s14, r3	@ int
	vcvt.f64.s32	d7, s14
	vadd.f64	d7, d7, d6
	vstr.64	d7, [r5]
	cbz	r4, .L9
	mov	r1, r5
	subs	r0, r4, #1
	bl	climb(PLT)
	ldrb	r3, [sp]	@ zero_extendqisi2
	add	r0, r0, r3
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, pc}
.L9:
	ldr	r0, .L10+4
	movs	r1, #42
.LPIC4:
	add	r0, pc
	add	r0, r0, #520
	bl	longjmp(PLT)
.L11:
	.align	2
.L10:
	.word	.LC0-(.LPIC3+4)
	.word	.LANCHOR0-(.LPIC4+4)
	.size	climb, .-climb
	.align	1
	.p2align 2,,3
	.global	keep
	.syntax unified
	.thumb
	.thumb_func
	.type	keep, %function
keep:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	vpush.64	{d8}
	sub	sp, sp, #56
	strd	r0, r1, [sp, #32]
	ldr	r0, .L19
	strd	r2, r3, [sp, #40]
	movs	r2, #0
.LPIC5:
	add	r0, pc
	movs	r3, #0
	add	r0, r0, #520
	strd	r2, [sp, #48]
	vstr.64	d0, [sp]
	vstr.64	d1, [sp, #8]
	vstr.64	d2, [sp, #16]
	vstr.64	d3, [sp, #24]
	bl	_setjmp(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L18
.L15:
	vldr.64	d7, [sp, #8]
	vmov.f64	d1, #4.0e+0
	vldr.64	d6, [sp]
	ldr	r2, [sp, #40]
	vadd.f64	d0, d7, d7
	vmov.f64	d7, #3.0e+0
	vldr.64	d8, [sp, #24]
	rsb	r2, r2, r2, lsl #3
	vmov	s6, r2	@ int
	ldr	r2, [sp, #44]
	vadd.f64	d0, d0, d6
	vldr.64	d6, [sp, #16]
	ldr	r3, [sp, #32]
	vcvt.f64.s32	d3, s6
	lsls	r2, r2, #3
	vmov	s8, r2	@ int
	vmla.f64	d0, d6, d7
	ldr	r2, [sp, #36]
	add	r3, r3, r3, lsl #2
	vmov	s4, r3	@ int
	movs	r3, #6
	vcvt.f64.s32	d4, s8
	vcvt.f64.s32	d2, s4
	vmov	s15, r4	@ int
	vmla.f64	d0, d8, d1
	vldr.64	d5, [sp, #48]
	mul	r2, r3, r2
	vcvt.f64.s32	d7, s15
	vmov	s13, r2	@ int
	vcvt.f64.s32	d6, s13
	vadd.f64	d0, d0, d2
	vadd.f64	d0, d0, d6
	vadd.f64	d0, d0, d3
	vadd.f64	d0, d0, d4
	vadd.f64	d0, d0, d7
	vadd.f64	d0, d0, d5
	add	sp, sp, #56
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, pc}
.L18:
	add	r1, sp, #48
	movs	r0, #9
	bl	climb(PLT)
	b	.L15
.L20:
	.align	2
.L19:
	.word	.LANCHOR0-(.LPIC5+4)
	.size	keep, .-keep
	.align	1
	.p2align 2,,3
	.global	fail
	.syntax unified
	.thumb
	.thumb_func
	.type	fail, %function
fail:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r1, r0
	ldr	r3, .L24
	cmp	r0, #2
.LPIC6:
	add	r3, pc
	ldr	r2, [r3, #1032]
	add	r2, r2, #1
	str	r2, [r3, #1032]
	bgt	.L22
	add	r0, r3, #1040
	bl	_longjmp(PLT)
.L22:
	add	r0, r3, #520
	bl	longjmp(PLT)
.L25:
	.align	2
.L24:
	.word	.LANCHOR0-(.LPIC6+4)
	.size	fail, .-fail
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"%g\012\000"
	.align	2
.LC2:
	.ascii	"outer %d\012\000"
	.align	2
.LC3:
	.ascii	"  inner %d turn %d\012\000"
	.align	2
.LC4:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC5:
	.ascii	"signal %d seen %d\012\000"
	.align	2
.LC6:
	.ascii	"done\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #6
	vmov.f64	d3, #4.5e+0
	sub	sp, sp, #8
	vmov.f64	d2, #3.5e+0
	vmov.f64	d1, #2.5e+0
	movs	r3, #8
	movs	r2, #7
	movs	r0, #5
	vmov.f64	d0, #1.5e+0
	bl	keep(PLT)
	ldr	r0, .L39
	vmov	r2, r3, d0
.LPIC10:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L39+4
	movs	r3, #0
	str	r3, [sp]
.LPIC11:
	add	r0, pc
	add	r0, r0, #520
	bl	setjmp(PLT)
	mov	r4, r0
	ldr	r0, .L39+8
	mov	r1, r4
.LPIC12:
	add	r0, pc
	bl	printf(PLT)
	cmp	r4, #4
	ble	.L35
	ldr	r0, .L39+12
	movs	r3, #0
	str	r3, [sp, #4]
.LPIC15:
	add	r0, pc
	add	r0, r0, #520
	bl	setjmp(PLT)
	ldr	r3, [sp, #4]
	mov	r1, r0
	adds	r2, r3, #1
	str	r2, [sp, #4]
	cbz	r3, .L36
	ldr	r4, .L39+16
	ldr	r0, .L39+20
.LPIC17:
	add	r4, pc
	ldr	r2, [sp, #4]
.LPIC18:
	add	r0, pc
	ldr	r3, [r4, #1032]
	bl	printf(PLT)
	ldr	r1, .L39+24
	movs	r0, #10
.LPIC19:
	add	r1, pc
	bl	signal(PLT)
	movs	r1, #1
	add	r0, r4, #8
	bl	__sigsetjmp(PLT)
	ldr	r4, .L39+28
	mov	r1, r0
	ldr	r0, .L39+32
.LPIC21:
	add	r4, pc
.LPIC22:
	add	r0, pc
	ldr	r2, [r4]
	bl	printf(PLT)
	ldr	r3, [r4]
	cmp	r3, #2
	ble	.L37
.L31:
	ldr	r0, .L39+36
	movs	r1, #0
.LPIC24:
	add	r0, pc
	adds	r0, r0, #8
	bl	__sigsetjmp(PLT)
	cbz	r0, .L38
	ldr	r0, .L39+40
.LPIC26:
	add	r0, pc
	bl	puts(PLT)
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L37:
	movs	r0, #10
	bl	raise(PLT)
	b	.L31
.L36:
	ldr	r2, .L39+44
	mov	r1, r3
.LPIC16:
	add	r2, pc
	add	r0, r2, #520
	bl	longjmp(PLT)
.L35:
	ldr	r0, .L39+48
.LPIC13:
	add	r0, pc
	add	r0, r0, #1040
	bl	_setjmp(PLT)
	ldr	r3, [sp]
	mov	r1, r0
	ldr	r0, .L39+52
	adds	r3, r3, #1
	str	r3, [sp]
	ldr	r2, [sp]
.LPIC14:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, [sp]
	bl	fail(PLT)
.L38:
	ldr	r0, .L39+56
	movs	r1, #7
.LPIC25:
	add	r0, pc
	adds	r0, r0, #8
	bl	__longjmp_chk(PLT)
.L40:
	.align	2
.L39:
	.word	.LC1-(.LPIC10+4)
	.word	.LANCHOR0-(.LPIC11+4)
	.word	.LC2-(.LPIC12+4)
	.word	.LANCHOR0-(.LPIC15+4)
	.word	.LANCHOR0-(.LPIC17+4)
	.word	.LC4-(.LPIC18+4)
	.word	leave-(.LPIC19+4)
	.word	.LANCHOR0-(.LPIC21+4)
	.word	.LC5-(.LPIC22+4)
	.word	.LANCHOR0-(.LPIC24+4)
	.word	.LC6-(.LPIC26+4)
	.word	.LANCHOR0-(.LPIC16+4)
	.word	.LANCHOR0-(.LPIC13+4)
	.word	.LC3-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC25+4)
	.size	main, .-main
	.global	seen
	.global	around
	.global	depth
	.global	inner
	.global	outer
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	seen, %object
	.size	seen, 4
seen:
	.space	4
	.space	4
	.type	around, %object
	.size	around, 512
around:
	.space	512
	.type	outer, %object
	.size	outer, 512
outer:
	.space	512
	.type	depth, %object
	.size	depth, 4
depth:
	.space	4
	.space	4
	.type	inner, %object
	.size	inner, 512
inner:
	.space	512
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
