# exit: 0
	.arch armv7-a
	.fpu neon-vfpv4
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
	.file	"structs.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	swap, %function
swap:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	mov	r3, sp
	stm	r3, {r1, r2}
	vld1.32	{d16}, [r3]
	vrev64.32	d16, d16
	vst1.32	{d16}, [r0]
	add	sp, sp, #8
	@ sp needed
	bx	lr
	.size	swap, .-swap
	.align	2
	.syntax unified
	.arm
	.type	copy, %function
copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	memcpy(PLT)
	.size	copy, .-copy
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"\012\000"
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 104
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	ip, .L11
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	movw	r6, #52428
	movt	r6, 52428
.LPIC0:
	add	ip, pc, ip
	sub	sp, sp, #104
	add	ip, ip, #32
	add	lr, sp, #40
	add	r4, sp, #40
	add	r5, sp, #39
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	lr!, {r0, r1, r2, r3}
	ldm	ip, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	mov	r0, sp
	ldm	r4, {r1, r2}
	bl	swap(PLT)
	mov	r3, #32
	str	r3, [sp, #12]
	ldr	r2, [sp, #12]
	ldm	r0, {r0, r1}
	stm	r4, {r0, r1}
	mov	r1, r4
	add	r0, sp, #72
	bl	copy(PLT)
	ldr	r3, [sp, #76]
	mov	r2, #100
	ldr	r1, [sp, #72]
	ldr	r0, [sp, #80]
	mov	ip, #1000
	mov	r4, #5
	mul	r3, r2, r3
	mov	r2, #10
	mla	r3, ip, r1, r3
	ldr	r1, [sp, #84]
	strb	r2, [sp, #39]
	movw	ip, #52429
	movt	ip, 52428
	mla	r3, r2, r0, r3
	mov	r2, #23
	add	r3, r3, r1
	asr	r0, r3, #31
.L8:
	adds	r8, r3, r0
	mov	r7, r3
	adc	r8, r8, #0
	sub	r2, r2, #1
	umull	r1, lr, ip, r8
	bic	r1, lr, #3
	add	r1, r1, lr, lsr #2
	mov	lr, r0
	sub	r8, r8, r1
	subs	r1, r3, r8
	sbc	r10, r0, #0
	umull	r3, r9, r1, ip
	mul	r0, r6, r1
	and	r1, r3, #1
	mla	r0, ip, r10, r0
	lsr	r3, r3, #1
	add	r0, r0, r9
	umull	r1, r9, r1, r4
	orr	r3, r3, r0, lsl #31
	lsr	r0, r0, #1
	adds	r1, r1, r8
	cmp	r7, #10
	add	r1, r1, #48
	sbcs	lr, lr, #0
	strb	r1, [r5, #-1]!
	bcs	.L8
	add	r1, sp, #16
	mov	r7, #4
	add	r1, r1, r2
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	mov	r0, #1
	add	r1, sp, #88
	mov	r2, #6
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r1, .L11+4
	mov	r0, #1
	mov	r2, r0
.LPIC1:
	add	r1, pc, r1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	mov	r0, #0
	add	sp, sp, #104
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L12:
	.align	2
.L11:
	.word	.LANCHOR0-(.LPIC0+8)
	.word	.LC0-(.LPIC1+8)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	shapes, %object
	.size	shapes, 64
shapes:
	.word	1
	.word	2
	.word	3
	.word	4
	.ascii	"first\000"
	.space	10
	.word	5
	.word	6
	.word	7
	.word	8
	.ascii	"second\000"
	.space	9
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
