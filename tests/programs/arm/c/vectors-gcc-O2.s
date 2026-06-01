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
	.file	"vectors.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	print_num, %function
print_num:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	movw	ip, #52429
	movt	ip, 52428
	sub	sp, sp, #24
	movw	r6, #52428
	movt	r6, 52428
	add	r5, sp, #23
	mov	r2, #23
	mov	r4, #5
	mov	r3, #10
	strb	r3, [sp, #23]
.L4:
	adds	r8, r0, r1
	mov	r7, r0
	adc	r8, r8, #0
	sub	r2, r2, #1
	umull	r3, lr, ip, r8
	bic	r3, lr, #3
	add	r3, r3, lr, lsr #2
	mov	lr, r1
	sub	r8, r8, r3
	subs	r3, r0, r8
	sbc	r10, r1, #0
	umull	r0, r9, r3, ip
	mul	r1, r6, r3
	and	r3, r0, #1
	mla	r1, ip, r10, r1
	lsr	r0, r0, #1
	add	r1, r1, r9
	umull	r3, r9, r3, r4
	orr	r0, r0, r1, lsl #31
	lsr	r1, r1, #1
	adds	r3, r3, r8
	cmp	r7, #10
	add	r3, r3, #48
	sbcs	lr, lr, #0
	strb	r3, [r5, #-1]!
	bcs	.L4
	mov	r1, sp
	mov	r7, #4
	add	r1, r1, r2
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	print_num, .-print_num
	.align	2
	.syntax unified
	.arm
	.type	arith, %function
arith:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	lr, .L23
.LPIC0:
	add	lr, pc, lr
	add	r0, lr, #1616
	sub	r2, lr, #4
	add	ip, lr, #812
	add	r0, r0, #12
	add	lr, lr, #808
.L9:
	ldr	r3, [ip, #4]!
	ldr	r1, [r2, #4]!
	add	r3, r3, r3, lsl #1
	cmp	r2, lr
	add	r3, r3, r1
	sub	r3, r3, r1, asr #2
	str	r3, [r0, #4]!
	bne	.L9
	ldr	r1, .L23+4
.LPIC4:
	add	r1, pc, r1
	add	ip, r1, #2448
	add	r1, r1, #2848
	sub	r2, ip, #2
	add	r1, r1, #6
	add	ip, ip, #404
.L10:
	ldrh	r3, [r2, #2]!
	ldrh	r0, [r1, #2]!
	cmp	r2, ip
	smulbb	r3, r3, r0
	add	r3, r3, #5
	strh	r3, [r2]	@ movhi
	bne	.L10
	ldr	r1, .L23+8
.LPIC7:
	add	r1, pc, r1
	add	ip, r1, #3264
	add	r1, r1, #3456
	sub	r3, ip, #1
	add	r1, r1, #15
	add	ip, ip, #202
.L11:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	ldrb	r0, [r1, #1]!	@ zero_extendqisi2
	cmp	r3, ip
	add	r2, r2, r0
	strb	r2, [r3]
	bne	.L11
	ldr	r4, .L23+12
.LPIC10:
	add	r4, pc, r4
	add	r4, r4, #3680
	sub	r1, r4, #8
	add	r4, r4, #1616
.L12:
	ldr	r2, [r1, #8]!
	adds	r3, r2, r2
	lsr	lr, r2, #5
	ldr	ip, [r1, #4]
	adc	r0, ip, ip
	adds	r3, r3, r2
	orr	lr, lr, ip, lsl #27
	adc	r2, ip, r0
	adds	r3, r3, lr
	str	r3, [r1]
	adc	r3, r2, ip, asr #5
	cmp	r4, r1
	str	r3, [r1, #4]
	bne	.L12
	ldr	r2, .L23+16
	vmov.f32	s12, #1.5e+0
.LPIC12:
	add	r2, pc, r2
	sub	r3, r2, #2880
	sub	r2, r2, #2064
	add	r1, r3, #812
.L13:
	vldr.32	s13, [r3]
	vmov.f32	s15, s12
	vldmia.32	r2!, {s14}
	vmla.f32	s15, s13, s14
	vstmia.32	r3!, {s15}
	cmp	r1, r3
	bne	.L13
	ldr	r2, .L23+20
	vmov.f64	d19, #5.0e-1
	vmov.f64	d18, #2.5e-1
.LPIC14:
	add	r2, pc, r2
	sub	r3, r2, #1248
	add	r2, r2, #376
.L14:
	vldr.64	d17, [r3]
	vmul.f64	d16, d17, d18
	vnmls.f64	d16, d17, d19
	vstmia.64	r3!, {d16}
	cmp	r2, r3
	bne	.L14
	pop	{r4, pc}
.L24:
	.align	2
.L23:
	.word	.LANCHOR0-(.LPIC0+8)
	.word	.LANCHOR0-(.LPIC4+8)
	.word	.LANCHOR0-(.LPIC7+8)
	.word	.LANCHOR0-(.LPIC10+8)
	.word	.LANCHOR1-(.LPIC12+8)
	.word	.LANCHOR1-(.LPIC14+8)
	.size	arith, .-arith
	.align	2
	.syntax unified
	.arm
	.type	logic, %function
logic:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movw	r6, #65295
	ldr	r5, .L45
.LPIC15:
	add	r5, pc, r5
	sub	r0, r5, #4
	add	r2, r5, #812
	add	lr, r5, #1616
	mov	r4, r2
	add	r5, r5, #808
	add	lr, lr, #12
	mov	ip, r0
.L26:
	ldr	r3, [ip, #4]!
	ldr	r1, [r4, #4]!
	and	r3, r3, r6
	cmp	ip, r5
	eor	r1, r1, #85
	orr	r3, r3, r1
	str	r3, [lr, #4]!
	bne	.L26
	ldr	lr, .L45+4
	mov	r1, r2
.LPIC19:
	add	lr, pc, lr
	add	lr, lr, #1616
	add	lr, lr, #8
.L27:
	ldr	r3, [r0, #4]!
	ldr	ip, [r1, #4]!
	cmp	r3, ip
	movlt	r3, ip
	cmp	r1, lr
	str	r3, [r0]
	bne	.L27
.L28:
	ldr	r3, [r2, #4]!
	cmp	r3, #0
	rsblt	r3, r3, #0
	cmp	r2, lr
	str	r3, [r2]
	bne	.L28
	ldr	ip, .L45+8
.LPIC20:
	add	ip, pc, ip
	add	r4, ip, #3264
	add	ip, ip, #3456
	sub	r3, r4, #1
	add	ip, ip, #15
	add	r4, r4, #202
.L31:
	ldrb	r2, [ip, #1]!	@ zero_extendqisi2
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	sub	r0, r2, r1
	sub	lr, r1, r2
	cmp	r1, r2
	uxtbhi	r2, lr
	uxtbls	r2, r0
	cmp	r3, r4
	strb	r2, [r3]
	bne	.L31
	ldr	r1, .L45+12
.LPIC23:
	add	r1, pc, r1
	add	ip, r1, #2848
	add	r1, r1, #2432
	add	r2, ip, #6
	add	r1, r1, #14
	add	ip, ip, #412
.L33:
	ldrsh	r3, [r2, #2]!
	ldrsh	r0, [r1, #2]!
	cmp	r0, r3
	lslne	r3, r3, #1
	moveq	r3, #1
	sxthne	r3, r3
	cmp	ip, r2
	strh	r3, [r2]	@ movhi
	bne	.L33
	ldr	r2, .L45+16
.LPIC26:
	add	r2, pc, r2
	sub	r3, r2, #2880
	sub	r2, r2, #2064
	add	r1, r3, #812
.L35:
	vldr.32	s14, [r3]
	vldmia.32	r2!, {s15}
	vcmpe.f32	s15, s14
	vmrs	APSR_nzcv, FPSCR
	vmovle.f32	s15, s14
	vstmia.32	r3!, {s15}
	cmp	r1, r3
	bne	.L35
	pop	{r4, r5, r6, pc}
.L46:
	.align	2
.L45:
	.word	.LANCHOR0-(.LPIC15+8)
	.word	.LANCHOR0-(.LPIC19+8)
	.word	.LANCHOR0-(.LPIC20+8)
	.word	.LANCHOR0-(.LPIC23+8)
	.word	.LANCHOR1-(.LPIC26+8)
	.size	logic, .-logic
	.align	2
	.syntax unified
	.arm
	.type	widen, %function
widen:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L64
	push	{r4, r5, r6, r7, lr}
.LPIC28:
	add	r0, pc, r0
	add	r5, r0, #2448
	add	r1, r0, #1616
	sub	ip, r5, #2
	add	r0, r0, #2848
	add	r1, r1, #12
	add	r0, r0, #6
	add	r5, r5, #404
	mov	lr, r1
	mov	r2, ip
.L48:
	ldrh	r3, [r2, #2]!
	ldrh	r4, [r0, #2]!
	cmp	r2, r5
	smulbb	r3, r3, r4
	str	r3, [lr, #4]!
	bne	.L48
	ldr	r0, .L64+4
.LPIC32:
	add	r0, pc, r0
	add	r5, r0, #3264
	add	r0, r0, #3456
	sub	lr, r5, #1
	add	r0, r0, #15
	add	r5, r5, #202
	mov	r2, lr
.L49:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	ldrb	r4, [r0, #1]!	@ zero_extendqisi2
	cmp	r2, r5
	add	r3, r3, r4
	strh	r3, [ip, #2]!	@ movhi
	bne	.L49
	ldr	r7, .L64+8
.LPIC35:
	add	r7, pc, r7
	sub	r5, r7, #4
	add	ip, r7, #812
	add	r0, r7, #3664
	mov	r6, ip
	add	r7, r7, #808
	add	r0, r0, #8
	mov	r4, r5
.L50:
	ldr	r2, [r4, #4]!
	ldr	r3, [r6, #4]!
	cmp	r4, r7
	smull	r2, r3, r2, r3
	str	r2, [r0, #8]!
	str	r3, [r0, #4]
	bne	.L50
	ldr	r2, .L64+12
.LPIC39:
	add	r2, pc, r2
	sub	r3, r2, #2880
	sub	r2, r2, #1248
	add	r0, r3, #812
.L51:
	vldmia.32	r3!, {s15}
	vcvt.f64.f32	d16, s15
	cmp	r3, r0
	vstmia.64	r2!, {d16}
	bne	.L51
	ldr	r2, .L64+16
.LPIC41:
	add	r2, pc, r2
	sub	r2, r2, #2064
	add	r0, r2, #812
	mov	r3, r2
.L52:
	vldmia.32	r3!, {s15}
	vcvt.s32.f32	s15, s15
	cmp	r3, r0
	vmov	r4, s15	@ int
	str	r4, [r5, #4]!
	bne	.L52
	ldr	r3, .L64+20
.LPIC42:
	add	r3, pc, r3
	add	r3, r3, #1616
	add	r3, r3, #8
.L53:
	vldr.32	s15, [ip, #4]	@ int
	add	ip, ip, #4
	cmp	ip, r3
	vcvt.f32.s32	s15, s15
	vstmia.32	r2!, {s15}
	bne	.L53
	ldr	r2, .L64+24
.LPIC43:
	add	r2, pc, r2
	add	r2, r2, #2432
	add	r2, r2, #8
.L54:
	ldr	r3, [r1, #4]!
	cmp	r2, r1
	asr	r3, r3, #4
	strb	r3, [lr, #1]!
	bne	.L54
	pop	{r4, r5, r6, r7, pc}
.L65:
	.align	2
.L64:
	.word	.LANCHOR0-(.LPIC28+8)
	.word	.LANCHOR0-(.LPIC32+8)
	.word	.LANCHOR0-(.LPIC35+8)
	.word	.LANCHOR1-(.LPIC39+8)
	.word	.LANCHOR1-(.LPIC41+8)
	.word	.LANCHOR0-(.LPIC42+8)
	.word	.LANCHOR0-(.LPIC43+8)
	.size	widen, .-widen
	.align	2
	.syntax unified
	.arm
	.type	reduce, %function
reduce:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	ip, #0
	ldr	r7, .L76+4
	mov	r6, #-2147483647
	mov	r8, ip
.LPIC44:
	add	r7, pc, r7
	mvn	r5, #-2147483648
	sub	r2, r7, #4
	add	r9, r7, #812
	mov	lr, r2
	add	r7, r7, #808
.L67:
	ldr	r3, [lr, #4]!
	ldr	r4, [r9, #4]!
	adds	r0, r3, ip
	adc	r1, r8, r3, asr #31
	cmp	r6, r3
	movlt	r6, r3
	cmp	r5, r4
	movge	r5, r4
	mov	ip, r0
	mov	r8, r1
	cmp	lr, r7
	bne	.L67
	ldr	lr, .L76+8
	mov	r4, #0
	mov	r8, r4
.LPIC47:
	add	lr, pc, lr
	add	lr, lr, #3264
	sub	ip, lr, #1
	add	lr, lr, #202
.L68:
	ldrb	r3, [ip, #1]!	@ zero_extendqisi2
	cmp	r3, r4
	add	r8, r8, r3
	movcs	r4, r3
	cmp	ip, lr
	bne	.L68
	ldr	ip, .L76+12
	vldr.32	s15, .L76
.LPIC49:
	add	ip, pc, ip
	sub	r3, ip, #2880
	sub	ip, ip, #2064
	add	lr, r3, #812
.L69:
	vldmia.32	r3!, {s13}
	vldmia.32	ip!, {s14}
	cmp	r3, lr
	vmla.f32	s15, s13, s14
	bne	.L69
	ldr	r3, .L76+16
	mov	r9, #0
.LPIC51:
	add	r3, pc, r3
	add	r3, r3, #1616
	add	r3, r3, #12
.L70:
	ldr	lr, [r2, #4]!
	ldr	ip, [r3, #4]!
	cmp	lr, ip
	addeq	r9, r9, #1
	cmp	r2, r7
	bne	.L70
	bl	print_num(PLT)
	mov	r0, r6
	asr	r1, r6, #31
	bl	print_num(PLT)
	mov	r0, r5
	asr	r1, r5, #31
	bl	print_num(PLT)
	mov	r0, r8
	mov	r1, #0
	bl	print_num(PLT)
	mov	r0, r4
	mov	r1, #0
	bl	print_num(PLT)
	vmov	r0, s15	@ int
	mov	r1, #0
	bl	print_num(PLT)
	mov	r0, r9
	asr	r1, r9, #31
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	print_num(PLT)
.L77:
	.align	2
.L76:
	.word	0
	.word	.LANCHOR0-(.LPIC44+8)
	.word	.LANCHOR0-(.LPIC47+8)
	.word	.LANCHOR1-(.LPIC49+8)
	.word	.LANCHOR0-(.LPIC51+8)
	.size	reduce, .-reduce
	.align	2
	.syntax unified
	.arm
	.type	shuffle, %function
shuffle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	ip, .L87
	push	{r4, r5, r6, lr}
.LPIC52:
	add	ip, pc, ip
	sub	r3, ip, #4
	add	r2, ip, #812
	add	ip, ip, #400
.L79:
	ldr	r1, [r3, #4]!
	ldr	r0, [r2, #-4]!
	str	r0, [r3]
	cmp	r3, ip
	str	r1, [r2]
	bne	.L79
	ldr	ip, .L87+4
.LPIC55:
	add	ip, pc, ip
	add	ip, ip, #3264
	sub	r3, ip, #1
	add	r2, ip, #203
	add	ip, ip, #100
.L80:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	ldrb	r0, [r2, #-1]!	@ zero_extendqisi2
	strb	r0, [r3]
	cmp	r3, ip
	strb	r1, [r2]
	bne	.L80
	ldr	r0, .L87+8
	mov	r3, #0
.LPIC58:
	add	r0, pc, r0
	add	lr, r0, #1616
	add	ip, r0, #2848
	add	lr, lr, #12
	add	ip, ip, #6
	add	r4, r0, #2448
.L81:
	add	r6, r0, r3, lsl #1
	add	r5, r3, r4
	ldr	r1, [r0, r3, lsl #1]
	ldrh	r2, [r3, r4]
	add	r3, r3, #4
	ldr	r6, [r6, #4]
	cmp	r3, #404
	ldrh	r5, [r5, #2]
	add	r1, r1, r6
	str	r1, [lr, #4]!
	sub	r2, r2, r5
	strh	r2, [ip, #2]!	@ movhi
	bne	.L81
	pop	{r4, r5, r6, pc}
.L88:
	.align	2
.L87:
	.word	.LANCHOR0-(.LPIC52+8)
	.word	.LANCHOR0-(.LPIC55+8)
	.word	.LANCHOR0-(.LPIC58+8)
	.size	shuffle, .-shuffle
	.align	2
	.syntax unified
	.arm
	.type	report, %function
report:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L113
	mov	r1, #4016
	movt	r1, 5221
	push	{r4, lr}
.LPIC64:
	add	r2, pc, r2
	add	lr, r2, #808
	movw	r0, #899
	movt	r0, 29597
	sub	r2, r2, #1
	add	lr, lr, #3
	movw	ip, #435
.L90:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L90
	bl	print_num(PLT)
	ldr	lr, .L113+4
	mov	r1, #4016
	movt	r1, 5221
.LPIC66:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	add	r2, lr, #812
	add	lr, lr, #1616
	add	r2, r2, #3
	add	lr, lr, #11
	movw	ip, #435
.L91:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L91
	bl	print_num(PLT)
	ldr	lr, .L113+8
	mov	r1, #4016
	movt	r1, 5221
.LPIC68:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	add	r2, lr, #1616
	add	lr, lr, #2432
	add	r2, r2, #15
	add	lr, lr, #11
	movw	ip, #435
.L92:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L92
	bl	print_num(PLT)
	ldr	lr, .L113+12
	mov	r1, #4016
	movt	r1, 5221
.LPIC70:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	add	r2, lr, #2432
	add	lr, lr, #2848
	add	r2, r2, #15
	add	lr, lr, #5
	movw	ip, #435
.L93:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L93
	bl	print_num(PLT)
	ldr	lr, .L113+16
	mov	r1, #4016
	movt	r1, 5221
.LPIC72:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	add	r2, lr, #2848
	add	lr, lr, #3248
	add	r2, r2, #7
	add	lr, lr, #13
	movw	ip, #435
.L94:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L94
	bl	print_num(PLT)
	ldr	lr, .L113+20
	mov	r1, #4016
	movt	r1, 5221
.LPIC74:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	add	lr, lr, #3264
	sub	ip, lr, #1
	add	lr, lr, #202
	movw	r2, #435
.L95:
	ldrb	r3, [ip, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, ip
	lsl	r3, r0, #8
	mla	r3, r2, r1, r3
	umull	r0, r1, r0, r2
	add	r1, r3, r1
	bne	.L95
	bl	print_num(PLT)
	ldr	lr, .L113+24
	mov	r1, #4016
	movt	r1, 5221
.LPIC76:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	add	lr, lr, #3472
	sub	ip, lr, #1
	add	lr, lr, #202
	movw	r2, #435
.L96:
	ldrb	r3, [ip, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, ip
	lsl	r3, r0, #8
	mla	r3, r2, r1, r3
	umull	r0, r1, r0, r2
	add	r1, r3, r1
	bne	.L96
	bl	print_num(PLT)
	ldr	lr, .L113+28
	mov	r1, #4016
	movt	r1, 5221
.LPIC78:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	add	r2, lr, #3664
	add	lr, lr, #5248
	add	r2, r2, #15
	add	lr, lr, #55
	movw	ip, #435
.L97:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L97
	bl	print_num(PLT)
	ldr	lr, .L113+32
	mov	r1, #4016
	movt	r1, 5221
.LPIC80:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	sub	r2, lr, #2880
	sub	lr, lr, #2064
	sub	r2, r2, #1
	sub	lr, lr, #5
	movw	ip, #435
.L98:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L98
	bl	print_num(PLT)
	ldr	lr, .L113+36
	mov	r1, #4016
	movt	r1, 5221
.LPIC82:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	sub	r2, lr, #2064
	sub	lr, lr, #1248
	sub	r2, r2, #1
	sub	lr, lr, #5
	movw	ip, #435
.L99:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L99
	bl	print_num(PLT)
	ldr	lr, .L113+40
	mov	r1, #4016
	movt	r1, 5221
.LPIC84:
	add	lr, pc, lr
	movw	r0, #899
	movt	r0, 29597
	sub	r2, lr, #1248
	add	lr, lr, #372
	sub	r2, r2, #1
	add	lr, lr, #3
	movw	ip, #435
.L100:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	eor	r0, r0, r3
	cmp	lr, r2
	lsl	r3, r0, #8
	mla	r3, ip, r1, r3
	umull	r0, r1, r0, ip
	add	r1, r3, r1
	bne	.L100
	pop	{r4, lr}
	b	print_num(PLT)
.L114:
	.align	2
.L113:
	.word	.LANCHOR0-(.LPIC64+8)
	.word	.LANCHOR0-(.LPIC66+8)
	.word	.LANCHOR0-(.LPIC68+8)
	.word	.LANCHOR0-(.LPIC70+8)
	.word	.LANCHOR0-(.LPIC72+8)
	.word	.LANCHOR0-(.LPIC74+8)
	.word	.LANCHOR0-(.LPIC76+8)
	.word	.LANCHOR0-(.LPIC78+8)
	.word	.LANCHOR1-(.LPIC80+8)
	.word	.LANCHOR1-(.LPIC82+8)
	.word	.LANCHOR1-(.LPIC84+8)
	.size	report, .-report
	.align	2
	.syntax unified
	.arm
	.type	fill.constprop.0, %function
fill.constprop.0:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movw	r1, #20077
	movt	r1, 16838
	ldr	r3, .L119+8
	sub	sp, sp, #36
	ldr	r2, .L119+12
.LPIC93:
	add	r3, pc, r3
	vldr.64	d17, .L119
.LPIC86:
	add	r2, pc, r2
	sub	fp, r3, #1248
	sub	r10, r3, #2880
	add	r7, r2, #2432
	add	r6, r2, #2848
	add	r5, r2, #3248
	add	r4, r2, #3456
	add	ip, r2, #3664
	sub	lr, r2, #4
	add	r8, r2, #812
	add	r2, r2, #808
	str	r2, [sp, #8]
	mov	r2, fp
	sub	r9, r3, #2064
	mov	fp, r10
	add	r7, r7, #14
	add	r6, r6, #6
	add	r5, r5, #15
	add	ip, ip, #8
	mov	r3, #7
	mov	r10, r2
	add	r4, r4, #15
	str	r1, [sp, #12]
	movw	r1, #19923
	movt	r1, 4194
	str	r4, [sp, #4]
	str	r1, [sp, #16]
	movw	r1, #21387
	movt	r1, 1539
	str	r1, [sp, #20]
	movw	r1, #12737
	movt	r1, 20833
	str	r1, [sp, #24]
	movw	r1, #61441
	movt	r1, 255
	str	r1, [sp, #28]
.L116:
	ldr	r1, [sp, #12]
	movw	r2, #12345
	movw	r0, #7919
	mla	r3, r1, r3, r2
	mov	r2, #0
	mvn	r1, #255
	umlal	r2, r1, r3, r0
	str	r2, [ip, #8]!
	ldr	r2, [sp, #20]
	str	r1, [ip, #4]
	umull	r1, r2, r2, r3
	ldr	r1, [sp, #24]
	umull	r0, r1, r1, r3
	ldr	r0, [sp, #28]
	umull	r4, r0, r0, r3
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #12
	sub	r0, r3, r0
	vmov	s15, r0	@ int
	sub	r0, r3, r2
	vcvt.f64.s32	d16, s15
	add	r2, r2, r0, lsr #1
	movw	r0, #2001
	lsr	r2, r2, #10
	vmul.f64	d16, d16, d17
	mls	r2, r0, r2, r3
	sub	r2, r2, #1000
	vmov	s15, r2	@ int
	sub	r2, r3, r1
	vstmia.64	r10!, {d16}
	vcvt.f32.s32	s15, s15, #3
	add	r1, r1, r2, lsr #1
	movw	r2, #777
	lsr	r1, r1, #9
	vstmia.32	fp!, {s15}
	mls	r1, r2, r1, r3
	ldr	r2, [sp, #16]
	vmov	s15, r1	@ int
	vcvt.f32.s32	s15, s15, #2
	umull	r1, r2, r2, r3
	mov	r1, #1000
	lsr	r2, r2, #6
	vstmia.32	r9!, {s15}
	mls	r2, r1, r2, r3
	ldr	r1, [sp, #4]
	sub	r2, r2, #500
	str	r2, [r8, #4]!
	lsr	r2, r3, #8
	sub	r2, r2, #4194304
	str	r2, [lr, #4]!
	ldr	r2, [sp, #8]
	cmp	lr, r2
	lsr	r2, r3, #3
	strh	r2, [r7, #2]!	@ movhi
	lsr	r2, r3, #11
	strh	r2, [r6, #2]!	@ movhi
	lsr	r2, r3, #5
	strb	r2, [r5, #1]!
	lsr	r2, r3, #17
	strb	r2, [r1, #1]!
	str	r1, [sp, #4]
	bne	.L116
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L120:
	.align	3
.L119:
	.word	0
	.word	1068498944
	.word	.LANCHOR1-(.LPIC93+8)
	.word	.LANCHOR0-(.LPIC86+8)
	.size	fill.constprop.0, .-fill.constprop.0
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	fill.constprop.0(PLT)
	bl	arith(PLT)
	bl	report(PLT)
	bl	logic(PLT)
	bl	report(PLT)
	bl	widen(PLT)
	bl	report(PLT)
	bl	reduce(PLT)
	bl	shuffle(PLT)
	bl	report(PLT)
	mov	r0, #0
	pop	{r4, pc}
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.set	.LANCHOR1,. + 8184
	.type	a, %object
	.size	a, 812
a:
	.space	812
	.space	4
	.type	b, %object
	.size	b, 812
b:
	.space	812
	.space	4
	.type	c, %object
	.size	c, 812
c:
	.space	812
	.space	4
	.type	s, %object
	.size	s, 406
s:
	.space	406
	.space	2
	.type	t, %object
	.size	t, 406
t:
	.space	406
	.space	2
	.type	u, %object
	.size	u, 203
u:
	.space	203
	.space	5
	.type	w, %object
	.size	w, 203
w:
	.space	203
	.space	5
	.type	l, %object
	.size	l, 1624
l:
	.space	1624
	.type	f, %object
	.size	f, 812
f:
	.space	812
	.space	4
	.type	g, %object
	.size	g, 812
g:
	.space	812
	.space	4
	.type	d, %object
	.size	d, 1624
d:
	.space	1624
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
