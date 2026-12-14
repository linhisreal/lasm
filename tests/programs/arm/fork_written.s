# exit: 0
	.arch armv7-a
	.fpu vfpv3-d16
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 1
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"written.c"
	.text
	.syntax divided
	.text
.arm
.balign 4
.globl one
one: add r0, r0, #1
bx lr
.globl one_end
one_end:
.globl two
two: add r0, r0, r0
add r0, r0, #2
bx lr
.globl two_end
two_end:

	.arm
	.syntax unified
	.align	2
	.global	fixed
	.syntax unified
	.arm
	.type	fixed, %function
fixed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r0, r0, r0, lsl #1
	add	r0, r0, #1
	bx	lr
	.size	fixed, .-fixed
	.global	__clear_cache
	.align	2
	.syntax unified
	.arm
	.type	put, %function
put:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	r5, r2, r1
	mov	r2, r5
	bl	memcpy(PLT)
	add	r1, r4, r5
	mov	r0, r4
	bl	__clear_cache(PLT)
	pop	{r4, r5, r6, pc}
	.size	put, .-put
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d\012\000"
	.align	2
.LC1:
	.ascii	"mprotect %d\012\000"
	.align	2
.LC2:
	.ascii	"changed %d\012\000"
	.align	2
.LC3:
	.ascii	"child %d %d\012\000"
	.align	2
.LC4:
	.ascii	"child %d %d %d\012\000"
	.align	2
.LC5:
	.ascii	"parent %d %d %d\012\000"
	.text
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #32
	ldr	r7, .L10
.LPIC0:
	add	r7, pc, r7
	ldr	r2, .L10+4
.LPIC11:
	add	r2, pc, r2
	ldr	r3, .L10+8
	ldr	r3, [r2, r3]
	ldr	r3, [r3]
	str	r3, [sp, #28]
	mov	r3, #0
	mov	r8, #0
	str	r8, [sp, #4]
	mvn	r3, #0
	str	r3, [sp]
	mov	r3, #34
	mov	r2, #7
	mov	r1, #8192
	mov	r0, r8
	bl	mmap(PLT)
	mov	r5, r0
	ldr	r3, .L10+12
	ldr	r10, [r7, r3]
	ldr	r3, .L10+16
	ldr	r9, [r7, r3]
	mov	r2, r10
	mov	r1, r9
	bl	put(PLT)
	mov	r0, #5
	blx	r5
	mov	r1, r0
	ldr	r6, .L10+20
.LPIC1:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf(PLT)
	ldr	r4, .L10+24
.LPIC2:
	add	r4, pc, r4
	mov	r2, #7
	mov	r1, #8192
	bic	r0, r4, #4080
	bic	r0, r0, #15
	bl	mprotect(PLT)
	mov	r1, r0
	ldr	r0, .L10+28
.LPIC3:
	add	r0, pc, r0
	bl	printf(PLT)
	mov	r0, #5
	bl	fixed(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	bic	r6, r4, #1
	mov	r2, r10
	mov	r1, r9
	mov	r0, r6
	bl	put(PLT)
	str	r4, [sp, #20]
	ldr	r3, [sp, #20]
	mov	r0, #5
	blx	r3
	mov	r1, r0
	ldr	r0, .L10+32
.LPIC6:
	add	r0, pc, r0
	bl	printf(PLT)
	mov	r0, r8
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L8
	mov	r2, #0
	add	r1, sp, #24
	bl	waitpid(PLT)
	ldr	r4, [sp, #24]
	asr	r4, r4, #8
	mov	r0, #7
	blx	r5
	mov	r5, r0
	ldr	r3, [sp, #20]
	mov	r0, #7
	blx	r3
	mov	r3, r0
	mov	r2, r5
	mov	r1, r4
	ldr	r0, .L10+36
.LPIC9:
	add	r0, pc, r0
	bl	printf(PLT)
	mov	r0, #0
	bl	fflush(PLT)
	ldr	r2, .L10+40
.LPIC10:
	add	r2, pc, r2
	ldr	r3, .L10+8
	ldr	r3, [r2, r3]
	ldr	r2, [r3]
	ldr	r3, [sp, #28]
	eors	r2, r3, r2
	mov	r3, #0
	bne	.L9
	mov	r0, #0
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L8:
	mov	r0, #7
	blx	r5
	mov	r4, r0
	ldr	r3, [sp, #20]
	mov	r0, #7
	blx	r3
	mov	r2, r0
	mov	r1, r4
	ldr	r0, .L10+44
.LPIC7:
	add	r0, pc, r0
	bl	printf(PLT)
	ldr	r3, .L10+48
	ldr	r9, [r7, r3]
	ldr	r3, .L10+52
	ldr	r4, [r7, r3]
	mov	r2, r9
	mov	r1, r4
	mov	r0, r5
	bl	put(PLT)
	add	r8, r5, #4096
	ldr	r3, .L10+12
	ldr	r3, [r7, r3]
	str	r3, [sp, #8]
	ldr	r3, .L10+16
	ldr	r3, [r7, r3]
	str	r3, [sp, #12]
	ldr	r2, [sp, #8]
	mov	r1, r3
	mov	r0, r8
	bl	put(PLT)
	mov	r2, r9
	mov	r1, r4
	mov	r0, r6
	bl	put(PLT)
	mov	r0, #7
	blx	r5
	mov	r4, r0
	mov	r0, #7
	blx	r8
	mov	r5, r0
	ldr	r3, [sp, #20]
	mov	r0, #7
	blx	r3
	mov	r3, r0
	mov	r2, r5
	mov	r1, r4
	ldr	r0, .L10+56
.LPIC8:
	add	r0, pc, r0
	bl	printf(PLT)
	mov	r0, #0
	bl	fflush(PLT)
	mov	r0, #3
	bl	_exit(PLT)
.L9:
	bl	__stack_chk_fail(PLT)
.L11:
	.align	2
.L10:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC0+8)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC11+8)
	.word	__stack_chk_guard(GOT)
	.word	one_end(GOT)
	.word	one(GOT)
	.word	.LC0-(.LPIC1+8)
	.word	fixed-(.LPIC2+8)
	.word	.LC1-(.LPIC3+8)
	.word	.LC2-(.LPIC6+8)
	.word	.LC5-(.LPIC9+8)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC10+8)
	.word	.LC3-(.LPIC7+8)
	.word	two_end(GOT)
	.word	two(GOT)
	.word	.LC4-(.LPIC8+8)
	.size	main, .-main
