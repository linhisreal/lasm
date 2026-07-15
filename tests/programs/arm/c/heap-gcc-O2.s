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
	.file	"heap.c"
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
	.type	sys6.constprop.0, %function
sys6.constprop.0:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r7}
	mov	r7, r0
	ldr	r4, [sp, #16]
	mov	r0, r1
	mov	r5, #0
	mov	r1, r2
	mov	r2, r3
	ldr	r3, [sp, #12]
	.syntax divided
@ 40 "heap.c" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	pop	{r4, r5, r7}
	bx	lr
	.size	sys6.constprop.0, .-sys6.constprop.0
	.align	2
	.syntax unified
	.arm
	.type	map, %function
map:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	str	lr, [sp, #-4]!
	mov	ip, r2
	mvn	lr, #0
	sub	sp, sp, #12
	mov	r2, r1
	mov	r3, #3
	mov	r1, r0
	mov	r0, #192
	stm	sp, {ip, lr}
	bl	sys6.constprop.0(PLT)
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	map, .-map
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r2, #34
	mov	r1, #12288
	vpush.64	{d8, d9, d10, d11, d12, d13}
	mov	r0, #0
	sub	sp, sp, #68
	bl	map(PLT)
	mov	r4, r0
	mov	r1, #0
	mov	r5, r0
	add	r9, r4, #12224
	ubfx	r0, r0, #0, #12
	bl	print_num(PLT)
	add	r9, r9, #63
	mov	r0, #0
	sub	r3, r4, #1
	str	r3, [sp, #24]
.L13:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r2, r0
	cmp	r3, r9
	bne	.L13
	mov	r1, #0
	vldr	d24, .L75
	vldr	d25, .L75+8
	bl	print_num(PLT)
	vmov.i32	q4, #16  @ v4si
	add	r3, r4, #12288
	vmov.i32	q0, #4  @ v4si
	vmov.i32	q1, #8  @ v4si
	vmov.i32	q2, #12  @ v4si
	vmov.i8	q3, #7  @ v16qi
	vmov.i8	q15, #1  @ v16qi
.L14:
	vmov	q8, q12  @ v4si
	vadd.i32	q12, q12, q4
	vadd.i32	q6, q8, q0
	vadd.i32	q13, q8, q2
	vadd.i32	q5, q8, q1
	vmovn.i32	d28, q8
	vmovn.i32	d29, q6
	vmovn.i32	d16, q5
	vmovn.i32	d17, q13
	vmovn.i16	d26, q14
	vmovn.i16	d27, q8
	vmov	q8, q15  @ v16qi
	vmla.i8	q8, q13, q3
	vst1.8	{q8}, [r5]!
	cmp	r5, r3
	bne	.L14
	add	r5, r4, #4096
	mov	r7, #91
	mov	r0, r5
	mov	r1, #1
	mov	r2, #0
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r2, #50
	mov	r1, #4096
	mov	r0, r5
	bl	map(PLT)
	sub	r0, r0, r4
	asr	r1, r0, #31
	bl	print_num(PLT)
	ldr	r3, [sp, #24]
	mov	r0, #0
.L15:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r2, r0
	cmp	r3, r9
	bne	.L15
	mov	r1, #0
	mov	r7, #91
	bl	print_num(PLT)
	mov	r0, r5
	mov	r1, #4096
	mov	r2, #34
	movt	r2, 16
	add	r5, r4, #1
	bl	map(PLT)
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r2, #50
	mov	r1, #4096
	mov	r0, r5
	bl	map(PLT)
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r1, #0
	mov	r2, #34
	mov	r0, r1
	bl	map(PLT)
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r2, #32
	mov	r1, #4096
	mov	r0, #0
	bl	map(PLT)
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r2, #2
	mov	r1, #4096
	mov	r0, #0
	bl	map(PLT)
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, r5
	mov	r1, #4096
	mov	r2, #0
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r1, #0
	mov	r0, r4
	mov	r2, r1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	rsb	r0, r0, #0
	mov	r7, #125
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, r4
	mov	r1, #4096
	mov	r2, #1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, r4
	mov	r1, #4096
	mov	r2, #3
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	asr	r1, r0, #31
	mov	r7, #45
	bl	print_num(PLT)
	mov	r0, #0
	mov	r1, r0
	mov	r2, r0
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	mov	r4, r0
	ubfx	r0, r0, #0, #12
	add	r5, r4, #9984
	bl	print_num(PLT)
	add	r5, r5, #16
	mov	r1, #0
	mov	r0, r5
	mov	r2, r1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	sub	r0, r0, r4
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r3, r4
	mov	r0, #0
.L16:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r2, r0
	cmp	r3, r5
	bne	.L16
	mov	r1, #0
	vldr	d24, .L75
	vldr	d25, .L75+8
	bl	print_num(PLT)
	vmov.i32	q4, #16  @ v4si
	mov	r3, r4
	vmov.i32	q0, #4  @ v4si
	vmov.i32	q1, #8  @ v4si
	vmov.i32	q2, #12  @ v4si
	vmov.i8	q3, #7  @ v16qi
	vmov.i8	q15, #3  @ v16qi
.L17:
	vmov	q8, q12  @ v4si
	vadd.i32	q12, q12, q4
	vadd.i32	q6, q8, q0
	vadd.i32	q13, q8, q2
	vadd.i32	q5, q8, q1
	vmovn.i32	d28, q8
	vmovn.i32	d29, q6
	vmovn.i32	d16, q5
	vmovn.i32	d17, q13
	vmovn.i16	d26, q14
	vmovn.i16	d27, q8
	vmov	q8, q15  @ v16qi
	vmla.i8	q8, q13, q3
	vst1.8	{q8}, [r3]!
	cmp	r3, r5
	bne	.L17
	mov	r3, r4
	mov	r0, #0
.L18:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r2, r0
	cmp	r3, r5
	bne	.L18
	mov	r1, #0
	add	r6, r4, #4992
	bl	print_num(PLT)
	add	r6, r6, #8
	mov	r1, #0
	mov	r7, #45
	mov	r0, r6
	mov	r2, r1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	sub	r0, r0, r4
	add	r5, r4, #19968
	add	r5, r5, #32
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r1, #0
	mov	r0, r5
	mov	r2, r1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	sub	r0, r0, r4
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, #0
	mov	r3, r4
.L19:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r2, r0
	cmp	r3, r6
	bne	.L19
	mov	r1, #0
	bl	print_num(PLT)
	add	r3, r4, #8192
	mov	r0, #0
.L20:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r2, r0
	cmp	r3, r5
	bne	.L20
	mov	r1, #0
	mov	r7, #45
	bl	print_num(PLT)
	mov	r1, #0
	mov	r0, #4096
	mov	r2, r1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	sub	r0, r0, r4
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r1, #0
	mov	r0, r4
	mov	r2, r1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	sub	r0, r0, r4
	ldr	r10, .L75+16
	vmov.i32	q8, #0  @ v16qi
	mov	r5, #0
	asr	r1, r0, #31
	mov	r8, r5
	bl	print_num(PLT)
	add	r3, sp, #32
	str	r3, [sp, #20]
.LPIC1:
	add	r10, pc, r10
	mov	r2, r5
	mov	fp, r5
	vst1.8	{q8}, [r3:64]
	mov	r6, r5
	ldr	r3, .L75+20
	mov	r4, r5
	movw	r1, #19923
	movt	r1, 4194
.LPIC0:
	add	r3, pc, r3
	str	r9, [sp, #16]
	str	r3, [sp, #12]
	str	r1, [sp, #8]
	vstr	d16, [sp, #48]
	vstr	d16, [sp, #56]
	b	.L76
.L77:
	.align	3
.L75:
	.word	0
	.word	1
	.word	2
	.word	3
	.word	.LANCHOR0-(.LPIC1+8)
	.word	.LANCHOR0-(.LPIC0+8)
.L76:
.L30:
	ldr	r3, [sp, #8]
	cmp	r2, #0
	umull	r3, ip, r3, r5
	mov	r3, #500
	lsr	ip, ip, #5
	mls	ip, r3, ip, r5
	ldr	r3, [r10]
	beq	.L21
	add	lr, ip, #55
	str	r3, [r2, #-8]
	bic	lr, lr, #15
	sub	r3, r2, #8
	str	r3, [r10]
.L22:
	ldr	r1, [sp, #12]
	b	.L26
.L24:
	mov	r1, r3
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L23
.L26:
	ldr	r2, [r3, #4]
	cmp	r2, lr
	blt	.L24
	ldr	r2, [r3], #8
	str	r2, [r1]
.L25:
	add	r2, sp, #64
	add	ip, ip, #39
	add	r4, r2, r4, lsl #2
	add	ip, r3, ip
	uxtb	r2, r6
	str	r3, [r4, #-32]
	sub	r3, r3, #1
	mov	r1, r3
.L27:
	strb	r2, [r1, #1]!
	add	r2, r2, #7
	cmp	r1, ip
	uxtb	r2, r2
	bne	.L27
	mov	r2, #0
.L28:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	rsb	r2, r2, r2, lsl #5
	add	r2, r1, r2
	cmp	r3, ip
	bne	.L28
	add	r6, r6, #1
	add	fp, fp, r2
	add	r8, r8, #5
	add	r5, r5, #37
	cmp	r6, #400
	beq	.L29
	and	r4, r8, #7
	add	r3, sp, #64
	add	r3, r3, r4, lsl #2
	ldr	r2, [r3, #-32]
	b	.L30
.L21:
	add	lr, ip, #55
	cmp	r3, #0
	bic	lr, lr, #15
	bne	.L22
.L23:
	mov	r0, #0
	mov	r7, #45
	mov	r1, r0
	mov	r2, r0
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	add	r9, lr, #8
	mov	r3, r0
	add	r9, r0, r9
	mov	r0, r9
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	cmp	r9, r0
	streq	lr, [r3, #4]
	movne	r3, r1
	addeq	r3, r3, #8
	b	.L25
.L29:
	ldr	r9, [sp, #16]
	mov	r0, fp
	mov	r1, #0
	mov	r6, #0
	movw	r7, #34464
	movt	r7, 1
	bl	print_num(PLT)
	movw	r4, #52429
	movt	r4, 52428
	str	r9, [sp, #28]
	mov	r5, #188
	mov	r9, r6
	mov	fp, r7
	add	r3, sp, #55
	str	r3, [sp, #16]
.L39:
	mov	r1, #33
	mov	r3, #3
	mov	r2, fp
	mvn	r0, #0
	str	r1, [sp]
	mov	r1, #0
	str	r0, [sp, #4]
	mov	r0, #192
	bl	sys6.constprop.0(PLT)
	mov	r3, #0
	mov	r1, r0
	add	lr, r0, #100
	mov	r2, r0
.L31:
	ldrb	ip, [r2], #1	@ zero_extendqisi2
	rsb	r3, r3, r3, lsl #5
	add	r3, ip, r3
	cmp	lr, r2
	bne	.L31
	add	r7, r0, #98304
	add	lr, r0, #99328
	add	r7, r7, #696
	add	lr, lr, #672
	mov	ip, r7
	mov	r2, #0
.L32:
	ldrb	r8, [ip], #1	@ zero_extendqisi2
	rsb	r2, r2, r2, lsl #5
	add	r2, r8, r2
	cmp	lr, ip
	bne	.L32
	add	r3, r3, r9
	uxtb	r8, r6
	add	r2, r2, r3
	mov	ip, r0
	mov	r3, r8
.L33:
	strb	r3, [ip], #1
	add	r3, r3, #7
	uxtb	r3, r3
	cmp	r5, r3
	bne	.L33
	vdup.8	d30, r8
	vmov.i32	d29, #0x8  @ v2si
	vmov.i32	d28, #0x2  @ v2si
	vmov.i32	d27, #0x4  @ v2si
	vmov.i32	d26, #0x6  @ v2si
	vmov.i8	d25, #0x7  @ v8qi
	vldr	d17, .L78
.L34:
	vmov	d16, d17  @ v2si
	vadd.i32	d17, d17, d29
	vmov	d18, d16  @ v2si
	vadd.i32	d20, d16, d27
	vadd.i32	d19, d16, d28
	vadd.i32	d21, d16, d26
	vmov	d16, d30  @ v8qi
	vmovn.i32	d22, q9
	vmovn.i32	d23, q10
	vmovn.i16	d24, q11
	vmla.i8	d16, d24, d25
	vst1.8	{d16}, [r7]!
	cmp	lr, r7
	bne	.L34
	mov	r3, #0
.L35:
	ldrb	ip, [r1], #1	@ zero_extendqisi2
	rsb	r3, r3, r3, lsl #5
	add	r3, ip, r3
	cmp	lr, r1
	bne	.L35
	add	r9, r2, r3
	mov	r7, #91
	mov	r1, fp
	mov	r2, #0
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r8, [sp, #16]
	movw	r10, #52428
	movt	r10, 52428
	asr	ip, r0, #31
	mov	r2, #23
	mov	r7, #5
	mov	r3, #10
	str	r5, [sp, #8]
	strb	r3, [sp, #55]
	str	r9, [sp, #12]
.L38:
	adds	r3, r0, ip
	mov	r5, r0
	adc	r3, r3, #0
	mov	lr, ip
	sub	r2, r2, #1
	umull	r1, r9, r4, r3
	bic	r1, r9, #3
	add	r1, r1, r9, lsr #2
	sub	r1, r3, r1
	subs	r0, r0, r1
	sbc	r3, ip, #0
	mul	ip, r10, r0
	umull	r9, r0, r0, r4
	mla	ip, r4, r3, ip
	and	r3, r9, #1
	add	ip, ip, r0
	lsr	r9, r9, #1
	orr	r0, r9, ip, lsl #31
	umull	r3, r9, r3, r7
	lsr	ip, ip, #1
	adds	r3, r3, r1
	cmp	r5, #10
	add	r3, r3, #48
	sbcs	lr, lr, #0
	strb	r3, [r8, #-1]!
	bcs	.L38
	ldr	r3, [sp, #20]
	mov	r7, #4
	ldr	r5, [sp, #8]
	mov	r0, #1
	add	r1, r3, r2
	ldr	r9, [sp, #12]
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	add	r5, r5, #1
	add	r6, r6, #1
	cmp	r6, #40
	uxtb	r5, r5
	bne	.L39
	mov	r10, r9
	mov	r1, #0
	mov	r0, r10
	ldr	r9, [sp, #28]
	vldr	d18, .L78+8
	vldr	d19, .L78+16
	bl	print_num(PLT)
	vmov.i32	q0, #16  @ v4si
	mov	r2, #34
	mov	r1, #8192
	mov	r0, #0
	vmov.i32	q1, #4  @ v4si
	bl	map(PLT)
	vmov.i32	q2, #8  @ v4si
	mov	r1, r0
	vmov.i32	q3, #12  @ v4si
	add	r2, r0, #8192
	vmov.i8	q15, #7  @ v16qi
	mov	r3, r0
	vmov.i8	q14, #9  @ v16qi
.L40:
	vmov	q8, q9  @ v4si
	vadd.i32	q9, q9, q0
	vadd.i32	q13, q8, q1
	vadd.i32	q10, q8, q3
	vadd.i32	q12, q8, q2
	vmovn.i32	d22, q8
	vmovn.i32	d23, q13
	vmovn.i32	d16, q12
	vmovn.i32	d17, q10
	vmovn.i16	d20, q11
	vmovn.i16	d21, q8
	vmov	q8, q14  @ v16qi
	vmla.i8	q8, q10, q15
	vst1.8	{q8}, [r3]!
	cmp	r3, r2
	bne	.L40
	add	r0, r1, #8128
	sub	r3, r1, #1
	add	r0, r0, #63
	mov	r7, #0
.L41:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	rsb	r7, r7, r7, lsl #5
	add	r7, r2, r7
	cmp	r3, r0
	bne	.L41
	mov	r4, #0
	mov	r3, #1
	str	r4, [sp, #4]
	mov	r2, #8192
	str	r3, [sp]
	mov	r0, #163
	mov	r3, #81920
	bl	sys6.constprop.0(PLT)
	mov	r6, r0
	mov	r5, r6
	mov	r0, r4
	mov	r3, r6
	add	r4, r6, #8192
.L42:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r2, r0
	cmp	r4, r3
	bne	.L42
	sub	r0, r0, r7
	mov	r1, #0
	clz	r0, r0
	lsr	r0, r0, #5
	bl	print_num(PLT)
	mov	r0, #0
	add	r2, r6, #81920
.L43:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r3, r0
	cmp	r4, r2
	bne	.L43
	mov	r4, #0
	mov	r1, r4
	bl	print_num(PLT)
	mov	r1, r6
	mov	r3, #4096
	mov	r2, #81920
	mov	r0, #163
	str	r4, [sp, #4]
	str	r4, [sp]
	bl	sys6.constprop.0(PLT)
	sub	r0, r0, r6
	add	r6, r6, #4096
	asr	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, r4
.L44:
	ldrb	r3, [r5], #1	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r3, r0
	cmp	r5, r6
	bne	.L44
	mov	r1, #0
	bl	print_num(PLT)
	ldr	r3, [sp, #24]
	mov	r0, #0
.L45:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	rsb	r0, r0, r0, lsl #5
	add	r0, r2, r0
	cmp	r3, r9
	bne	.L45
	mov	r1, #0
	bl	print_num(PLT)
	mov	r0, #0
	add	sp, sp, #68
	@ sp needed
	vldm	sp!, {d8-d13}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L79:
	.align	3
.L78:
	.word	0
	.word	1
	.word	0
	.word	1
	.word	2
	.word	3
	.size	main, .-main
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	unused, %object
	.size	unused, 4
unused:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
