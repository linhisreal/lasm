# exit: 4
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
	.file	"sum.c"
	.text
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movw	r3, #52498
	movt	r3, 1883
	sub	sp, sp, #24
	movw	r0, #52429
	movt	r0, 52428
	movw	r5, #52428
	movt	r5, 52428
	add	r4, sp, #23
	mov	ip, #23
	mov	r1, #0
	mov	lr, #5
	mov	r2, #10
	strb	r2, [sp, #23]
.L4:
	adds	r6, r3, r1
	sub	ip, ip, #1
	adc	r6, r6, #0
	umull	r2, r7, r0, r6
	bic	r2, r7, #3
	add	r2, r2, r7, lsr #2
	sub	r6, r6, r2
	subs	r2, r3, r6
	sbc	r8, r1, #0
	umull	r3, r7, r2, r0
	mul	r1, r5, r2
	and	r2, r3, #1
	mla	r1, r0, r8, r1
	lsr	r3, r3, #1
	add	r1, r1, r7
	umull	r2, r7, r2, lr
	orr	r3, r3, r1, lsl #31
	lsr	r1, r1, #1
	adds	r2, r2, r6
	cmp	ip, #14
	add	r2, r2, #48
	strb	r2, [r4, #-1]!
	bne	.L4
	mov	r7, #4
	mov	r0, #1
	add	r1, sp, #14
	mov	r2, #10
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	mov	r0, r7
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
