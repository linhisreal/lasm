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
	.file	"jumps.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	step, %function
step:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #15
	addls	pc, pc, r0, asl #2
	b	.L20
.L4:
	b	.L19
	b	.L18
	b	.L17
	b	.L16
	b	.L15
	b	.L14
	b	.L13
	b	.L12
	b	.L11
	b	.L10
	b	.L9
	b	.L8
	b	.L7
	b	.L6
	b	.L5
	b	.L3
	.p2align 1
.L3:
	sub	r0, r1, r1, lsr #4
	bx	lr
.L19:
	add	r0, r1, #7
	bx	lr
.L18:
	add	r0, r1, r1, lsl #1
	bx	lr
.L17:
	eor	r0, r1, #85
	bx	lr
.L16:
	lsr	r0, r1, #1
	bx	lr
.L15:
	sub	r0, r1, #11
	bx	lr
.L14:
	lsl	r0, r1, #2
	bx	lr
.L13:
	mvn	r1, r1
	uxth	r0, r1
	bx	lr
.L12:
	movw	r0, #19923
	movt	r0, 4194
	mov	r3, #1000
	umull	r2, r0, r0, r1
	lsr	r0, r0, #6
	mls	r0, r3, r0, r1
	bx	lr
.L11:
	add	r0, r1, r1, lsr #3
	bx	lr
.L10:
	orr	r0, r1, #256
	bx	lr
.L9:
	add	r1, r1, r1, lsl #2
	add	r0, r1, #1
	bx	lr
.L8:
	ubfx	r0, r1, #0, #12
	bx	lr
.L7:
	add	r0, r1, #1232
	add	r0, r0, #2
	bx	lr
.L6:
	lsr	r1, r1, #2
	add	r0, r1, #99
	bx	lr
.L5:
	rsb	r0, r1, r1, lsl #3
	bx	lr
.L20:
	mov	r0, r1
	bx	lr
	.size	step, .-step
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r3, #80
	sub	sp, sp, #44
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	cmp	r3, #0
	ble	.L23
	add	r3, sp, #16
	movw	fp, #61681
	movt	fp, 61680
	movw	r5, #52429
	movt	r5, 52428
	movw	r10, #52428
	movt	r10, 52428
	mov	r8, #0
	mov	r9, #1
	mov	r6, #5
	str	r3, [sp, #4]
	b	.L28
.L24:
	ldr	r3, [sp, #12]
	add	r8, r8, #1
	cmp	r3, r8
	ble	.L23
.L28:
	umull	r2, r3, fp, r8
	mov	r1, r9
	bic	r0, r3, #15
	add	r0, r0, r3, lsr #4
	sub	r0, r8, r0
	bl	step(PLT)
	and	r3, r8, #7
	mov	r9, r0
	cmp	r3, #7
	bne	.L24
	mov	r2, #10
	mov	r3, r0
	strb	r2, [sp, #39]
	mov	r4, #0
	add	r0, sp, #39
	mov	r2, #23
	str	r9, [sp]
.L27:
	adds	r1, r3, r4
	mov	r7, r3
	adc	r1, r1, #0
	mov	lr, r4
	sub	r2, r2, #1
	umull	ip, r9, r5, r1
	bic	ip, r9, #3
	add	ip, ip, r9, lsr #2
	sub	ip, r1, ip
	subs	r3, r3, ip
	sbc	r1, r4, #0
	mul	r4, r10, r3
	umull	r9, r3, r3, r5
	mla	r4, r5, r1, r4
	and	r1, r9, #1
	add	r4, r4, r3
	lsr	r9, r9, #1
	orr	r3, r9, r4, lsl #31
	umull	r1, r9, r1, r6
	lsr	r4, r4, #1
	adds	r1, r1, ip
	cmp	r7, #10
	add	r1, r1, #48
	sbcs	lr, lr, #0
	strb	r1, [r0, #-1]!
	bcs	.L27
	ldr	r3, [sp, #4]
	mov	r7, #4
	ldr	r9, [sp]
	mov	r0, #1
	add	r1, r3, r2
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, [sp, #12]
	add	r8, r8, #1
	cmp	r3, r8
	bgt	.L28
.L23:
	mov	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
