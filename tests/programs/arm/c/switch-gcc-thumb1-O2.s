# exit: 0
	.arch armv6s-m
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 2
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"switch.c"
	.text
	.global	__aeabi_uldivmod
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.code	16
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r6, r9
	mov	r5, r8
	movs	r3, #8
	push	{r5, r6, r7, lr}
	sub	sp, sp, #44
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	cmp	r3, #0
	ble	.L2
	ldr	r3, .L12
	add	r2, sp, #8
.LPIC0:
	add	r3, pc
	mov	fp, r3
	movs	r3, #0
	mov	r10, r3
	mov	r9, r3
	add	r3, sp, #16
	mov	ip, r2
	str	r3, [sp]
	movs	r3, #30
	add	r3, r3, ip
	str	r3, [sp, #4]
.L6:
	mov	r3, r10
	cmp	r3, #6
	bgt	.L7
	mov	r3, fp
	ldr	r3, [r3]
.L3:
	movs	r2, #10
	add	r9, r9, r3
	ldr	r3, [sp]
	mov	r6, r9
	strb	r2, [r3, #23]
	movs	r3, #23
	mov	r8, r3
	ldr	r4, [sp, #4]
	asrs	r5, r6, #31
.L10:
	movs	r0, r6
	movs	r1, r5
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	ip, r3
	adds	r2, r2, #48
	strb	r2, [r4]
	movs	r3, r5
	movs	r2, r6
	movs	r5, r1
	movs	r6, r0
	add	r8, r8, ip
	add	r4, r4, ip
	cmp	r3, #0
	bne	.L10
	cmp	r2, #9
	bhi	.L10
	mov	r2, r8
	ldr	r1, [sp]
	adds	r3, r3, #24
	movs	r7, #4
	movs	r0, #1
	subs	r2, r3, r2
	add	r1, r1, r8
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	subs	r3, r3, #23
	mov	ip, r3
	movs	r2, #4
	add	r10, r10, ip
	mov	ip, r2
	ldr	r3, [sp, #12]
	add	fp, fp, ip
	cmp	r3, r10
	bgt	.L6
.L2:
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7, pc}
.L7:
	movs	r3, #1
	rsbs	r3, r3, #0
	b	.L3
.L13:
	.align	2
.L12:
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
