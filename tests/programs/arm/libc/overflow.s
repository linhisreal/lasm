# exit: 134
	.arch armv7-a
	.fpu vfpv3-d16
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
	.file	"overflow.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d %d %d \000"
	.align	2
.LC1:
	.ascii	"%d %d \000"
	.align	2
.LC2:
	.ascii	"%d %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.global	si
	.syntax unified
	.thumb
	.thumb_func
	.type	si, %function
si:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	add	r6, r0, r0, lsr #31
	add	r7, r1, r1, lsr #31
	sub	sp, sp, #12
	asrs	r6, r6, #1
	asrs	r7, r7, #1
	mov	r4, r0
	mov	r5, r1
	mov	r0, r6
	mov	r1, r7
	movs	r3, #5
	str	r3, [sp, #4]
	bl	__addvsi3(PLT)
	mov	r1, r7
	mov	r8, r0
	mov	r0, r6
	asrs	r7, r5, #31
	bl	__subvsi3(PLT)
	movw	r3, #19923
	movt	r3, 4194
	add	r6, r4, #65280
	adds	r6, r6, #255
	mov	r1, #1000
	ands	r6, r6, r4, asr #32
	it	cc
	movcc	r6, r4
	mov	r9, r0
	smull	r2, r3, r3, r5
	asrs	r0, r6, #16
	movw	r6, #21846
	movt	r6, 21845
	rsb	r3, r7, r3, asr #6
	mls	r1, r1, r3, r5
	bl	__mulvsi3(PLT)
	mov	r3, r0
	ldr	r0, .L4
	mov	r2, r9
	mov	r1, r8
.LPIC0:
	add	r0, pc
	bl	printf(PLT)
	smull	r3, r0, r6, r4
	smull	r3, r6, r6, r5
	sub	r0, r0, r4, asr #31
	bl	__negvsi2(PLT)
	mov	r8, r0
	subs	r0, r6, r7
	bl	__absvsi2(PLT)
	mov	r2, r0
	ldr	r0, .L4+4
	mov	r1, r8
.LPIC1:
	add	r0, pc
	bl	printf(PLT)
	add	r2, sp, #4
	mov	r1, r5
	mov	r0, r4
	bl	__mulosi4(PLT)
	mov	r1, r0
	ldr	r0, .L4+8
	ldr	r2, [sp, #4]
.LPIC2:
	add	r0, pc
	bl	printf(PLT)
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L5:
	.align	2
.L4:
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.word	.LC2-(.LPIC2+4)
	.size	si, .-si
	.global	__aeabi_ldivmod
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"%lld %lld %lld \000"
	.align	2
.LC4:
	.ascii	"%lld %lld \000"
	.align	2
.LC5:
	.ascii	"%lld %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.global	di
	.syntax unified
	.thumb
	.thumb_func
	.type	di, %function
di:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r3
	lsr	r8, r1, #31
	adds	r8, r8, r0
	lsr	fp, r5, #31
	adc	r10, r1, #0
	adds	fp, fp, r2
	sub	sp, sp, #36
	adc	r9, r5, #0
	lsr	r8, r8, #1
	lsr	fp, fp, #1
	orr	r8, r8, r10, lsl #31
	orr	fp, fp, r9, lsl #31
	asr	r10, r10, #1
	asr	r9, r9, #1
	mov	r6, r1
	mov	r4, r0
	mov	r7, r2
	movs	r3, #5
	mov	r2, fp
	str	r3, [sp, #28]
	mov	r0, r8
	mov	r3, r9
	mov	r1, r10
	bl	__addvdi3(PLT)
	mov	r2, fp
	mov	lr, r0
	mov	ip, r1
	mov	r3, r9
	mov	r0, r8
	mov	r1, r10
	mov	r9, ip
	mov	r10, lr
	asr	r8, r6, #31
	bl	__subvdi3(PLT)
	mov	r2, #1000
	mov	fp, r0
	str	r1, [sp, #20]
	mov	r0, r7
	mov	r1, r5
	movs	r3, #0
	bl	__aeabi_ldivmod(PLT)
	adds	r1, r8, r4
	adc	r0, r6, #0
	asrs	r1, r0, #31
	bl	__mulvdi3(PLT)
	strd	r0, [sp, #8]
	ldr	r0, .L8
	mov	r2, r10
	ldr	r3, [sp, #20]
	mov	r10, #-1431655766
	str	fp, [sp]
.LPIC3:
	add	r0, pc
	str	r3, [sp, #4]
	mov	r3, r9
	bl	printf(PLT)
	lsrs	r3, r4, #30
	orr	r3, r3, r6, lsl #2
	movw	r9, #43691
	movt	r9, 43690
	bic	r2, r3, #-1073741824
	bic	r3, r4, #-1073741824
	add	r3, r3, r2
	and	r2, r8, #1
	add	r3, r3, r6, lsr #28
	bic	r8, r8, #1
	add	r3, r3, r2
	umull	r2, r1, r9, r3
	bic	r2, r1, #1
	add	r2, r2, r1, lsr #1
	subs	r3, r3, r2
	add	r8, r8, r3
	subs	r0, r4, r8
	sbc	r8, r6, r8, asr #31
	mul	r3, r10, r0
	mla	r3, r9, r8, r3
	umull	r0, r1, r0, r9
	add	r1, r1, r3
	bl	__negvdi2(PLT)
	lsrs	r3, r7, #30
	orr	r3, r3, r5, lsl #2
	mov	r8, r1
	bic	r2, r3, #-1073741824
	bic	r3, r7, #-1073741824
	add	r3, r3, r2
	mov	fp, r0
	add	r3, r3, r5, lsr #28
	asrs	r2, r5, #31
	add	r3, r3, r5, lsr #31
	bic	r2, r2, #1
	umull	r1, r0, r9, r3
	bic	r1, r0, #1
	add	r1, r1, r0, lsr #1
	subs	r3, r3, r1
	add	r3, r3, r2
	subs	r0, r7, r3
	sbc	r3, r5, r3, asr #31
	mul	r1, r10, r0
	mla	r1, r9, r3, r1
	umull	r0, r9, r0, r9
	add	r1, r1, r9
	bl	__absvdi2(PLT)
	strd	r0, [sp]
	ldr	r0, .L8+4
	mov	r2, fp
	mov	r3, r8
.LPIC4:
	add	r0, pc
	bl	printf(PLT)
	mov	r2, r7
	mov	r3, r5
	mov	r0, r4
	mov	r1, r6
	add	r4, sp, #28
	str	r4, [sp]
	bl	__mulodi4(PLT)
	mov	r2, r0
	ldr	r0, .L8+8
	mov	r3, r1
	ldr	r1, [sp, #28]
	str	r1, [sp]
.LPIC5:
	add	r0, pc
	bl	printf(PLT)
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L9:
	.align	2
.L8:
	.word	.LC3-(.LPIC3+4)
	.word	.LC4-(.LPIC4+4)
	.word	.LC5-(.LPIC5+4)
	.size	di, .-di
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"%d %d %lld\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r6, #0
	ldr	r3, .L18
	sub	sp, sp, #20
	mov	r7, r6
.LPIC6:
	add	r3, pc
	add	r10, r3, #80
	mov	r9, r3
	add	r8, r3, #96
	str	r3, [sp, #12]
.L11:
	ldr	r4, [sp, #12]
.L12:
	ldr	r5, [r4]
	mov	r0, r6
	ldr	fp, [r4, #4]
	adds	r4, r4, #16
	mov	r1, r5
	bl	si(PLT)
	mov	r2, r5
	mov	r3, fp
	mov	r0, r6
	mov	r1, r7
	bl	di(PLT)
	cmp	r4, r8
	bne	.L12
	cmp	r9, r10
	beq	.L13
	ldr	r6, [r9, #8]!
	ldr	r7, [r9, #4]
	b	.L11
.L13:
	ldr	r4, .L18+4
	ldr	r8, .L18+8
.LPIC7:
	add	r4, pc
.LPIC8:
	add	r8, pc
	subs	r4, r4, #8
.L14:
	ldr	r7, [r4, #8]!
	mov	r0, r7
	ldr	r6, [r4, #4]
	bl	__clrsbsi2(PLT)
	mov	r5, r0
	mov	r0, r7
	mov	r1, r6
	bl	__clrsbdi2(PLT)
	lsrs	r3, r6, #31
	adds	r3, r3, r7
	mov	r9, r0
	adc	r1, r6, #0
	lsrs	r3, r3, #1
	orr	r0, r3, r1, lsl #31
	asrs	r1, r1, #1
	bl	__negdi2(PLT)
	mov	r2, r9
	mov	r6, r0
	mov	r7, r1
	mov	r0, r8
	mov	r1, r5
	strd	r6, [sp]
	bl	printf(PLT)
	cmp	r4, r10
	bne	.L14
	movs	r0, #0
	bl	fflush(PLT)
	movs	r1, #2
	mov	r0, #1073741824
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	__mulvsi3(PLT)
.L19:
	.align	2
.L18:
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LANCHOR0-(.LPIC7+4)
	.word	.LC6-(.LPIC8+4)
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
	.type	v.0, %object
	.size	v.0, 88
v.0:
	.word	0
	.word	0
	.word	1
	.word	0
	.word	-1
	.word	-1
	.word	7
	.word	0
	.word	2147483647
	.word	0
	.word	-2147483648
	.word	-1
	.word	-1985229329
	.word	19088743
	.word	-1
	.word	2147483647
	.word	0
	.word	-2147483648
	.word	46341
	.word	0
	.word	-65536
	.word	-1
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
