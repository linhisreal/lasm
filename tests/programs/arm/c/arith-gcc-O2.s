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
	.file	"arith.c"
	.text
	.global	__ctzdi2
	.global	__aeabi_uldivmod
	.global	__aeabi_ldivmod
	.global	__aeabi_uidivmod
	.global	__aeabi_idiv
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, #0
	ldr	r3, .L27
	sub	sp, sp, #84
	mov	fp, r8
.LPIC0:
	add	r3, pc, r3
	movw	r9, #52429
	movt	r9, 52428
	movw	r10, #435
	str	r3, [sp, #28]
	movw	r3, #36409
	movt	r3, 14563
	str	r9, [sp, #20]
	str	r3, [sp, #36]
	movw	r3, #43691
	movt	r3, 43690
	str	r3, [sp, #40]
	add	r3, sp, #79
	str	r3, [sp, #52]
	movw	r3, #52428
	movt	r3, 52428
	str	r3, [sp, #44]
	add	r3, sp, #56
	str	r3, [sp, #48]
.L19:
	ldr	ip, [sp, #28]
	add	r2, fp, #3
	ldr	lr, [sp, #40]
	mov	r4, #6
	add	r3, ip, fp, lsl #3
	ldr	r7, [ip, #96]
	ldrd	r0, [r3]
	strd	r0, [sp]
	mov	r3, r0
	orrs	r3, r3, r1
	umull	r3, r1, lr, fp
	ldr	r3, [sp, #36]
	lsr	r1, r1, #2
	umull	r0, r3, r3, r2
	mls	r1, r4, r1, fp
	add	fp, fp, #1
	lsr	r3, r3, #1
	add	r1, ip, r1, lsl #2
	add	r3, r3, r3, lsl #3
	sub	r3, r2, r3
	umull	r0, r2, lr, fp
	add	r3, ip, r3, lsl #3
	lsr	r2, r2, #2
	mls	r2, r4, r2, fp
	ldrd	r4, [r3]
	add	r2, ip, r2, lsl #2
	mov	r8, r4
	ldr	r4, [r1, #72]
	mov	r9, r5
	ldr	r1, [ip, #100]
	ldr	r3, [r2, #72]
	and	r5, r8, #63
	strd	r8, [sp, #8]
	str	r3, [sp, #24]
	beq	.L2
	ldrd	r2, [sp]
	cmp	r3, #0
	clzne	r6, r3
	ldreq	r3, [sp]
	clzeq	r6, r3
	addeq	r6, r6, #32
	eor	r6, r6, r7
	lsl	r3, r6, #8
	umull	r7, r6, r6, r10
	mla	r3, r10, r1, r3
	ldrd	r0, [sp]
	add	r6, r3, r6
	bl	__ctzdi2(PLT)
	mov	r3, r0
	asr	r2, r0, #31
.L5:
	eor	r3, r3, r7
	eor	r2, r2, r6
	cmp	r4, #0
	lsl	ip, r3, #8
	mla	ip, r10, r2, ip
	umull	r3, r2, r3, r10
	add	ip, ip, r2
	bne	.L6
	eor	r3, r3, #32
	mov	r0, #32
	mov	r1, r4
	lsl	r2, r3, #8
	mla	ip, r10, ip, r2
	umull	r2, r3, r3, r10
	add	r3, ip, r3
.L7:
	ldrd	r6, [sp, #8]
	eor	r2, r2, r0
	ldrd	r8, [sp]
	eor	r3, r3, r1
	lsl	r0, r2, #8
	adds	ip, r8, r6
	mul	r1, r8, r7
	mla	r1, r6, r9, r1
	mla	r0, r10, r3, r0
	ldrd	r8, [sp]
	umull	r2, r3, r2, r10
	eor	r2, r2, ip
	add	r0, r0, r3
	adc	r3, r9, r7
	eor	r0, r0, r3
	lsl	r3, r2, #8
	mla	r3, r10, r0, r3
	umull	r2, r0, r2, r10
	add	r3, r3, r0
	subs	r0, r8, r6
	eor	r2, r2, r0
	sbc	r0, r9, r7
	eor	r3, r3, r0
	orrs	r0, r6, r7
	lsl	r0, r2, #8
	mla	r0, r10, r3, r0
	umull	r3, r2, r2, r10
	add	r2, r0, r2
	umull	ip, r0, r8, r6
	eor	r3, r3, ip
	add	r1, r1, r0
	eor	r2, r2, r1
	lsl	r7, r3, #8
	umull	r6, r3, r3, r10
	mla	r7, r10, r2, r7
	add	r7, r7, r3
	bne	.L8
	eor	r6, r6, #1
	mov	r2, #4
	mov	r1, #0
	lsl	ip, r6, #8
	umull	r6, r3, r6, r10
	mla	ip, r10, r7, ip
	add	ip, ip, r3
	eor	r3, r6, #2
	lsl	r0, r3, #8
	mla	r0, r10, ip, r0
	umull	r3, ip, r3, r10
	eor	r3, r3, #3
	add	r0, r0, ip
	lsl	ip, r3, #8
	mla	ip, r10, r0, ip
	umull	r3, r0, r3, r10
	add	r0, ip, r0
.L9:
	eor	r2, r2, r3
	eor	r1, r1, r0
	ldr	r3, [sp, #24]
	lsl	r7, r2, #8
	umull	r6, r2, r2, r10
	cmp	r3, #0
	mla	r7, r10, r1, r7
	add	r7, r7, r2
	bne	.L11
	eor	r2, r6, #5
	mov	r3, #7
	lsl	r1, r2, #8
	mla	r1, r10, r7, r1
	umull	r7, r2, r2, r10
	eor	r7, r7, #6
	add	r2, r1, r2
	lsl	r1, r7, #8
	umull	r7, r6, r7, r10
	mla	r2, r10, r2, r1
	add	r6, r2, r6
.L12:
	eor	r3, r3, r7
	subs	r2, r5, #32
	ldrd	r8, [sp]
	lsl	r1, r3, #8
	mov	r0, r2
	umull	r3, r2, r3, r10
	rsb	ip, r5, #32
	mla	r1, r10, r6, r1
	rev	r6, r9
	eor	r3, r3, r8, lsl r5
	add	r1, r1, r2
	lsl	r2, r9, r5
	orr	r2, r2, r8, lsl r0
	orr	r2, r2, r8, lsr ip
	eor	r1, r1, r2
	lsl	r2, r3, #8
	umull	r3, lr, r3, r10
	mla	r2, r10, r1, r2
	lsr	r1, r8, r5
	orr	r1, r1, r9, lsl ip
	orr	r1, r1, r9, lsr r0
	add	r2, r2, lr
	eor	r3, r3, r1
	lsr	r1, r8, r5
	eor	r2, r2, r9, lsr r5
	rev	lr, r8
	orr	r1, r1, r9, lsl ip
	lsl	ip, r3, #8
	movpl	r8, r9
	mla	ip, r10, r2, ip
	orrpl	r1, r1, r8, asr r0
	umull	r2, r3, r3, r10
	ldrd	r8, [sp]
	eor	r1, r1, r2
	add	r3, ip, r3
	ldr	ip, [sp, #8]
	lsl	r2, r1, #8
	eor	r3, r3, r9, asr r5
	and	r7, ip, #31
	lsr	r0, r9, #13
	lsr	r5, r8, #13
	orr	r0, r0, r8, lsl #19
	orr	r5, r5, r9, lsl #19
	mla	r3, r10, r3, r2
	rev	ip, r4
	umull	r1, r2, r1, r10
	add	r2, r3, r2
	mov	r3, #0
	eor	r1, r1, r4, lsl r7
	lsl	r8, r1, #8
	mla	r8, r10, r2, r8
	umull	r1, r2, r1, r10
	add	r2, r8, r2
	eor	r1, r1, r4, lsr r7
	mov	r9, r2
	mov	r2, r3
	lsl	r8, r1, #8
	mla	r8, r10, r9, r8
	umull	r1, r9, r1, r10
	add	r8, r8, r9
	ldr	r9, [sp, #20]
	eor	r1, r1, r4, asr r7
	lsl	r7, r1, #8
	mla	r7, r10, r8, r7
	umull	r1, r8, r1, r10
	eor	r1, r1, r5
	add	r7, r7, r8
	eor	r7, r7, r0
	lsl	r0, r1, #8
	umull	r1, r5, r1, r10
	mla	r0, r10, r7, r0
	eor	r1, r1, r6
	add	r0, r0, r5
	eor	r0, r0, lr
	lsl	lr, r1, #8
	mla	r0, r10, r0, lr
	umull	r1, lr, r1, r10
	eor	r1, r1, ip
	add	r0, r0, lr
	lsl	lr, r1, #8
	mla	lr, r10, r0, lr
	umull	ip, r0, r1, r10
	add	r0, lr, r0
.L14:
	lsr	r1, r4, r3
	add	r3, r3, #1
	and	r1, r1, #1
	cmp	r3, #32
	orr	r2, r1, r2, lsl #1
	bne	.L14
	ldrd	r6, [sp, #8]
	str	r9, [sp, #20]
	ldrd	r8, [sp]
	uxth	r1, r4
	ldr	lr, [sp, #24]
	cmp	r8, r6
	mov	r3, r9
	sbcs	r3, r3, r7
	ubfx	r3, r4, #5, #10
	eor	r3, r3, r1
	sxtb	r1, lr
	eor	r3, r3, r1
	ldr	r1, [sp]
	eor	r3, r3, r2
	mov	r8, r6
	eor	r3, r3, ip
	movcc	r6, #1
	movcs	r6, #0
	cmp	r1, r8
	lsl	r8, r3, #8
	ldr	r1, [sp, #4]
	mov	r9, r7
	smull	r2, r7, r4, lr
	sbcs	r2, r1, r9
	ldr	ip, [sp]
	mla	r8, r10, r0, r8
	movlt	r5, #1
	ldrd	r0, [sp, #8]
	umull	r3, r2, r3, r10
	movge	r5, #0
	ldr	r9, [sp, #8]
	cmp	ip, r0
	ldr	ip, [sp, #4]
	add	r8, r8, r2
	sbcs	r2, ip, r1
	ldr	ip, [sp]
	movcs	r2, #1
	movcc	r2, #0
	cmp	ip, r0
	ldr	ip, [sp, #4]
	str	r2, [sp, #24]
	sbcs	r2, ip, r1
	ldr	r0, [sp, #12]
	movge	ip, #1
	movlt	ip, #0
	cmp	r4, lr
	umull	r1, r4, r4, lr
	mov	r2, lr
	movlt	r2, #1
	eor	r3, r3, r1
	movge	r2, #0
	ldr	lr, [sp, #4]
	eor	r8, r8, r4
	str	r2, [sp, #32]
	movcc	r4, #1
	ldr	r2, [sp]
	movcs	r4, #0
	cmp	lr, r0
	cmpeq	r2, r9
	lsl	r2, r3, #8
	ldr	lr, [sp, #24]
	ldr	r0, [sp, #32]
	mla	r2, r10, r8, r2
	ldr	r9, [sp, #20]
	umull	r3, r8, r3, r10
	eor	r3, r3, r1
	add	r2, r2, r8
	eor	r1, r2, r7
	lsl	r2, r3, #8
	mla	r2, r10, r1, r2
	umull	r3, r1, r3, r10
	eor	r3, r3, r6
	add	r2, r2, r1
	ldrd	r6, [sp]
	lsl	r1, r3, #8
	mla	r2, r10, r2, r1
	umull	r3, r1, r3, r10
	eor	r3, r3, r5
	add	r2, r2, r1
	ldr	r5, [sp, #52]
	lsl	r1, r3, #8
	mla	r2, r10, r2, r1
	umull	r3, r1, r3, r10
	eor	r3, r3, lr
	add	r2, r2, r1
	lsl	r1, r3, #8
	mla	r2, r10, r2, r1
	umull	r3, r1, r3, r10
	eor	r3, r3, ip
	add	r2, r2, r1
	sxtb	ip, r6
	lsl	r1, r3, #8
	mla	r1, r10, r2, r1
	umull	r3, r2, r3, r10
	eor	r3, r3, r4
	add	r1, r1, r2
	lsl	r2, r3, #8
	mla	r2, r10, r1, r2
	umull	r3, r1, r3, r10
	eor	r3, r3, r0
	add	r2, r2, r1
	lsl	r1, r3, #8
	umull	r3, lr, r3, r10
	mla	r2, r10, r2, r1
	sxth	r1, r6
	add	lr, r2, lr
	moveq	r2, #11
	movne	r2, #13
	eor	r2, r2, r3
	ubfx	r3, r6, #4, #8
	lsl	r0, r2, #8
	mla	r0, r10, lr, r0
	umull	r2, lr, r2, r10
	eor	r3, r3, r2
	add	r0, r0, lr
	mov	r2, #23
	lsl	lr, r3, #8
	mla	lr, r10, r0, lr
	umull	r4, r0, r3, r10
	eor	r3, r4, ip
	add	r0, lr, r0
	eor	r0, r0, ip, asr #31
	ldr	lr, [sp, #44]
	lsl	ip, r3, #8
	mov	r4, #5
	mla	r0, r10, r0, ip
	umull	r3, ip, r3, r10
	add	ip, r0, ip
	eor	r0, r3, r1
	eor	ip, ip, r1, asr #31
	mov	r3, #10
	strb	r3, [sp, #79]
	lsl	r3, r0, #8
	mla	r3, r10, ip, r3
	umull	ip, r0, r0, r10
	eor	ip, ip, r6
	add	r3, r3, r0
	eor	r3, r3, r6, asr #31
	lsl	r1, ip, #8
	mla	r1, r10, r3, r1
	umull	r3, ip, ip, r10
	add	ip, r1, ip
	ldr	r1, [sp, #28]
	str	r3, [r1, #96]
	str	ip, [r1, #100]
.L18:
	adds	r7, r3, ip
	mov	r6, r3
	adc	r7, r7, #0
	mov	r0, ip
	sub	r2, r2, #1
	umull	r1, r8, r9, r7
	bic	r1, r8, #3
	add	r1, r1, r8, lsr #2
	sub	r7, r7, r1
	subs	r3, r3, r7
	sbc	r1, ip, #0
	mul	ip, lr, r3
	umull	r8, r3, r3, r9
	mla	ip, r9, r1, ip
	and	r1, r8, #1
	add	ip, ip, r3
	lsr	r8, r8, #1
	orr	r3, r8, ip, lsl #31
	umull	r1, r8, r1, r4
	lsr	ip, ip, #1
	adds	r1, r1, r7
	cmp	r6, #10
	add	r1, r1, #48
	sbcs	r0, r0, #0
	strb	r1, [r5, #-1]!
	bcs	.L18
	ldr	r3, [sp, #48]
	mov	r7, #4
	mov	r0, #1
	str	r9, [sp, #20]
	add	r1, r3, r2
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	cmp	fp, #9
	bne	.L19
	mov	r0, #0
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L11:
	ldr	r8, [sp, #24]
	mov	r0, r4
	mov	r1, r8
	bl	__aeabi_uidivmod(PLT)
	eor	r3, r0, r6
	cmn	r8, #1
	cmpeq	r4, #-2147483648
	lsl	r2, r3, #8
	mla	r2, r10, r7, r2
	umull	r7, r3, r3, r10
	eor	r7, r7, r1
	add	r2, r2, r3
	lsl	r3, r7, #8
	umull	r7, r6, r7, r10
	mla	r3, r10, r2, r3
	add	r6, r3, r6
	moveq	r3, #7
	beq	.L12
	mov	r1, r8
	mov	r0, r4
	bl	__aeabi_idiv(PLT)
	mov	r3, r0
	b	.L12
.L8:
	ldrd	r8, [sp]
	ldrd	r2, [sp, #8]
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_uldivmod(PLT)
	eor	r0, r0, r6
	add	ip, r9, #-2147483648
	eor	r1, r1, r7
	orrs	ip, ip, r8
	lsl	ip, r0, #8
	mla	r1, r10, r1, ip
	umull	r0, ip, r0, r10
	eor	r2, r2, r0
	add	r1, r1, ip
	eor	r1, r1, r3
	movne	r0, #1
	lsl	r6, r2, #8
	moveq	r0, #0
	umull	r7, r3, r2, r10
	mla	r6, r10, r1, r6
	add	r6, r6, r3
	ldrd	r2, [sp, #8]
	cmn	r3, #1
	cmneq	r2, #1
	movne	r3, #1
	moveq	r3, #0
	orrs	r1, r0, r3
	bne	.L10
	eor	r3, r7, #3
	mov	r2, #4
	lsl	ip, r3, #8
	umull	r3, r0, r3, r10
	mla	ip, r10, r6, ip
	add	r0, ip, r0
	b	.L9
.L6:
	clz	r2, r4
	rbit	r0, r4
	eor	r2, r2, r3
	mov	r1, #0
	clz	r0, r0
	lsl	r3, r2, #8
	mla	ip, r10, ip, r3
	umull	r2, r3, r2, r10
	add	r3, ip, r3
	b	.L7
.L2:
	eor	r7, r7, #64
	mov	r3, #64
	mov	r2, #0
	lsl	r0, r7, #8
	umull	r7, r6, r7, r10
	mla	r1, r10, r1, r0
	add	r6, r1, r6
	b	.L5
.L10:
	ldrd	r0, [sp, #8]
	ldrd	r8, [sp]
	mov	r2, r0
	mov	r3, r1
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_ldivmod(PLT)
	eor	r0, r0, r7
	eor	lr, r1, r6
	mov	r1, r3
	lsl	ip, r0, #8
	umull	r3, r0, r0, r10
	mla	ip, r10, lr, ip
	add	r0, ip, r0
	b	.L9
.L28:
	.align	2
.L27:
	.word	.LANCHOR0-(.LPIC0+8)
	.size	main, .-main
	.data
	.align	3
	.set	.LANCHOR0,. + 0
	.type	values, %object
	.size	values, 72
values:
	.word	0
	.word	0
	.word	1
	.word	0
	.word	7
	.word	0
	.word	0
	.word	-2147483648
	.word	1985229328
	.word	-19088744
	.word	3840
	.word	15728640
	.word	-1
	.word	0
	.word	-1
	.word	-1
	.word	1000000007
	.word	0
	.type	small, %object
	.size	small, 24
small:
	.word	0
	.word	1
	.word	-2147483648
	.word	305419896
	.word	61680
	.word	-1
	.type	h, %object
	.size	h, 8
h:
	.word	1939669891
	.word	342167472
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
