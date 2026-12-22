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
	.file	"bigcopy.c"
	.text
	.global	__aeabi_uldivmod
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	print_num, %function
print_num:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	sub	sp, sp, #24
	movs	r4, #23
	mov	r8, sp
	movs	r3, #10
	strb	r3, [sp, #23]
.L2:
	subs	r4, r4, #1
	mov	r0, r6
	mov	r1, r5
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod(PLT)
	adds	r2, r2, #48
	strb	r2, [r4, r8]
	mov	r2, r6
	mov	r3, r5
	cmp	r2, #10
	mov	r6, r0
	mov	r5, r1
	sbcs	r3, r3, #0
	bcs	.L2
	movs	r7, #4
	movs	r0, #1
	add	r1, r8, r4
	rsb	r2, r4, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	print_num, .-print_num
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ends.isra.0, %function
ends.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #10
	muls	r1, r3, r1
	movs	r3, #100
	mla	r0, r3, r0, r1
	add	r0, r0, r2
	bx	lr
	.size	ends.isra.0, .-ends.isra.0
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #7
	movs	r1, #4
	movs	r0, #3
	bl	ends.isra.0(PLT)
	asrs	r1, r0, #31
	bl	print_num(PLT)
	movs	r2, #0
	movs	r1, #4
	movs	r0, #3
	bl	ends.isra.0(PLT)
	asrs	r1, r0, #31
	bl	print_num(PLT)
	movs	r0, #0
	pop	{r3, pc}
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
