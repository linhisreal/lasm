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
	.file	"structs.c"
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	swap, %function
swap:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	str	r2, [r0]
	add	ip, sp, #8
	str	r1, [r0, #4]
	stmdb	ip, {r1, r2}
	add	sp, sp, #8
	@ sp needed
	bx	lr
	.size	swap, .-swap
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	copy, %function
copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	memcpy(PLT)
	.size	copy, .-copy
	.global	__aeabi_uldivmod
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 104
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L6
	sub	sp, sp, #104
.LPIC0:
	add	r4, pc
	add	r5, sp, #40
	adds	r4, r4, #32
	add	r8, sp, #16
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r4, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	add	r3, sp, #40
	mov	r0, sp
	movs	r5, #23
	ldm	r3, {r1, r2}
	bl	swap(PLT)
	ldm	r0, {r0, r1}
	movs	r2, #32
	str	r2, [sp, #12]
	stm	r3, {r0, r1}
	mov	r1, r3
	ldr	r2, [sp, #12]
	add	r0, sp, #72
	bl	copy(PLT)
	ldr	r3, [sp, #76]
	movs	r2, #100
	mul	r4, r2, r3
	ldr	r3, [sp, #72]
	mov	r2, #1000
	mla	r4, r2, r3, r4
	ldr	r2, [sp, #80]
	movs	r3, #10
	strb	r3, [sp, #39]
	mla	r4, r3, r2, r4
	ldr	r2, [sp, #84]
	add	r4, r4, r2
	asrs	r6, r4, #31
.L4:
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
	bcs	.L4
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
	movs	r0, #1
	add	r1, sp, #88
	movs	r2, #6
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r1, .L6+4
	movs	r0, #1
	mov	r2, r0
.LPIC1:
	add	r1, pc
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r0, #0
	add	sp, sp, #104
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L7:
	.align	2
.L6:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC0-(.LPIC1+4)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	shapes, %object
	.size	shapes, 64
shapes:
	.word	1
	.word	2
	.word	3
	.word	4
	.ascii	"first\000"
	.space	10
	.word	5
	.word	6
	.word	7
	.word	8
	.ascii	"second\000"
	.space	9
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
