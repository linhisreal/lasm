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
	.file	"bigcopy.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	print_num, %function
print_num:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	movw	ip, #52429
	movt	ip, 52428
	sub	sp, sp, #24
	movw	r6, #52428
	movt	r6, 52428
	add	r5, sp, #23
	mov	r2, #23
	mov	r4, #5
	mov	r3, #10
	strb	r3, [sp, #23]
.L4:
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
	bcs	.L4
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
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	print_num, .-print_num
	.align	2
	.syntax unified
	.arm
	.type	ends.isra.0, %function
ends.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	ip, #10
	mov	r3, #100
	mul	r1, ip, r1
	mla	r0, r3, r0, r1
	add	r0, r0, r2
	bx	lr
	.size	ends.isra.0, .-ends.isra.0
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, #7
	mov	r1, #4
	mov	r0, #3
	bl	ends.isra.0(PLT)
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r2, #0
	mov	r1, #4
	mov	r0, #3
	bl	ends.isra.0(PLT)
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, #0
	pop	{r4, pc}
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
