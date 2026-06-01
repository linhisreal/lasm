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
	.file	"switch.c"
	.text
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r3, #8
	sub	sp, sp, #52
	str	r3, [sp, #20]
	ldr	r3, [sp, #20]
	cmp	r3, #0
	ble	.L2
	ldr	r4, .L13
	mov	r8, #0
	movw	lr, #52429
	movt	lr, 52428
	movw	r9, #52428
	movt	r9, 52428
.LPIC0:
	add	r4, pc, r4
	mov	r6, r8
	add	r10, sp, #47
	mov	r5, #5
	add	fp, sp, #24
	str	fp, [sp, #12]
.L7:
	cmp	r8, #6
	mov	r2, #10
	mov	r7, r10
	strb	r2, [sp, #47]
	mvngt	r3, #0
	mov	r2, #23
	ldrle	r3, [r4, r8, lsl #2]
	add	r6, r6, r3
	stmib	sp, {r6, r8}
	mov	r3, r6
	asr	ip, r6, #31
.L6:
	adds	r1, r3, ip
	mov	r8, r3
	adc	r1, r1, #0
	mov	r6, ip
	sub	r2, r2, #1
	umull	r0, fp, lr, r1
	bic	r0, fp, #3
	add	r0, r0, fp, lsr #2
	sub	r0, r1, r0
	subs	r3, r3, r0
	sbc	r1, ip, #0
	mul	ip, r9, r3
	umull	fp, r3, r3, lr
	mla	ip, lr, r1, ip
	and	r1, fp, #1
	add	ip, ip, r3
	lsr	fp, fp, #1
	orr	r3, fp, ip, lsl #31
	umull	r1, fp, r1, r5
	lsr	ip, ip, #1
	adds	r1, r1, r0
	cmp	r8, #10
	add	r1, r1, #48
	sbcs	r6, r6, #0
	strb	r1, [r7, #-1]!
	bcs	.L6
	ldr	r3, [sp, #12]
	mov	r7, #4
	ldmib	sp, {r6, r8}
	add	r1, r3, r2
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, [sp, #20]
	add	r8, r8, #1
	cmp	r3, r8
	bgt	.L7
.L2:
	mov	r0, #0
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L14:
	.align	2
.L13:
	.word	.LANCHOR0-(.LPIC0+8)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	CSWTCH.7, %object
	.size	CSWTCH.7, 28
CSWTCH.7:
	.word	11
	.word	23
	.word	37
	.word	41
	.word	59
	.word	67
	.word	73
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
