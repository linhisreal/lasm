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
	.file	"switch.c"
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
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r3, #8
	movs	r4, #0
	sub	sp, sp, #44
	mov	r6, r4
	mov	fp, #10
	add	r10, sp, #16
	str	r3, [sp, #12]
	ldr	r3, .L8
.LPIC0:
	add	r3, pc
	str	r3, [sp, #4]
.L2:
	ldr	r3, [sp, #12]
	cmp	r3, r4
	bgt	.L5
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L5:
	cmp	r4, #6
	mov	r5, #23
	it	gt
	movgt	r3, #-1
	strb	fp, [sp, #39]
	itt	le
	ldrle	r3, [sp, #4]
	ldrsble	r3, [r4, r3]
	add	r6, r6, r3
	mov	r9, r6
	asr	r8, r6, #31
.L4:
	subs	r5, r5, #1
	mov	r0, r9
	mov	r1, r8
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod(PLT)
	adds	r2, r2, #48
	strb	r2, [r5, r10]
	mov	r2, r9
	mov	r3, r8
	cmp	r2, #10
	mov	r9, r0
	mov	r8, r1
	sbcs	r3, r3, #0
	bcs	.L4
	movs	r7, #4
	movs	r0, #1
	add	r1, r10, r5
	rsb	r2, r5, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	adds	r4, r4, #1
	b	.L2
.L9:
	.align	2
.L8:
	.word	.LANCHOR0-(.LPIC0+4)
	.size	main, .-main
	.section	.rodata
	.set	.LANCHOR0,. + 0
	.type	CSWTCH.7, %object
	.size	CSWTCH.7, 7
CSWTCH.7:
	.byte	11
	.byte	23
	.byte	37
	.byte	41
	.byte	59
	.byte	67
	.byte	73
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
