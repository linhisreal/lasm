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
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r3, #8
	sub	sp, sp, #52
	str	r3, [sp, #20]
	ldr	r3, [sp, #20]
	cmp	r3, #0
	ble	.L2
	ldr	r3, .L13
	mov	r9, #0
	movw	lr, #52429
	movt	lr, 52428
	mov	r10, r9
	add	fp, sp, #47
	mov	r6, #-858993460
	movs	r5, #5
.LPIC0:
	add	r3, pc
	add	r4, sp, #24
	str	r3, [sp, #12]
	str	r4, [sp, #8]
.L7:
	cmp	r9, #6
	mov	r2, #10
	it	gt
	movgt	r3, #-1
	strb	r2, [sp, #47]
	mov	r8, fp
	mov	r2, #23
	itt	le
	ldrle	r3, [sp, #12]
	ldrle	r3, [r3, r9, lsl #2]
	add	r10, r10, r3
	strd	r10, r9, [sp]
	mov	r3, r10
	asr	r4, r10, #31
.L6:
	adds	r1, r3, r4
	mov	r9, r3
	adc	r1, r1, #0
	mov	ip, r4
	subs	r2, r2, #1
	umull	r0, r10, lr, r1
	bic	r0, r10, #3
	add	r0, r0, r10, lsr #2
	subs	r0, r1, r0
	subs	r3, r3, r0
	sbc	r1, r4, #0
	mul	r4, r6, r3
	umull	r10, r3, r3, lr
	mla	r4, lr, r1, r4
	and	r1, r10, #1
	add	r4, r4, r3
	lsr	r10, r10, #1
	orr	r3, r10, r4, lsl #31
	umull	r1, r10, r1, r5
	lsrs	r4, r4, #1
	adds	r1, r1, r0
	cmp	r9, #10
	add	r1, r1, #48
	sbcs	ip, ip, #0
	strb	r1, [r8, #-1]!
	bcs	.L6
	ldr	r3, [sp, #8]
	movs	r7, #4
	ldrd	r10, r9, [sp]
	adds	r1, r3, r2
	movs	r0, #1
	rsb	r2, r2, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r3, [sp, #20]
	add	r9, r9, #1
	cmp	r3, r9
	bgt	.L7
.L2:
	movs	r0, #0
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L14:
	.align	2
.L13:
	.word	.LANCHOR0-(.LPIC0+4)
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
