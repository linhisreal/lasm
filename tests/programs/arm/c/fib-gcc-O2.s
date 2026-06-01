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
	.file	"fib.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	fib, %function
fib:
	@ args = 0, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	bxeq	lr
	sub	r3, r0, #1
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bic	r2, r3, #1
	sub	r8, r0, r2
	mov	r5, #0
	mov	r7, r8
	sub	sp, sp, #92
	mov	r8, r5
	mov	r4, r3
	cmp	r0, r7
	beq	.L3
.L69:
	sub	r5, r0, #2
	str	r8, [sp, #36]
	bic	r3, r5, #1
	mov	r6, #0
	sub	r3, r4, r3
	mov	r8, r5
	mov	r9, r3
	str	r7, [sp, #40]
.L32:
	sub	r2, r4, #1
	cmp	r4, r9
	beq	.L4
.L71:
	sub	r5, r4, #2
	mov	r7, #0
	bic	r3, r5, #1
	str	r9, [sp, #44]
	sub	r3, r2, r3
	str	r5, [sp, #48]
	mov	r10, r3
.L29:
	sub	r1, r2, #1
	cmp	r10, r2
	beq	.L5
	sub	r2, r2, #2
	str	r10, [sp, #60]
	bic	r0, r2, #1
	mov	r9, #0
	sub	ip, r1, r0
	mov	r10, r8
	mov	r5, ip
	str	r6, [sp, #52]
	str	r7, [sp, #56]
	str	r2, [sp, #64]
.L26:
	sub	r6, r1, #1
	cmp	r5, r1
	beq	.L6
	sub	fp, r1, #2
	mov	r4, #0
	bic	r2, fp, #1
	mov	r7, fp
	sub	r8, r6, r2
	str	r5, [sp, #68]
	str	r9, [sp, #72]
	mov	r5, r4
	mov	r9, r10
	mov	r4, r6
	mov	fp, r8
.L23:
	cmp	fp, r4
	sub	r2, r4, #1
	beq	.L7
	sub	r4, r4, #2
	mov	r6, #0
	bic	r3, r4, #1
	sub	r3, r2, r3
	mov	ip, r3
.L20:
	cmp	r2, ip
	sub	r8, r2, #1
	beq	.L8
	sub	r1, r2, #2
	mov	r10, r5
	bic	r3, r1, #1
	sub	lr, r2, #3
	sub	r3, r8, r3
	mov	r5, ip
	str	r3, [sp, #28]
	mov	r3, #0
.L17:
	ldr	r2, [sp, #28]
	sub	r0, r8, #1
	cmp	r8, r2
	beq	.L9
	bic	ip, lr, #1
	str	r3, [sp, #12]
	sub	r2, r0, ip
	str	r2, [sp, #8]
	sub	r2, r8, #4
	str	r7, [sp, #20]
	mov	r3, r2
	mov	r7, r5
	mov	ip, #0
	str	lr, [sp, #16]
	str	ip, [sp, #4]
	str	r4, [sp, #24]
.L14:
	ldr	r2, [sp, #8]
	cmp	r0, r2
	beq	.L10
	sub	r4, r0, #4
	sub	r2, r0, #2
	bic	r0, r3, #1
	mov	r5, r2
	sub	r0, r4, r0
	str	r0, [sp, #32]
	mov	r0, r9
	mov	r4, #0
	mov	r9, r3
	mov	r3, r0
.L11:
	mov	r0, r5
	strd	r2, [sp, #76]
	str	r1, [sp, #84]
	bl	fib(PLT)
	ldr	r3, [sp, #32]
	sub	r5, r5, #2
	ldr	r1, [sp, #84]
	add	r4, r4, r0
	cmp	r3, r5
	ldrd	r2, [sp, #76]
	bne	.L11
	mov	r0, r3
	mov	r3, r9
	and	lr, r3, #1
	mov	r9, r0
	cmp	r2, #1
	mov	r0, r2
	ldr	r2, [sp, #4]
	add	lr, lr, r4
	sub	r3, r3, #2
	add	r2, r2, lr
	str	r2, [sp, #4]
	bne	.L14
	ldr	r2, [sp, #4]
	mov	r5, r7
	ldr	r3, [sp, #12]
	ldr	lr, [sp, #16]
	add	r0, r2, #1
	ldr	r7, [sp, #20]
	ldr	r4, [sp, #24]
.L13:
	sub	r8, r8, #2
	add	r3, r3, r0
	sub	lr, lr, #2
	cmp	r8, #1
	bne	.L17
	mov	ip, r5
	add	r3, r3, #1
	mov	r5, r10
.L16:
	add	r6, r6, r3
	cmp	r1, #1
	mov	r2, r1
	bne	.L20
	add	r6, r6, #1
.L19:
	add	r5, r5, r6
	cmp	r4, #1
	bne	.L23
	mov	r4, r5
	mov	r10, r9
	ldr	r5, [sp, #68]
	mov	fp, r7
	ldr	r9, [sp, #72]
	add	r4, r4, #1
.L22:
	add	r9, r9, r4
	cmp	fp, #1
	mov	r1, fp
	bne	.L26
	mov	r8, r10
	ldr	r2, [sp, #64]
	ldrd	r6, [sp, #52]
	add	r9, r9, #1
	ldr	r10, [sp, #60]
.L25:
	add	r7, r7, r9
	cmp	r2, #1
	bne	.L29
	ldr	r5, [sp, #48]
	add	r7, r7, #1
	ldr	r9, [sp, #44]
	add	r6, r6, r7
	mov	r4, r5
	cmp	r5, #1
	bne	.L32
.L70:
	mov	r5, r8
	ldr	r8, [sp, #36]
	add	r6, r6, #1
	ldr	r7, [sp, #40]
	mov	r0, r5
	add	r8, r8, r6
	cmp	r5, #1
	beq	.L55
.L72:
	sub	r3, r5, #1
	cmp	r0, r7
	mov	r4, r3
	bne	.L69
.L3:
	add	r0, r3, r8
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L8:
	add	r6, r8, r6
	b	.L19
.L9:
	mov	ip, r5
	add	r3, r0, r3
	mov	r5, r10
	b	.L16
.L10:
	ldr	r2, [sp, #4]
	sub	r0, r0, #1
	mov	r5, r7
	ldr	r3, [sp, #12]
	ldr	lr, [sp, #16]
	add	r0, r0, r2
	ldr	r7, [sp, #20]
	ldr	r4, [sp, #24]
	b	.L13
.L7:
	mov	r4, r5
	mov	r10, r9
	ldr	r5, [sp, #68]
	mov	fp, r7
	ldr	r9, [sp, #72]
	add	r4, r2, r4
	b	.L22
.L6:
	mov	r0, r6
	mov	r8, r10
	ldr	r7, [sp, #56]
	add	r9, r0, r9
	ldr	r6, [sp, #52]
	ldr	r2, [sp, #64]
	ldr	r10, [sp, #60]
	b	.L25
.L5:
	ldr	r5, [sp, #48]
	add	r7, r1, r7
	ldr	r9, [sp, #44]
	add	r6, r6, r7
	mov	r4, r5
	cmp	r5, #1
	beq	.L70
	sub	r2, r4, #1
	cmp	r4, r9
	bne	.L71
.L4:
	mov	r5, r8
	ldr	r8, [sp, #36]
	add	r6, r2, r6
	ldr	r7, [sp, #40]
	mov	r0, r5
	add	r8, r8, r6
	cmp	r5, #1
	bne	.L72
.L55:
	add	r0, r8, #1
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	fib, .-fib
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r0, #20
	movw	r6, #52428
	movt	r6, 52428
	sub	sp, sp, #24
	bl	fib(PLT)
	add	r5, sp, #23
	movw	ip, #52429
	movt	ip, 52428
	asr	r1, r0, #31
	mov	r2, #23
	mov	r4, #5
	mov	r3, #10
	strb	r3, [sp, #23]
.L76:
	adds	r8, r0, r1
	mov	r7, r0
	adc	r8, r8, #0
	sub	r2, r2, #1
	umull	r3, lr, ip, r8
	bic	r3, lr, #3
	add	r3, r3, lr, lsr #2
	mov	lr, r1
	sub	r8, r8, r3
	subs	r3, r0, r8
	sbc	r10, r1, #0
	umull	r0, r9, r3, ip
	mul	r1, r6, r3
	and	r3, r0, #1
	mla	r1, ip, r10, r1
	lsr	r0, r0, #1
	add	r1, r1, r9
	umull	r3, r9, r3, r4
	orr	r0, r0, r1, lsl #31
	lsr	r1, r1, #1
	adds	r3, r3, r8
	cmp	r7, #10
	add	r3, r3, #48
	sbcs	lr, lr, #0
	strb	r3, [r5, #-1]!
	bcs	.L76
	mov	r1, sp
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
	mov	r0, #0
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
