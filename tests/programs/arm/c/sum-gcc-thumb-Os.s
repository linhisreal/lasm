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
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"sum.c"
	.text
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
	push	{r4, r5, r7, lr}
	movs	r1, #0
	ldr	r0, .L4
	sub	sp, sp, #24
	movs	r4, #23
	mov	r5, sp
	movs	r3, #10
	strb	r3, [sp, #23]
.L2:
	subs	r4, r4, #1
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod(PLT)
	cmp	r4, #14
	add	r2, r2, #48
	strb	r2, [r4, r5]
	bne	.L2
	movs	r7, #4
	movs	r0, #1
	add	r1, sp, #14
	movs	r2, #10
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r0, r7
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r7, pc}
.L5:
	.align	2
.L4:
	.word	123456786
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
