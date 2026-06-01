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
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"fib.c"
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	fib, %function
fib:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r0
	movs	r6, #0
.L3:
	cmp	r5, #1
	ble	.L2
	subs	r0, r5, #1
	subs	r5, r5, #2
	bl	fib(PLT)
	add	r6, r6, r0
	b	.L3
.L2:
	lsrs	r3, r4, #1
	mvn	r2, #1
	mla	r0, r2, r3, r4
	add	r0, r0, r6
	pop	{r4, r5, r6, pc}
	.size	fib, .-fib
	.global	__aeabi_uldivmod
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r0, #20
	movs	r5, #23
	sub	sp, sp, #24
	bl	fib(PLT)
	mov	r8, sp
	mov	r4, r0
	asrs	r6, r0, #31
	movs	r3, #10
	strb	r3, [sp, #23]
.L5:
	subs	r5, r5, #1
	mov	r0, r4
	mov	r1, r6
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod(PLT)
	adds	r2, r2, #48
	strb	r2, [r5, r8]
	mov	r2, r4
	mov	r3, r6
	cmp	r2, #10
	mov	r4, r0
	mov	r6, r1
	sbcs	r3, r3, #0
	bcs	.L5
	movs	r7, #4
	movs	r0, #1
	add	r1, r8, r5
	rsb	r2, r5, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r0, #0
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
