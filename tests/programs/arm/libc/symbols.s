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
	.file	"symbols.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	add, %function
add:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #1
	bx	lr
	.size	add, .-add
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	twice, %function
twice:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r0, r0, #1
	bx	lr
	.size	twice, .-twice
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	square, %function
square:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mul	r0, r0, r0
	bx	lr
	.size	square, .-square
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	choose, %function
choose:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L6
.LPIC0:
	add	r0, pc
	bx	lr
.L7:
	.align	2
.L6:
	.word	second-(.LPIC0+4)
	.size	choose, .-choose
	.global	chosen
	.type	chosen, %gnu_indirect_function
	.thumb_set chosen,choose
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	second, %function
second:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	vpush.64	{d8}
	vmov	s16, r0	@ int
	mov	r0, r1
	vcvt.f64.s32	d8, s16
	vmul.f64	d8, d8, d0
	bl	strlen(PLT)
	vmov	s0, r0	@ int
	vcvt.f64.u32	d0, s0
	vadd.f64	d0, d0, d8
	vldm	sp!, {d8}
	pop	{r3, pc}
	.size	second, .-second
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	first, %function
first:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	vpush.64	{d8}
	vmov	s16, r0	@ int
	mov	r0, r1
	vcvt.f64.s32	d8, s16
	vadd.f64	d8, d8, d0
	bl	strlen(PLT)
	vmov	s0, r0	@ int
	vcvt.f64.u32	d0, s0
	vadd.f64	d0, d0, d8
	vldm	sp!, {d8}
	pop	{r3, pc}
	.size	first, .-first
	.align	1
	.p2align 2,,3
	.weak	given
	.syntax unified
	.thumb
	.thumb_func
	.type	given, %function
given:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #7
	bx	lr
	.size	given, .-given
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"a\000"
	.align	2
.LC1:
	.ascii	"early %g\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	early, %function
early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, .L15
	movs	r0, #1
	push	{r4, lr}
	vmov.f64	d0, #2.0e+0
.LPIC1:
	add	r1, pc
	bl	chosen(PLT)
	ldr	r0, .L15+4
	pop	{r4, lr}
	vmov	r2, r3, d0
.LPIC2:
	add	r0, pc
	b	printf(PLT)
.L16:
	.align	2
.L15:
	.word	.LC0-(.LPIC1+4)
	.word	.LC1-(.LPIC2+4)
	.size	early, .-early
	.section	.init_array,"aw"
	.align	2
	.word	early
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC3:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC4:
	.ascii	"%d\012\000"
	.align	2
.LC5:
	.ascii	"ab\000"
	.align	2
.LC6:
	.ascii	"abc\000"
	.align	2
.LC7:
	.ascii	"%g %g\012\000"
	.section	.text.startup
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r8, .L33
	ldr	r2, .L33+4
	sub	sp, sp, #12
	ldr	r3, .L33+8
.LPIC3:
	add	r8, pc
	ldr	r2, [r8, r2]
	ldr	r6, [r8, r3]
	cmp	r2, r6
	bcs	.L18
	subs	r6, r6, #1
	ldr	r5, .L33+12
	subs	r6, r6, r2
	movs	r4, #0
	add	r9, r2, #4
.LPIC4:
	add	r5, pc
	lsrs	r6, r6, #5
	adds	r6, r6, #1
	lsls	r7, r6, #3
.L19:
	ldr	r3, [r9, r4, lsl #2]
	movs	r0, #3
	blx	r3
	ldr	r3, [r5]
	adds	r4, r4, #8
	adds	r2, r0, r3
	cmp	r4, r7
	str	r2, [r5]
	bne	.L19
	mov	r1, r6
.L20:
	ldr	r3, .L33+16
	ldr	r0, .L33+20
	ldr	r3, [r8, r3]
	ldr	r0, [r8, r0]
	subs	r3, r3, r0
	ldr	r0, .L33+24
	asrs	r3, r3, #5
.LPIC7:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L33+28
.LPIC8:
	add	r3, pc
	ldr	r4, [r3]
	bl	given(PLT)
	ldr	r1, .L33+32
	mov	r5, r0
	ldr	r2, .L33+36
	clz	r3, r4
	ldr	r0, .L33+40
	lsrs	r3, r3, #5
	ldr	r4, [r8, r1]
.LPIC9:
	add	r0, pc
	ldr	r2, [r8, r2]
	clz	r1, r4
	str	r5, [sp]
	clz	r2, r2
	lsrs	r1, r1, #5
	lsrs	r2, r2, #5
	bl	printf(PLT)
	cbz	r4, .L23
	movs	r0, #1
	bl	missing(PLT)
	mov	r1, r0
	ldr	r0, .L33+44
.LPIC10:
	add	r0, pc
	bl	printf(PLT)
.L23:
	ldr	r1, .L33+48
	movs	r0, #3
	vmov.f64	d0, #2.5e+0
.LPIC11:
	add	r1, pc
	bl	chosen(PLT)
	ldr	r3, .L33+52
	vmov.f64	d7, d0
	ldr	r1, .L33+56
.LPIC12:
	add	r3, pc
	movs	r0, #4
.LPIC13:
	add	r1, pc
	vmov.f64	d0, #5.0e-1
	vmov	r4, r5, d7
	ldr	r3, [r3, #4]
	blx	r3
	ldr	r0, .L33+60
	vstr.64	d0, [sp]
.LPIC14:
	add	r0, pc
	mov	r2, r4
	mov	r3, r5
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L18:
	ldr	r3, .L33+64
	movs	r1, #0
.LPIC6:
	add	r3, pc
	ldr	r2, [r3]
	b	.L20
.L34:
	.align	2
.L33:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC3+4)
	.word	__start_commands(GOT)
	.word	__stop_commands(GOT)
	.word	.LANCHOR0-(.LPIC4+4)
	.word	__stop_nothing(GOT)
	.word	__start_nothing(GOT)
	.word	.LC2-(.LPIC7+4)
	.word	.LANCHOR1-(.LPIC8+4)
	.word	missing(GOT)
	.word	absent(GOT)
	.word	.LC3-(.LPIC9+4)
	.word	.LC4-(.LPIC10+4)
	.word	.LC5-(.LPIC11+4)
	.word	.LANCHOR1-(.LPIC12+4)
	.word	.LC6-(.LPIC13+4)
	.word	.LC7-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.size	main, .-main
	.global	pointer
	.global	kept
	.section	.rodata.str1.4
	.align	2
.LC8:
	.ascii	"square\000"
	.align	2
.LC9:
	.ascii	"twice\000"
	.global	between
	.align	2
.LC10:
	.ascii	"add\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	between, %object
	.size	between, 4
between:
	.word	5
	.section	.data.rel,"aw"
	.align	2
	.set	.LANCHOR1,. + 0
	.type	kept, %object
	.size	kept, 4
kept:
	.word	missing
	.type	pointer, %object
	.size	pointer, 4
pointer:
	.word	chosen
	.section	commands,"aw"
	.align	5
	.type	square_entry, %object
	.size	square_entry, 32
square_entry:
	.word	.LC8
	.word	square
	.space	24
	.type	twice_entry, %object
	.size	twice_entry, 32
twice_entry:
	.word	.LC9
	.word	twice
	.space	24
	.type	add_entry, %object
	.size	add_entry, 32
add_entry:
	.word	.LC10
	.word	add
	.space	24
	.weak	absent
	.weak	__start_nothing
	.weak	__stop_nothing
	.weak	missing
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
