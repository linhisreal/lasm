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
	.file	"arith.c"
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mix, %function
mix:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L2
.LPIC0:
	add	r4, pc
	ldrd	r2, r3, [r4]
	eors	r0, r0, r2
	eors	r1, r1, r3
	movw	r2, #435
	lsls	r3, r0, #8
	mla	r3, r2, r1, r3
	umull	r0, r2, r0, r2
	add	r3, r3, r2
	strd	r0, r3, [r4]
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	.LANCHOR0-(.LPIC0+4)
	.size	mix, .-mix
	.global	__aeabi_uidivmod
	.global	__aeabi_idivmod
	.global	__ctzdi2
	.global	__aeabi_uldivmod
	.global	__aeabi_ldivmod
	.global	__aeabi_uidiv
	.global	__aeabi_idiv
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
	movs	r3, #0
	sub	sp, sp, #44
	str	r3, [sp, #4]
	ldr	r3, .L46
.LPIC2:
	add	r3, pc
	str	r3, [sp, #8]
.L25:
	ldrd	r2, r3, [sp, #4]
	movs	r1, #9
	adds	r0, r2, #3
	add	r3, r3, r2, lsl #3
	ldrd	r4, [r3, #8]
	bl	__aeabi_idivmod(PLT)
	ldr	r3, [sp, #8]
	ldr	r0, [sp, #4]
	add	r1, r3, r1, lsl #3
	ldrd	r8, [r1, #8]
	movs	r1, #6
	bl	__aeabi_idivmod(PLT)
	ldr	r3, [sp, #8]
	and	fp, r8, #63
	add	r1, r3, r1, lsl #2
	ldr	r3, [sp, #4]
	adds	r3, r3, #1
	str	r3, [sp, #4]
	ldr	r6, [r1, #80]
	mov	r0, r3
	movs	r1, #6
	bl	__aeabi_idivmod(PLT)
	ldr	r3, [sp, #8]
	add	r1, r3, r1, lsl #2
	orrs	r3, r4, r5
	ldr	r10, [r1, #80]
	beq	.L26
	cmp	r5, #0
	beq	.L6
	clz	r0, r5
.L44:
	movs	r1, #0
	bl	mix(PLT)
	orrs	r3, r4, r5
	beq	.L27
	mov	r1, r5
	mov	r0, r4
	bl	__ctzdi2(PLT)
	asrs	r1, r0, #31
.L8:
	bl	mix(PLT)
	cmp	r6, #0
	beq	.L28
	clz	r0, r6
	movs	r1, #0
.L9:
	bl	mix(PLT)
	cmp	r6, #0
	beq	.L29
	rbit	r0, r6
	movs	r1, #0
	clz	r0, r0
.L10:
	bl	mix(PLT)
	adds	r0, r4, r8
	adc	r1, r9, r5
	bl	mix(PLT)
	subs	r0, r4, r8
	sbc	r1, r5, r9
	bl	mix(PLT)
	mul	r3, r4, r9
	mla	r3, r8, r5, r3
	umull	r0, r1, r4, r8
	add	r1, r1, r3
	bl	mix(PLT)
	orrs	r3, r8, r9
	beq	.L30
	mov	r2, r8
	mov	r3, r9
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_uldivmod(PLT)
.L11:
	bl	mix(PLT)
	orrs	r3, r8, r9
	beq	.L31
	mov	r2, r8
	mov	r3, r9
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_uldivmod(PLT)
	mov	r0, r2
	mov	r1, r3
.L12:
	bl	mix(PLT)
	orrs	r3, r9, r8
	beq	.L33
	movs	r3, #0
	cmp	r5, #-2147483648
	it	eq
	cmpeq	r3, r4
	bne	.L14
	cmp	r9, #-1
	it	eq
	cmpeq	r8, #-1
	beq	.L33
.L14:
	mov	r2, r8
	mov	r3, r9
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_ldivmod(PLT)
.L13:
	bl	mix(PLT)
	orrs	r3, r9, r8
	beq	.L35
	movs	r3, #0
	cmp	r5, #-2147483648
	it	eq
	cmpeq	r3, r4
	bne	.L16
	cmp	r9, #-1
	it	eq
	cmpeq	r8, #-1
	beq	.L35
.L16:
	mov	r2, r8
	mov	r3, r9
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_ldivmod(PLT)
	mov	r0, r2
	mov	r1, r3
.L15:
	bl	mix(PLT)
	cmp	r10, #0
	beq	.L36
	mov	r1, r10
	mov	r0, r6
	bl	__aeabi_uidiv(PLT)
.L17:
	movs	r1, #0
	bl	mix(PLT)
	cmp	r10, #0
	beq	.L37
	mov	r1, r10
	mov	r0, r6
	bl	__aeabi_uidivmod(PLT)
	mov	r0, r1
.L18:
	movs	r1, #0
	bl	mix(PLT)
	cmp	r10, #0
	beq	.L39
	cmp	r6, #-2147483648
	bne	.L20
	cmp	r10, #-1
	beq	.L39
.L20:
	mov	r1, r10
	mov	r0, r6
	bl	__aeabi_idiv(PLT)
.L19:
	movs	r1, #0
	bl	mix(PLT)
	sub	r2, fp, #32
	rsb	r3, fp, #32
	lsl	r1, r5, fp
	lsl	r2, r4, r2
	orrs	r1, r1, r2
	lsr	r3, r4, r3
	lsl	r0, r4, fp
	orrs	r1, r1, r3
	bl	mix(PLT)
	rsb	r3, fp, #32
	sub	r2, fp, #32
	lsr	r0, r4, fp
	lsl	r3, r5, r3
	str	r3, [sp, #12]
	orrs	r0, r0, r3
	lsr	r2, r5, r2
	orrs	r0, r0, r2
	lsr	r1, r5, fp
	bl	mix(PLT)
	subs	r2, fp, #32
	ldr	r3, [sp, #12]
	lsr	r0, r4, fp
	it	pl
	asrpl	r2, r5, r2
	orr	r0, r0, r3
	asr	r1, r5, fp
	and	fp, r8, #31
	it	pl
	orrpl	r0, r0, r2
	bl	mix(PLT)
	movs	r1, #0
	lsl	r0, r6, fp
	bl	mix(PLT)
	lsr	r0, r6, fp
	movs	r1, #0
	bl	mix(PLT)
	asr	r0, r6, fp
	movs	r1, #0
	bl	mix(PLT)
	lsrs	r0, r4, #13
	lsrs	r1, r5, #13
	orr	r0, r0, r5, lsl #19
	orr	r1, r1, r4, lsl #19
	bl	mix(PLT)
	rev	r0, r5
	rev	r1, r4
	bl	mix(PLT)
	rev	r0, r6
	movs	r1, #0
	bl	mix(PLT)
	movs	r3, #0
	mov	r0, r3
.L22:
	lsr	r2, r6, r3
	adds	r3, r3, #1
	and	r2, r2, #1
	cmp	r3, #32
	orr	r0, r2, r0, lsl #1
	bne	.L22
	uxth	r2, r6
	ubfx	r3, r6, #5, #10
	eors	r3, r3, r2
	sxtb	r2, r10
	eors	r3, r3, r2
	movs	r1, #0
	eors	r0, r0, r3
	bl	mix(PLT)
	umull	fp, r1, r6, r10
	mov	r0, fp
	bl	mix(PLT)
	mov	r0, fp
	smull	r3, r1, r6, r10
	bl	mix(PLT)
	cmp	r4, r8
	sbcs	r3, r5, r9
	mov	r1, #0
	ite	cc
	movcc	r0, #1
	movcs	r0, #0
	bl	mix(PLT)
	cmp	r4, r8
	sbcs	r3, r5, r9
	mov	r1, #0
	ite	lt
	movlt	r0, #1
	movge	r0, #0
	bl	mix(PLT)
	cmp	r4, r8
	sbcs	r3, r5, r9
	mov	r1, #0
	ite	cs
	movcs	r0, #1
	movcc	r0, #0
	bl	mix(PLT)
	cmp	r4, r8
	sbcs	r3, r5, r9
	mov	r1, #0
	ite	ge
	movge	r0, #1
	movlt	r0, #0
	bl	mix(PLT)
	cmp	r6, r10
	ite	cs
	movcs	r0, #0
	movcc	r0, #1
	movs	r1, #0
	bl	mix(PLT)
	cmp	r6, r10
	ite	ge
	movge	r0, #0
	movlt	r0, #1
	movs	r1, #0
	bl	mix(PLT)
	cmp	r5, r9
	it	eq
	cmpeq	r4, r8
	ite	eq
	moveq	r0, #11
	movne	r0, #13
	movs	r1, #0
	add	r8, sp, #16
	bl	mix(PLT)
	ubfx	r0, r4, #4, #8
	movs	r1, #0
	bl	mix(PLT)
	sxtb	r0, r4
	sbfx	r1, r4, #7, #1
	bl	mix(PLT)
	sxth	r0, r4
	sbfx	r1, r4, #15, #1
	bl	mix(PLT)
	mov	r0, r4
	asrs	r1, r4, #31
	movs	r4, #23
	bl	mix(PLT)
	ldr	r3, .L46+4
.LPIC6:
	add	r3, pc
	ldrd	r6, r5, [r3]
	movs	r3, #10
	strb	r3, [sp, #39]
.L24:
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
	bcs	.L24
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
	ldr	r3, [sp, #4]
	cmp	r3, #9
	bne	.L25
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L6:
	clz	r0, r4
	adds	r0, r0, #32
	b	.L44
.L26:
	movs	r0, #64
	b	.L44
.L27:
	movs	r0, #64
	movs	r1, #0
	b	.L8
.L28:
	movs	r0, #32
	mov	r1, r6
	b	.L9
.L29:
	movs	r0, #32
	mov	r1, r6
	b	.L10
.L30:
	movs	r0, #1
	movs	r1, #0
	b	.L11
.L31:
	movs	r0, #2
	movs	r1, #0
	b	.L12
.L33:
	movs	r0, #3
	movs	r1, #0
	b	.L13
.L35:
	movs	r0, #4
	movs	r1, #0
	b	.L15
.L36:
	movs	r0, #5
	b	.L17
.L37:
	movs	r0, #6
	b	.L18
.L39:
	movs	r0, #7
	b	.L19
.L47:
	.align	2
.L46:
	.word	.LANCHOR0-(.LPIC2+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.size	main, .-main
	.data
	.align	3
	.set	.LANCHOR0,. + 0
	.type	h, %object
	.size	h, 8
h:
	.word	1939669891
	.word	342167472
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
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
