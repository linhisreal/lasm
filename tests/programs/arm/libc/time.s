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
	.file	"time.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d %d\012\000"
	.align	2
.LC1:
	.ascii	"%d\000"
	.align	2
.LC2:
	.ascii	" %d %d\012\000"
	.align	2
.LC3:
	.ascii	"%d %g\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r4, #0
	sub	sp, sp, #36
	add	r0, sp, #4
	add	r6, sp, #8
	str	r4, [sp, #4]
	bl	time(PLT)
	ldr	r3, [sp, #4]
	mov	r1, r0
	mov	r2, #61696
	movt	r2, 25939
	subs	r1, r3, r1
	ldr	r0, .L12
	clz	r1, r1
	cmp	r3, r2
	ite	le
	movle	r2, #0
	movgt	r2, #1
	lsrs	r1, r1, #5
.LPIC0:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, r6
	mov	r0, r4
	bl	clock_gettime(PLT)
	mov	r1, r0
	ldr	r0, .L12+4
.LPIC1:
	add	r0, pc
	bl	printf(PLT)
	ldrd	r3, r1, [sp, #4]
	cmp	r1, r3
	it	lt
	movlt	r1, r4
	blt	.L2
	adds	r3, r3, #5
	cmp	r1, r3
	ite	gt
	movgt	r1, #0
	movle	r1, #1
.L2:
	ldr	r2, [sp, #12]
	movw	r3, #51711
	movt	r3, 15258
	ldr	r0, .L12+8
	cmp	r2, r3
	ite	hi
	movhi	r2, #0
	movls	r2, #1
.LPIC2:
	add	r0, pc
	bl	printf(PLT)
	movs	r1, #0
	add	r0, sp, #24
	bl	gettimeofday(PLT)
	mov	r1, r0
	ldr	r0, .L12+12
.LPIC3:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #8]
	cmp	r1, r2
	it	lt
	movlt	r1, #0
	blt	.L3
	adds	r2, r2, #5
	cmp	r1, r2
	ite	gt
	movgt	r1, #0
	movle	r1, #1
.L3:
	ldr	r2, [sp, #28]
	movw	r3, #16959
	movt	r3, 15
	ldr	r0, .L12+16
	cmp	r2, r3
	mov	r4, #200
	mov	r7, #0
	add	r5, sp, #16
	ite	hi
	movhi	r2, #0
	movls	r2, #1
.LPIC4:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, r6
	movs	r0, #1
	bl	clock_gettime(PLT)
.L6:
	mov	r1, r5
	movs	r0, #1
	bl	clock_gettime(PLT)
	ldr	r3, [sp, #8]
	ldr	r2, [sp, #16]
	cmp	r2, r3
	it	lt
	addlt	r7, r7, #1
	blt	.L5
	bne	.L5
	ldr	r3, [sp, #12]
	ldr	r2, [sp, #20]
	cmp	r2, r3
	it	lt
	addlt	r7, r7, #1
.L5:
	ldm	r5, {r0, r1}
	subs	r4, r4, #1
	stm	r6, {r0, r1}
	bne	.L6
	mov	r1, r6
	movs	r0, #99
	bl	clock_gettime(PLT)
	ldr	r3, .L12+20
	mov	r2, r0
	mov	r1, r7
.LPIC5:
	add	r3, pc
	mov	r0, r3
	mov	r7, r3
	bl	printf(PLT)
	bl	clock(PLT)
	mov	r5, r0
	bl	clock(PLT)
	mov	r3, r0
	subs	r3, r3, r5
	mvns	r1, r5
	movw	r2, #16959
	movt	r2, 15
	cmp	r3, r2
	mov	r0, r7
	ite	gt
	movgt	r2, #0
	movle	r2, #1
	lsrs	r1, r1, #31
	bl	printf(PLT)
	movs	r1, #1
	mov	r0, r6
	bl	timespec_get(PLT)
	ldr	r1, [sp, #4]
	mov	r5, r0
	add	r0, r1, #90
	bl	difftime(PLT)
	vmov	r2, r3, d0
	ldr	r0, .L12+24
	mov	r1, r5
.LPIC7:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L13:
	.align	2
.L12:
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.word	.LC2-(.LPIC2+4)
	.word	.LC1-(.LPIC3+4)
	.word	.LC2-(.LPIC4+4)
	.word	.LC0-(.LPIC5+4)
	.word	.LC3-(.LPIC7+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
