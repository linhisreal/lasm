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
	.file	"jumps.c"
	.text
	.global	__aeabi_uidivmod
	.align	1
	.p2align 2,,3
	.syntax unified
	.code	16
	.thumb_func
	.type	step, %function
step:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, r0
	movs	r3, r1
	movs	r0, r1
	push	{r4, lr}
	cmp	r2, #15
	bhi	.L1
	movs	r0, r2
	bl	__gnu_thumb1_case_uqi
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
	lsrs	r0, r1, #4
	subs	r0, r1, r0
.L1:
	@ sp needed
	pop	{r4, pc}
.L5:
	lsls	r0, r1, #3
	subs	r0, r0, r1
	b	.L1
.L19:
	adds	r0, r1, #7
	b	.L1
.L18:
	lsls	r0, r1, #1
	adds	r0, r0, r1
	b	.L1
.L17:
	movs	r0, #85
	eors	r0, r1
	b	.L1
.L16:
	lsrs	r0, r1, #1
	b	.L1
.L15:
	subs	r3, r3, #11
	movs	r0, r3
	b	.L1
.L14:
	lsls	r0, r1, #2
	b	.L1
.L13:
	mvns	r3, r1
	lsls	r0, r3, #16
	lsrs	r0, r0, #16
	b	.L1
.L12:
	movs	r1, #250
	movs	r0, r3
	lsls	r1, r1, #2
	bl	__aeabi_uidivmod
	movs	r0, r1
	b	.L1
.L11:
	lsrs	r0, r1, #3
	adds	r0, r0, r1
	b	.L1
.L10:
	movs	r0, #128
	lsls	r0, r0, #1
	orrs	r0, r1
	b	.L1
.L9:
	lsls	r0, r1, #2
	adds	r0, r0, r1
	adds	r0, r0, #1
	b	.L1
.L8:
	lsls	r3, r1, #20
	lsrs	r0, r3, #20
	b	.L1
.L7:
	ldr	r2, .L22
	adds	r0, r1, r2
	b	.L1
.L6:
	lsrs	r0, r1, #2
	adds	r0, r0, #99
	b	.L1
.L23:
	.align	2
.L22:
	.word	1234
	.size	step, .-step
	.global	__aeabi_idivmod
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
	movs	r3, #80
	push	{r5, r6, r7, lr}
	sub	sp, sp, #44
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	cmp	r3, #0
	ble	.L25
	movs	r3, #0
	mov	r8, r3
	adds	r3, r3, #1
	mov	fp, r3
	adds	r3, r3, #6
	mov	r10, r3
	add	r3, sp, #16
	str	r3, [sp, #4]
	b	.L29
.L26:
	movs	r3, #1
	mov	ip, r3
	ldr	r3, [sp, #12]
	add	r8, r8, ip
	cmp	r3, r8
	ble	.L25
.L29:
	movs	r1, #17
	mov	r0, r8
	bl	__aeabi_idivmod
	movs	r0, r1
	mov	r1, fp
	bl	step
	mov	r3, r10
	mov	r2, r8
	mov	fp, r0
	ands	r3, r2
	cmp	r3, #7
	bne	.L26
	movs	r2, #10
	ldr	r3, [sp, #4]
	movs	r4, #30
	strb	r2, [r3, #23]
	add	r3, sp, #8
	mov	ip, r3
	movs	r3, #23
	movs	r6, r0
	movs	r5, #0
	mov	r9, r3
	add	r4, r4, ip
.L32:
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
	add	r9, r9, ip
	add	r4, r4, ip
	cmp	r3, #0
	bne	.L32
	cmp	r2, #9
	bhi	.L32
	mov	r2, r9
	ldr	r1, [sp, #4]
	adds	r3, r3, #24
	movs	r7, #4
	movs	r0, #1
	subs	r2, r3, r2
	add	r1, r1, r9
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r3, #1
	mov	ip, r3
	ldr	r3, [sp, #12]
	add	r8, r8, ip
	cmp	r3, r8
	bgt	.L29
.L25:
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7, pc}
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
