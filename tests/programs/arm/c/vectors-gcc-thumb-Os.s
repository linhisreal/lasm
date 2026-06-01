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
	.file	"vectors.c"
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hash, %function
hash:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r2, r2, r0
	mov	r4, r0
	ldr	r1, .L4
	movw	r6, #435
	ldr	r0, .L4+4
.L2:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	eors	r3, r3, r0
	cmp	r2, r4
	lsl	r5, r3, #8
	mla	r5, r6, r1, r5
	umull	r0, r1, r3, r6
	add	r1, r1, r5
	bne	.L2
	pop	{r4, r5, r6, pc}
.L5:
	.align	2
.L4:
	.word	342167472
	.word	1939669891
	.size	hash, .-hash
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	arith, %function
arith:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L19
	movs	r1, #0
	push	{r4, r5, lr}
.LPIC0:
	add	r2, pc
	add	r5, r2, #812
	add	r0, r2, #1624
.L7:
	ldr	r3, [r5], #4
	adds	r1, r1, #1
	ldr	r4, [r2], #4
	cmp	r1, #203
	add	r3, r3, r3, lsl #1
	add	r3, r3, r4
	sub	r3, r3, r4, asr #2
	str	r3, [r0], #4
	bne	.L7
	ldr	r2, .L19+4
	movs	r1, #0
.LPIC3:
	add	r2, pc
	addw	r0, r2, #2436
	addw	r2, r2, #2842
.L8:
	ldrsh	r3, [r0]
	adds	r1, r1, #1
	ldrsh	r4, [r2], #2
	cmp	r1, #203
	smulbb	r3, r3, r4
	add	r3, r3, #5
	strh	r3, [r0], #2	@ movhi
	bne	.L8
	ldr	r3, .L19+8
	movs	r2, #0
.LPIC5:
	add	r3, pc
	add	r1, r3, #3248
	addw	r3, r3, #3451
.L9:
	ldrb	r0, [r1]	@ zero_extendqisi2
	adds	r2, r2, #1
	ldrb	r4, [r3], #1	@ zero_extendqisi2
	cmp	r2, #203
	add	r0, r0, r4
	strb	r0, [r1], #1
	bne	.L9
	ldr	r1, .L19+12
	movs	r5, #0
.LPIC7:
	add	r1, pc
	addw	r1, r1, #3656
