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
	.file	"variadic.c"
	.text
	.align	1
	.p2align 2,,3
	.global	sum
	.syntax unified
	.thumb
	.thumb_func
	.type	sum, %function
sum:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	@ link register save eliminated.
	push	{r0, r1, r2, r3}
	sub	sp, sp, #8
	add	r3, sp, #8
	ldr	r1, [r3], #4
	str	r3, [sp, #4]
	cmp	r1, #0
	ble	.L4
	movs	r2, #0
	vldr.64	d7, .L8
.L3:
	adds	r3, r3, #7
	adds	r2, r2, #1
	bic	r3, r3, #7
	cmp	r1, r2
	vldmia.64	r3!, {d6}
	vadd.f64	d7, d7, d6
	bne	.L3
	vmov	r0, r1, d7
	add	sp, sp, #8
	@ sp needed
	add	sp, sp, #16
	bx	lr
.L4:
	vldr.64	d7, .L8
	vmov	r0, r1, d7
	add	sp, sp, #8
	@ sp needed
	add	sp, sp, #16
	bx	lr
.L9:
	.align	3
.L8:
	.word	0
	.word	0
	.size	sum, .-sum
	.global	__aeabi_l2d
	.align	1
	.p2align 2,,3
	.global	mixed
	.syntax unified
	.thumb
	.thumb_func
	.type	mixed, %function
mixed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	vpush.64	{d8, d9}
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbz	r3, .L16
	mov	r6, r0
	mov	r4, r1
	movs	r5, #1
	vldr.64	d8, .L20
	b	.L15
.L12:
	cmp	r3, #108
	beq	.L19
	vldmia.32	r2!, {s14}	@ int
	vcvt.f64.s32	d7, s14
	mov	r4, r2
.L13:
	ldrb	r3, [r6, #1]!	@ zero_extendqisi2
	vmla.f64	d8, d9, d7
	add	r5, r5, r5, lsl #1
	cbz	r3, .L10
.L15:
	vmov	s15, r5	@ int
	mov	r2, r4
	cmp	r3, #100
	vcvt.f64.s32	d9, s15
	bne	.L12
	adds	r4, r4, #7
	ldrb	r3, [r6, #1]!	@ zero_extendqisi2
	bic	r4, r4, #7
	add	r5, r5, r5, lsl #1
	vldmia.64	r4!, {d7}
	vmla.f64	d8, d9, d7
	cmp	r3, #0
	bne	.L15
.L10:
	vmov.f64	d0, d8
	vldm	sp!, {d8-d9}
	pop	{r4, r5, r6, pc}
.L19:
	adds	r4, r4, #7
	bic	r4, r4, #7
	ldrd	r0, [r4], #8
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	b	.L13
.L16:
	vldr.64	d8, .L20
	vmov.f64	d0, d8
	vldm	sp!, {d8-d9}
	pop	{r4, r5, r6, pc}
.L21:
	.align	3
.L20:
	.word	0
	.word	0
	.size	mixed, .-mixed
	.align	1
	.p2align 2,,3
	.global	told
	.syntax unified
	.thumb
	.thumb_func
	.type	told, %function
told:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r4, r5, lr}
	vpush.64	{d8}
	sub	sp, sp, #12
	add	r4, sp, #32
	ldr	r5, [r4], #4
	strd	r4, r4, [sp]
	mov	r1, r4
	mov	r0, r5
	bl	mixed(PLT)
	mov	r1, r4
	mov	r0, r5
	vmov.f64	d8, d0
	bl	mixed(PLT)
	vadd.f64	d0, d0, d0
	vsub.f64	d7, d8, d0
	vmov	r0, r1, d7
	add	sp, sp, #12
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, lr}
	add	sp, sp, #16
	bx	lr
	.size	told, .-told
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%.3f\012\000"
	.align	2
.LC1:
	.ascii	"idld\000"
	.align	2
.LC2:
	.ascii	"ddididlldidd\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, lr}
	movs	r2, #0
	ldr	r4, .L26
	sub	sp, sp, #88
	movs	r6, #0
.LPIC0:
	add	r4, pc
	mov	r7, #32768
	movt	r7, 49168
	movs	r3, #0
	movt	r3, 16386
	strd	r6, [sp, #8]
	strd	r2, [sp]
	movs	r0, #3
	movs	r2, #0
	movs	r3, #0
	movt	r3, 16376
	movs	r6, #0
	bl	sum(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	printf(PLT)
	movs	r0, #0
	movs	r2, #0
	movs	r1, #0
	movt	r1, 16425
	movs	r3, #0
	movt	r3, 16422
	strd	r0, [sp, #80]
	strd	r2, [sp, #72]
	movs	r0, #0
	movs	r2, #0
	movs	r1, #0
	movt	r1, 16420
	movs	r3, #0
	movt	r3, 16418
	strd	r0, [sp, #64]
	strd	r2, [sp, #56]
	movs	r0, #0
	movs	r2, #0
	movs	r1, #0
	movt	r1, 16416
	movs	r3, #0
	movt	r3, 16412
	strd	r0, [sp, #48]
	strd	r2, [sp, #40]
	movs	r0, #0
	movs	r2, #0
	movs	r1, #0
	movt	r1, 16408
	movs	r3, #0
	movt	r3, 16404
	strd	r0, [sp, #32]
	strd	r2, [sp, #24]
	movs	r0, #0
	movs	r2, #0
	movs	r1, #0
	movt	r1, 16400
	movs	r3, #0
	movt	r3, 16392
	strd	r0, [sp, #16]
	strd	r2, [sp, #8]
	movs	r0, #0
	mov	r1, #1073741824
	movs	r2, #0
	strd	r0, [sp]
	movs	r3, #0
	movt	r3, 16368
	movs	r0, #12
	bl	sum(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	printf(PLT)
	ldr	r0, .L26+4
	movs	r2, #3
	movs	r3, #0
	movs	r7, #0
	movt	r7, 16402
	strd	r2, [sp]
.LPIC2:
	add	r0, pc
	movs	r2, #0
	strd	r6, [sp, #8]
	movs	r3, #0
	movt	r3, 16388
	movs	r1, #1
	bl	told(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	printf(PLT)
	movs	r0, #0
	mov	r1, #32768
	movt	r1, 16424
	strd	r0, [sp, #80]
	movs	r0, #0
	movs	r1, #0
	movt	r1, 16423
	strd	r0, [sp, #72]
	movs	r1, #10
	movs	r0, #0
	str	r1, [sp, #64]
	movs	r1, #0
	movt	r1, 16419
	strd	r0, [sp, #56]
	movs	r0, #8
	movs	r1, #0
	strd	r0, [sp, #48]
	movs	r0, #7
	movs	r1, #0
	strd	r0, [sp, #40]
	movs	r0, #0
	movs	r1, #0
	movt	r1, 16410
	strd	r0, [sp, #32]
	movs	r3, #3
	ldr	r0, .L26+8
	movs	r2, #0
	str	r3, [sp, #8]
	movs	r1, #5
	strd	r6, [sp, #16]
	movs	r3, #0
	movt	r3, 16388
	str	r1, [sp, #24]
	strd	r2, [sp]
.LPIC4:
	add	r0, pc
	movs	r2, #0
	movs	r3, #0
	movt	r3, 16376
	bl	told(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r6, r7, pc}
.L27:
	.align	2
.L26:
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC2+4)
	.word	.LC2-(.LPIC4+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
