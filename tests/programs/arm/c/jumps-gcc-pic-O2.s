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
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	step, %function
step:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #15
	bhi	.L20
	tbb	[pc, r0]
.L4:
	.byte	(.L19-.L4)/2
	.byte	(.L18-.L4)/2
	.byte	(.L17-.L4)/2
	.byte	(.L16-.L4)/2
	.byte	(.L15-.L4)/2
	.byte	(.L14-.L4)/2
	.byte	(.L13-.L4)/2
	.byte	(.L12-.L4)/2
	.byte	(.L11-.L4)/2
	.byte	(.L10-.L4)/2
	.byte	(.L9-.L4)/2
	.byte	(.L8-.L4)/2
	.byte	(.L7-.L4)/2
	.byte	(.L6-.L4)/2
	.byte	(.L5-.L4)/2
	.byte	(.L3-.L4)/2
	.p2align 1
.L3:
	sub	r0, r1, r1, lsr #4
	bx	lr
.L19:
	adds	r0, r1, #7
	bx	lr
.L18:
	add	r0, r1, r1, lsl #1
	bx	lr
.L17:
	eor	r0, r1, #85
	bx	lr
.L16:
	lsrs	r0, r1, #1
	bx	lr
.L15:
	sub	r0, r1, #11
	bx	lr
.L14:
	lsls	r0, r1, #2
	bx	lr
.L13:
	mvns	r1, r1
	uxth	r0, r1
	bx	lr
.L12:
	movw	r0, #19923
	movt	r0, 4194
	mov	r3, #1000
	umull	r2, r0, r0, r1
	lsrs	r0, r0, #6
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
	adds	r0, r1, #1
	bx	lr
.L8:
	ubfx	r0, r1, #0, #12
	bx	lr
.L7:
	addw	r0, r1, #1234
	bx	lr
.L6:
	lsrs	r1, r1, #2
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
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r3, #80
	sub	sp, sp, #44
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	cmp	r3, #0
	ble	.L23
	add	r9, sp, #16
	movw	fp, #61681
	movt	fp, 61680
	movw	r5, #52429
	movt	r5, 52428
	mov	r8, #0
	mov	r10, #1
	mov	r6, #-858993460
	mov	r4, r9
	b	.L28
.L24:
	ldr	r3, [sp, #12]
	add	r8, r8, #1
	cmp	r3, r8
	ble	.L23
.L28:
	umull	r2, r3, fp, r8
	mov	r1, r10
	bic	r0, r3, #15
	add	r0, r0, r3, lsr #4
	sub	r0, r8, r0
	bl	step(PLT)
	and	r3, r8, #7
	mov	r10, r0
	cmp	r3, #7
	bne	.L24
	mov	r2, #10
	mov	r3, r0
	strb	r2, [sp, #39]
	mov	lr, #0
	add	r1, sp, #39
	movs	r2, #23
	strd	r0, r8, [sp]
.L27:
	adds	r0, r3, lr
	mov	r9, r3
	adc	r0, r0, #0
	mov	r8, lr
	subs	r2, r2, #1
	umull	ip, r10, r5, r0
	bic	ip, r10, #3
	add	ip, ip, r10, lsr #2
	sub	ip, r0, ip
	subs	r3, r3, ip
	sbc	r0, lr, #0
	mul	lr, r6, r3
	mla	lr, r5, r0, lr
	umull	r10, r3, r3, r5
	add	lr, lr, r3
	and	r0, r10, #1
	lsr	r10, r10, #1
	orr	r3, r10, lr, lsl #31
	mov	r10, #5
	lsr	lr, lr, #1
	umull	r0, r10, r0, r10
	adds	r0, r0, ip
	cmp	r9, #10
	add	r0, r0, #48
	sbcs	r8, r8, #0
	strb	r0, [r1, #-1]!
	bcs	.L27
	adds	r1, r4, r2
	movs	r7, #4
	ldrd	r10, r8, [sp]
	movs	r0, #1
	rsb	r2, r2, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r3, [sp, #12]
	add	r8, r8, #1
	cmp	r3, r8
	bgt	.L28
.L23:
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