.L10:
	ldrd	r3, r4, [r1]
	adds	r5, r5, #1
	adds	r2, r3, r3
	adc	r0, r4, r4
	adds	r2, r2, r3
	lsr	r3, r3, #5
	adc	r0, r4, r0
	orr	r3, r3, r4, lsl #27
	adds	r2, r2, r3
	str	r2, [r1], #8
	adc	r0, r0, r4, asr #5
	cmp	r5, #203
	str	r0, [r1, #-4]
	bne	.L10
	ldr	r3, .L19+16
	movs	r2, #0
	vmov.f32	s14, #1.5e+0
.LPIC8:
	add	r3, pc
	add	r1, r3, #936
	addw	r3, r3, #1748
.L11:
	vldr.32	s12, [r1]
	vmov.f32	s15, s14
	vldmia.32	r3!, {s13}
	adds	r2, r2, #1
	cmp	r2, #203
	vmla.f32	s15, s12, s13
	vstmia.32	r1!, {s15}
	bne	.L11
	ldr	r3, .L19+20
	movs	r2, #0
	vmov.f64	d18, #5.0e-1
	vmov.f64	d19, #2.5e-1
.LPIC10:
	add	r3, pc
	add	r3, r3, #2560
.L12:
	vldr.64	d17, [r3]
	adds	r2, r2, #1
	cmp	r2, #203
	vmul.f64	d16, d17, d19
	vnmls.f64	d16, d17, d18
	vstmia.64	r3!, {d16}
	bne	.L12
	pop	{r4, r5, pc}
.L20:
	.align	2
.L19:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LANCHOR0-(.LPIC3+4)
	.word	.LANCHOR0-(.LPIC5+4)
	.word	.LANCHOR0-(.LPIC7+4)
	.word	.LANCHOR1-(.LPIC8+4)
	.word	.LANCHOR1-(.LPIC10+4)
	.size	arith, .-arith
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	logic, %function
logic:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L41
	movs	r3, #0
	push	{r4, r5, r6, r7, lr}
	movw	ip, #65295
.LPIC11:
	add	r2, pc
	add	r1, r2, #812
	add	r5, r2, #1624
	mov	r6, r1
	mov	r7, r2
.L22:
	ldr	r0, [r7], #4
	adds	r3, r3, #1
	ldr	r4, [r6], #4
	cmp	r3, #203
	and	r0, r0, ip
	eor	r4, r4, #85
	orr	r0, r0, r4
	str	r0, [r5], #4
	bne	.L22
	mov	r0, r1
.L23:
	ldr	r5, [r0], #4
	ldr	r4, [r2]
	cmp	r5, r4
	ite	ge
	strge	r5, [r2], #4
	strlt	r4, [r2], #4
	subs	r3, r3, #1
	bne	.L23
	movs	r3, #203
.L24:
	ldr	r2, [r1]
	cmp	r2, #0
	it	lt
	rsblt	r2, r2, #0
	subs	r3, r3, #1
	str	r2, [r1], #4
	bne	.L24
	ldr	r2, .L41+4
	movs	r0, #203
.LPIC14:
	add	r2, pc
	add	r4, r2, #3248
	addw	r2, r2, #3451
.L27:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	ldrb	r1, [r4], #1	@ zero_extendqisi2
	cmp	r1, r3
	itete	ls
	subls	r3, r3, r1
	subhi	r1, r1, r3
	uxtbls	r3, r3
	uxtbhi	r3, r1
	subs	r0, r0, #1
	strb	r3, [r4, #-1]
	bne	.L27
	ldr	r2, .L41+8
	movs	r1, #203
.LPIC16:
	add	r2, pc
	addw	r0, r2, #2842
	addw	r2, r2, #2436
.L29:
	ldrsh	r3, [r0], #2
	ldrsh	r4, [r2], #2
	cmp	r3, r4
	itet	ne
	lslne	r3, r3, #1
	moveq	r3, #1
	sxthne	r3, r3
	subs	r1, r1, #1
	strh	r3, [r0, #-2]	@ movhi
	bne	.L29
	ldr	r3, .L41+12
	movs	r2, #203
.LPIC18:
	add	r3, pc
	add	r1, r3, #936
	addw	r3, r3, #1748
.L32:
	vldr.32	s15, [r1]
	vldmia.32	r3!, {s14}
	vcmp.f32	s15, s14
	vmrs	APSR_nzcv, FPSCR
	it	mi
	vmovmi.f32	s15, s14
	subs	r2, r2, #1
	vstmia.32	r1!, {s15}
	bne	.L32
	pop	{r4, r5, r6, r7, pc}
.L42:
	.align	2
.L41:
	.word	.LANCHOR0-(.LPIC11+4)
	.word	.LANCHOR0-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC16+4)
	.word	.LANCHOR1-(.LPIC18+4)
	.size	logic, .-logic
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	widen, %function
widen:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L58
	movs	r3, #0
	push	{r4, r5, r6, r7, lr}
.LPIC20:
	add	r2, pc
	addw	r0, r2, #2436
	addw	r5, r2, #2842
	add	r2, r2, #1624
	mov	r6, r0
	mov	r4, r2
.L44:
	ldrsh	r7, [r6], #2
	adds	r3, r3, #1
	ldrsh	r1, [r5], #2
	cmp	r3, #203
	mul	r1, r7, r1
	str	r1, [r4], #4
	bne	.L44
	ldr	r1, .L58+4
	movs	r3, #0
.LPIC23:
	add	r1, pc
	add	r4, r1, #3248
	addw	r1, r1, #3451
	mov	r6, r4
.L45:
	ldrb	r5, [r6], #1	@ zero_extendqisi2
	adds	r3, r3, #1
	ldrb	r7, [r1], #1	@ zero_extendqisi2
	cmp	r3, #203
	add	r5, r5, r7
	strh	r5, [r0], #2	@ movhi
	bne	.L45
	ldr	r0, .L58+8
.LPIC25:
	add	r0, pc
	add	r6, r0, #812
	addw	r1, r0, #3656
	mov	ip, r6
	mov	lr, r0
.L46:
	ldr	r7, [lr], #4
	subs	r3, r3, #1
	ldr	r5, [ip], #4
	smull	r7, r5, r7, r5
	strd	r7, r5, [r1]
	add	r1, r1, #8
	bne	.L46
	ldr	r3, .L58+12
	movs	r1, #203
.LPIC28:
	add	r3, pc
	add	r5, r3, #936
	add	r3, r3, #2560
.L47:
	vldmia.32	r5!, {s15}
	subs	r1, r1, #1
	vcvt.f64.f32	d16, s15
	vstmia.64	r3!, {d16}
	bne	.L47
	ldr	r1, .L58+16
	movs	r3, #203
.LPIC30:
	add	r1, pc
	addw	r1, r1, #1748
	mov	r5, r1
.L48:
	vldmia.32	r5!, {s15}
	subs	r3, r3, #1
	vcvt.s32.f32	s15, s15
	vstmia.32	r0!, {s15}	@ int
	bne	.L48
	movs	r3, #203
.L49:
	vldmia.32	r6!, {s15}	@ int
	subs	r3, r3, #1
	vcvt.f32.s32	s15, s15
	vstmia.32	r1!, {s15}
	bne	.L49
.L50:
	ldr	r1, [r2], #4
	adds	r3, r3, #1
	cmp	r3, #203
	asr	r1, r1, #4
	strb	r1, [r4], #1
	bne	.L50
	pop	{r4, r5, r6, r7, pc}
.L59:
	.align	2
.L58:
	.word	.LANCHOR0-(.LPIC20+4)
	.word	.LANCHOR0-(.LPIC23+4)
	.word	.LANCHOR0-(.LPIC25+4)
	.word	.LANCHOR1-(.LPIC28+4)
	.word	.LANCHOR1-(.LPIC30+4)
	.size	widen, .-widen
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	shuffle, %function
shuffle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L67
	movs	r3, #101
	push	{r4, r5, r6, lr}
.LPIC31:
	add	r2, pc
	add	r1, r2, #812
	mov	r0, r2
.L61:
	ldr	r4, [r0]
	subs	r3, r3, #1
	ldr	r5, [r1, #-4]!
	str	r5, [r0], #4
	str	r4, [r1]
	bne	.L61
	ldr	r1, .L67+4
.LPIC33:
	add	r1, pc
	add	r0, r1, #3248
	addw	r1, r1, #3451
.L62:
	ldrb	r4, [r0]	@ zero_extendqisi2
	adds	r3, r3, #1
	ldrb	r5, [r1, #-1]!	@ zero_extendqisi2
	cmp	r3, #101
	strb	r5, [r0], #1
	strb	r4, [r1]
	bne	.L62
	ldr	r3, .L67+8
	movs	r0, #0
.LPIC35:
	add	r3, pc
	add	r5, r3, #1624
	addw	r1, r3, #2436
	addw	r3, r3, #2842
.L63:
	ldrd	r4, r6, [r2]
	adds	r0, r0, #1
	adds	r2, r2, #8
	adds	r1, r1, #4
	add	r4, r4, r6
	ldrh	r6, [r1, #-2]
	str	r4, [r5], #4
	cmp	r0, #101
	ldrh	r4, [r1, #-4]
	sub	r4, r4, r6
	strh	r4, [r3], #2	@ movhi
	bne	.L63
	pop	{r4, r5, r6, pc}
.L68:
	.align	2
.L67:
	.word	.LANCHOR0-(.LPIC31+4)
	.word	.LANCHOR0-(.LPIC33+4)
	.word	.LANCHOR0-(.LPIC35+4)
	.size	shuffle, .-shuffle
	.global	__aeabi_uidivmod
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	fill.constprop.0, %function
fill.constprop.0:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, #0
	ldr	r5, .L72+12
	ldr	r6, .L72+16
	movs	r4, #7
	vpush.64	{d8}
	sub	sp, sp, #28
.LPIC38:
	add	r5, pc
.LPIC44:
	add	r6, pc
	add	r8, r6, #936
	addw	r7, r6, #1748
	addw	fp, r5, #3451
	addw	r9, r5, #3656
	add	r6, r6, #2560
	vldr.64	d8, .L72
	add	r3, r5, #812
	str	r3, [sp, #16]
	addw	r3, r5, #2436
	str	r3, [sp, #12]
	addw	r3, r5, #2842
	str	r3, [sp, #8]
	add	r3, r5, #3248
	str	r3, [sp, #4]
.L70:
	ldr	r3, .L72+8
	movw	r2, #12345
	mov	r1, #1000
	mla	r4, r3, r4, r2
	mov	r0, r4
	lsrs	r2, r4, #8
	sub	r2, r2, #4194304
	str	r2, [r5], #4
	bl	__aeabi_uidivmod(PLT)
	ldr	r3, [sp, #16]
	sub	r1, r1, #500
	lsrs	r2, r4, #3
	movs	r0, #0
	str	r1, [r3], #4
	mvn	r1, #255
	str	r3, [sp, #16]
	ldr	r3, [sp, #12]
	strh	r2, [r3], #2	@ movhi
	lsrs	r2, r4, #11
	str	r3, [sp, #12]
	ldr	r3, [sp, #8]
	strh	r2, [r3], #2	@ movhi
	lsrs	r2, r4, #5
	str	r3, [sp, #8]
	ldr	r3, [sp, #4]
	strb	r2, [r3], #1
	lsrs	r2, r4, #17
	strb	r2, [fp], #1
	add	r2, r9, r10
	str	r3, [sp, #4]
	movw	r3, #7919
	umlal	r0, r1, r4, r3
	str	r0, [r9, r10]
	mov	r0, r4
	str	r1, [r2, #4]
	movw	r1, #2001
	bl	__aeabi_uidivmod(PLT)
	sub	r1, r1, #1000
	vmov	s15, r1	@ int
	mov	r0, r4
	movw	r1, #777
	vcvt.f32.s32	s15, s15, #3
	vstmia.32	r8!, {s15}
	bl	__aeabi_uidivmod(PLT)
	vmov	s15, r1	@ int
	mov	r0, r4
	movw	r1, #4097
	vcvt.f32.s32	s15, s15, #2
	add	r2, r6, r10
	str	r2, [sp, #20]
	add	r10, r10, #8
	vstmia.32	r7!, {s15}
	bl	__aeabi_uidivmod(PLT)
	vmov	s15, r1	@ int
	ldr	r2, [sp, #20]
	cmp	r10, #1624
	vcvt.f64.s32	d16, s15
	vmul.f64	d16, d16, d8
	vstr.64	d16, [r2]
	bne	.L70
	add	sp, sp, #28
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L73:
	.align	3
.L72:
	.word	0
	.word	1068498944
	.word	1103515245
	.word	.LANCHOR0-(.LPIC38+4)
	.word	.LANCHOR1-(.LPIC44+4)
	.size	fill.constprop.0, .-fill.constprop.0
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
.L75:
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
	bcs	.L75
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
	.type	reduce, %function
reduce:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r3, #0
	ldr	r4, .L86+8
	ldr	r6, .L86
	mvn	r5, #-2147483648
.LPIC48:
	add	r4, pc
	mov	r7, r3
	add	ip, r4, #812
	mov	r8, r4
	mov	lr, r3
	vpush.64	{d8}
.L78:
	ldr	r2, [r8], #4
	adds	r3, r3, #1
	adds	r0, r2, r7
	adc	r1, lr, r2, asr #31
	cmp	r6, r2
	it	lt
	movlt	r6, r2
	ldr	r2, [ip], #4
	mov	r7, r0
	mov	lr, r1
	cmp	r5, r2
	it	ge
	movge	r5, r2
	cmp	r3, #203
	bne	.L78
	ldr	r2, .L86+12
	movs	r3, #0
	mov	r7, r3
	mov	r8, r3
.LPIC50:
	add	r2, pc
	add	r2, r2, #3248
.L79:
	ldrb	ip, [r2], #1	@ zero_extendqisi2
	adds	r3, r3, #1
	cmp	r7, ip
	add	r8, r8, ip
	it	cc
	movcc	r7, ip
	cmp	r3, #203
	bne	.L79
	ldr	r2, .L86+16
	vldr.32	s16, .L86+4
.LPIC51:
	add	r2, pc
	add	ip, r2, #936
	addw	r2, r2, #1748
.L80:
	vldmia.32	ip!, {s14}
	subs	r3, r3, #1
	vldmia.32	r2!, {s15}
	vmla.f32	s16, s14, s15
	bne	.L80
	ldr	r2, .L86+20
	mov	r9, r3
.LPIC53:
	add	r2, pc
	add	r2, r2, #1624
.L81:
	ldr	lr, [r4], #4
	adds	r3, r3, #1
	ldr	ip, [r2], #4
	cmp	lr, ip
	it	eq
	addeq	r9, r9, #1
	cmp	r3, #203
	bne	.L81
	bl	print_num(PLT)
	mov	r0, r6
	asrs	r1, r6, #31
	bl	print_num(PLT)
	mov	r0, r5
	asrs	r1, r5, #31
	bl	print_num(PLT)
	mov	r0, r8
	movs	r1, #0
	bl	print_num(PLT)
	mov	r0, r7
	movs	r1, #0
	bl	print_num(PLT)
	vmov	r0, s16	@ int
	movs	r1, #0
	bl	print_num(PLT)
	mov	r0, r9
	vldm	sp!, {d8}
	asrs	r1, r0, #31
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	print_num(PLT)
.L87:
	.align	2
.L86:
	.word	-2147483647
	.word	0
	.word	.LANCHOR0-(.LPIC48+4)
	.word	.LANCHOR0-(.LPIC50+4)
	.word	.LANCHOR1-(.LPIC51+4)
	.word	.LANCHOR0-(.LPIC53+4)
	.size	reduce, .-reduce
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	report, %function
report:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, #812
	ldr	r4, .L89
	movs	r3, #0
.LPIC54:
	add	r4, pc
	mov	r0, r4
	bl	hash(PLT)
	bl	print_num(PLT)
	mov	r2, #812
	movs	r3, #0
	add	r0, r4, #812
	bl	hash(PLT)
	bl	print_num(PLT)
	mov	r2, #812
	movs	r3, #0
	add	r0, r4, #1624
	bl	hash(PLT)
	bl	print_num(PLT)
	mov	r2, #406
	movs	r3, #0
	addw	r0, r4, #2436
	bl	hash(PLT)
	bl	print_num(PLT)
	mov	r2, #406
	movs	r3, #0
	addw	r0, r4, #2842
	bl	hash(PLT)
	bl	print_num(PLT)
	movs	r2, #203
	movs	r3, #0
	add	r0, r4, #3248
	bl	hash(PLT)
	bl	print_num(PLT)
	movs	r2, #203
	movs	r3, #0
	addw	r0, r4, #3451
	bl	hash(PLT)
	bl	print_num(PLT)
	addw	r0, r4, #3656
	ldr	r4, .L89+4
	mov	r2, #1624
	movs	r3, #0
	bl	hash(PLT)
.LPIC62:
	add	r4, pc
	bl	print_num(PLT)
	mov	r2, #812
	movs	r3, #0
	add	r0, r4, #936
	bl	hash(PLT)
	bl	print_num(PLT)
	mov	r2, #812
	movs	r3, #0
	addw	r0, r4, #1748
	bl	hash(PLT)
	bl	print_num(PLT)
	add	r0, r4, #2560
	mov	r2, #1624
	movs	r3, #0
	bl	hash(PLT)
	pop	{r4, lr}
	b	print_num(PLT)
.L90:
	.align	2
.L89:
	.word	.LANCHOR0-(.LPIC54+4)
	.word	.LANCHOR1-(.LPIC62+4)
	.size	report, .-report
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
	movs	r0, #0
	pop	{r3, pc}
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.set	.LANCHOR1,. + 4344
	.type	a, %object
	.size	a, 812
a:
	.space	812
	.type	b, %object
	.size	b, 812
b:
	.space	812
	.type	c, %object
	.size	c, 812
c:
	.space	812
	.type	s, %object
	.size	s, 406
s:
	.space	406
	.type	t, %object
	.size	t, 406
t:
	.space	406
	.type	u, %object
	.size	u, 203
u:
	.space	203
	.type	w, %object
	.size	w, 203
w:
	.space	203
	.space	2
	.type	l, %object
	.size	l, 1624
l:
	.space	1624
	.type	f, %object
	.size	f, 812
f:
	.space	812
	.type	g, %object
	.size	g, 812
g:
	.space	812
	.type	d, %object
	.size	d, 1624
d:
	.space	1624
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
