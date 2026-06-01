# exit: 0
	.arch armv4t
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 1
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"jumps.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	step, %function
step:
	@ Function supports interworking.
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
	lsl	r0, r1, #16
	lsr	r0, r0, #16
	bx	lr
.L12:
	ldr	r0, .L21
	umull	r3, r0, r1, r0
	lsr	r0, r0, #6
	rsb	r3, r0, r0, lsl #5
	add	r0, r0, r3, lsl #2
	sub	r0, r1, r0, lsl #3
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
	lsl	r0, r1, #20
	lsr	r0, r0, #20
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
.L3:
	sub	r0, r1, r1, lsr #4
	bx	lr
.L20:
	mov	r0, r1
	bx	lr
.L22:
	.align	2
.L21:
	.word	274877907
	.size	step, .-step
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	mov	r3, #80
	str	r3, [sp, #28]
	ldr	r3, [sp, #28]
	cmp	r3, #0
	ble	.L24
	mov	r5, #0
	mov	r10, #1
	ldr	r8, .L35
	ldr	r4, .L35+4
	ldr	r6, .L35+8
	b	.L31
.L25:
	add	r5, r5, #1
	ldr	r3, [sp, #28]
	cmp	r3, r5
	ble	.L24
.L31:
	smull	r2, r3, r8, r5
	asr	r0, r5, #31
	rsb	r0, r0, r3, asr #3
	add	r0, r0, r0, lsl #4
	mov	r1, r10
	sub	r0, r5, r0
	bl	step(PLT)
	mov	r10, r0
	rsbs	r2, r5, #0
	and	r3, r5, #7
	and	r2, r2, #7
	rsbpl	r3, r2, #0
	cmp	r3, #7
	bne	.L25
	mov	r3, r0
	mov	r1, #0
	mov	r2, #10
	strb	r2, [sp, #27]
	add	r0, sp, #27
	mov	r2, #23
.L30:
	sub	r2, r2, #1
	adds	lr, r3, r1
	adc	lr, lr, #0
	umull	ip, r7, r4, lr
	bic	ip, r7, #3
	add	ip, ip, r7, lsr #2
	sub	lr, lr, ip
	subs	lr, r3, lr
	umull	ip, r7, lr, r4
	lsr	ip, ip, #1
	add	ip, ip, ip, lsl #2
	sub	ip, r3, ip, lsl #1
	add	ip, ip, #48
	strb	ip, [r0, #-1]!
	mov	r7, r3
	mov	lr, r1
	mov	r9, #0
	adds	ip, r3, r1
	movcs	r9, #1
	add	ip, ip, r9
	umull	r9, fp, r4, ip
	bic	r9, fp, #3
	add	r9, r9, fp, lsr #2
	sub	ip, ip, r9
	subs	ip, r3, ip
	sbc	r3, r1, #0
	mul	r1, r6, ip
	mla	r1, r4, r3, r1
	umull	r3, r9, ip, r4
	add	r1, r1, r9
	lsr	r3, r3, #1
	orr	r3, r3, r1, lsl #31
	lsr	r1, r1, #1
	cmp	r7, #10
	sbcs	lr, lr, #0
	bcs	.L30
	mov	r7, #4
	mov	r0, #1
	add	r1, sp, r7
	add	r1, r1, r2
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	b	.L25
.L24:
	mov	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L36:
	.align	2
.L35:
	.word	2021161081
	.word	-858993459
	.word	-858993460
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
