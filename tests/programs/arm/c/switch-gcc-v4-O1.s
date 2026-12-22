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
	.file	"switch.c"
	.text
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
	mov	r3, #8
	str	r3, [sp, #28]
	ldr	r3, [sp, #28]
	cmp	r3, #0
	ble	.L2
	mov	r8, #0
	mov	r9, r8
	ldr	ip, .L22
	mov	r6, r8
	ldr	r5, .L22+4
	b	.L17
.L11:
	mov	r3, #11
.L10:
	add	r9, r9, r3
	mov	r3, r9
	asr	r0, r9, #31
	mov	r2, #10
	strb	r2, [sp, #27]
	add	lr, sp, #27
	mov	r2, #23
.L16:
	sub	r2, r2, #1
	adds	r4, r3, r0
	adc	r4, r4, #0
	umull	r1, r7, ip, r4
	bic	r1, r7, #3
	add	r1, r1, r7, lsr #2
	sub	r4, r4, r1
	subs	r4, r3, r4
	umull	r1, r7, r4, ip
	lsr	r1, r1, #1
	add	r1, r1, r1, lsl #2
	sub	r1, r3, r1, lsl #1
	add	r1, r1, #48
	strb	r1, [lr, #-1]!
	mov	r7, r3
	mov	r4, r0
	mov	r10, r6
	adds	r1, r3, r0
	movcs	r10, #1
	add	r1, r1, r10
	umull	r10, fp, ip, r1
	bic	r10, fp, #3
	add	r10, r10, fp, lsr #2
	sub	r1, r1, r10
	subs	r1, r3, r1
	sbc	r0, r0, #0
	mul	r3, r5, r1
	mla	r0, ip, r0, r3
	umull	r3, r10, r1, ip
	add	r1, r0, r10
	lsr	r3, r3, #1
	orr	r3, r3, r1, lsl #31
	lsr	r0, r1, #1
	cmp	r7, #10
	sbcs	r4, r4, #0
	bcs	.L16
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
	add	r8, r8, #1
	ldr	r3, [sp, #28]
	cmp	r3, r8
	ble	.L2
.L17:
	cmp	r8, #6
	addls	pc, pc, r8, asl #2
	b	.L3
.L5:
	b	.L11
	b	.L18
	b	.L9
	b	.L8
	b	.L7
	b	.L6
	b	.L4
	.p2align 1
.L9:
	mov	r3, #37
	b	.L10
.L8:
	mov	r3, #41
	b	.L10
.L7:
	mov	r3, #59
	b	.L10
.L6:
	mov	r3, #67
	b	.L10
.L4:
	mov	r3, #73
	b	.L10
.L3:
	mvn	r3, #0
	b	.L10
.L18:
	mov	r3, #23
	b	.L10
.L2:
	mov	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L23:
	.align	2
.L22:
	.word	-858993459
	.word	-858993460
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
