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
	.file	"helpers.c"
	.text
	.global	__ctzdi2
	.global	__ffsdi2
	.global	__popcountdi2
	.global	__paritydi2
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d %d %d %d %d %llx\012\000"
	.align	2
.LC1:
	.ascii	"%llx %llx %llx \000"
	.global	__aeabi_uldivmod
	.align	2
.LC2:
	.ascii	"%llu %llu %lld %lld\012\000"
	.global	__aeabi_ldivmod
	.global	__powidf2
	.align	2
.LC3:
	.ascii	"%.15g\012\000"
	.align	2
.LC4:
	.ascii	"%.14g %.14g %.14g %.14g\012\000"
	.align	2
.LC5:
	.ascii	"%.6g %.6g %.6g %.6g\012\000"
	.align	2
.LC6:
	.ascii	"%.14g %.14g\012\000"
	.align	2
.LC7:
	.ascii	"%llu \000"
	.align	2
.LC8:
	.ascii	"%d \000"
	.align	2
.LC9:
	.ascii	"%llu %llu \000"
	.align	2
.LC10:
	.ascii	"%u %u %u\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, .L23+24
	vpush.64	{d8, d9, d10, d11, d12}
	sub	sp, sp, #76
	ldr	r9, .L23+28
.LPIC1:
	add	r3, pc
	add	r8, sp, #56
	vldr.64	d8, .L23	@ int
	str	r3, [sp, #52]
.LPIC0:
	add	r9, pc
	ldr	r3, .L23+32
.LPIC2:
	add	r3, pc
	str	r3, [sp, #28]
	add	r3, r9, #40
	str	r3, [sp, #48]
.L6:
	ldrd	r2, [r9], #8
	strd	r2, [sp, #56]
	ldrd	r5, r4, [sp, #56]
	clz	r7, r4
	cbnz	r4, .L3
	clz	r7, r5
	adds	r7, r7, #32
.L3:
	mov	r1, r4
	mov	r0, r5
	bl	__ctzdi2(PLT)
	mov	r1, r4
	mov	r6, r0
	mov	r0, r5
	bl	__ffsdi2(PLT)
	mov	r1, r4
	mov	r10, r0
	mov	r0, r5
	bl	__popcountdi2(PLT)
	mov	r1, r4
	mov	fp, r0
	mov	r0, r5
	bl	__paritydi2(PLT)
	mov	r3, r10
	mov	r1, r7
	mov	r10, r5
	movs	r7, #0
	strd	fp, r0, [sp]
	mov	r2, r6
	rev	r0, r5
	str	r0, [sp, #12]
	rev	r0, r4
	str	r0, [sp, #8]
	ldr	r0, [sp, #52]
	bl	printf(PLT)
.L5:
	str	r7, [sp, #56]
	ldr	r2, [sp, #56]
	str	r7, [sp, #56]
	ldr	r6, [sp, #56]
	str	r7, [sp, #56]
	rsb	r0, r6, #32
	sub	r3, r6, #32
	ldr	r1, [sp, #56]
	sub	lr, r2, #32
	lsr	r5, r10, r6
	adds	r7, r7, #21
	lsl	r0, r4, r0
	rsb	ip, r1, #32
	orrs	r5, r5, r0
	lsr	r3, r4, r3
	lsl	lr, r10, lr
	orrs	r5, r5, r3
	lsl	r3, r4, r2
	rsb	r0, r2, #32
	orr	r3, r3, lr
	subs	lr, r1, #32
	asr	fp, r4, r1
	lsl	ip, r4, ip
	lsr	r1, r10, r1
	orr	r1, r1, ip
	lsr	r0, r10, r0
	asr	lr, r4, lr
	orr	r3, r3, r0
	it	pl
	orrpl	r1, r1, lr
	ldr	r0, [sp, #28]
	lsr	r6, r4, r6
	strd	r1, fp, [sp, #8]
	lsl	r2, r10, r2
	strd	r5, r6, [sp]
	bl	printf(PLT)
	cmp	r7, #84
	bne	.L5
	mov	r5, r10
	vstr.64	d8, [sp, #56]	@ int
	ldrd	r2, [sp, #56]
	vstr.64	d8, [sp, #56]	@ int
	ldrd	r0, [sp, #56]
	strd	r0, [sp, #32]
	mvn	r0, #76
	mov	r1, #-1
	strd	r0, [sp, #56]
	ldrd	r6, [sp, #56]
	strd	r6, [sp, #40]
	strd	r0, [sp, #56]
	ldrd	r6, [sp, #56]
	mov	r0, r10
	mov	r1, r4
	bl	__aeabi_uldivmod(PLT)
	mov	r2, r6
	mov	r3, r7
	mov	r10, r0
	mov	r7, r1
	ldr	r6, .L23+36
	mov	r0, r5
	mov	r1, r4
	bl	__aeabi_ldivmod(PLT)
	mov	r0, r5
	strd	r2, [sp, #16]
	mov	r1, r4
	ldrd	r2, [sp, #40]
	bl	__aeabi_ldivmod(PLT)
.LPIC3:
	add	r6, pc
	strd	r0, [sp, #8]
	ldrd	r2, [sp, #32]
	mov	r0, r5
	mov	r1, r4
	bl	__aeabi_uldivmod(PLT)
	mov	r0, r6
	strd	r2, [sp]
	mov	r3, r7
	mov	r2, r10
	bl	printf(PLT)
	ldr	r3, [sp, #48]
	cmp	r9, r3
	bne	.L6
	adr	r3, .L23+8
	ldrd	r2, [r3]
	strd	r2, [sp, #56]
	mvn	r3, #6
	vldr.64	d0, [sp, #56]
	str	r3, [sp, #56]
	ldr	r0, [sp, #56]
	bl	__powidf2(PLT)
	ldr	r0, .L23+40
	vmov	r2, r3, d0
.LPIC4:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #0
	movs	r2, #0
	mov	r3, #1073741824
	movs	r1, #0
	movt	r1, 16376
	strd	r2, [sp, #64]
	strd	r0, [sp, #56]
	movs	r0, #0
	movs	r2, #0
	vldr.64	d0, [sp, #56]
	movs	r1, #0
	movt	r1, 16336
	vldr.64	d1, [sp, #64]
	movs	r3, #0
	movt	r3, 49160
	strd	r0, [sp, #56]
	strd	r2, [sp, #64]
	vldr.64	d3, [sp, #64]
	vldr.64	d2, [sp, #56]
	vmul.f64	d10, d1, d3
	vmul.f64	d9, d3, d0
	vmla.f64	d9, d1, d2
	vnmls.f64	d10, d2, d0
	vcmp.f64	d10, d9
	vmrs	APSR_nzcv, FPSCR
	bvs	.L21
.L7:
	vstr.64	d10, [sp, #56]
	vstr.64	d9, [sp, #64]
	movs	r0, #0
	movs	r2, #0
	vldr.64	d0, [sp, #56]
	movs	r1, #0
	movt	r1, 16336
	vldr.64	d1, [sp, #64]
	movs	r3, #0
	movt	r3, 49160
	strd	r0, [sp, #56]
	strd	r2, [sp, #64]
	vldr.64	d2, [sp, #56]
	vldr.64	d3, [sp, #64]
	bl	__divdc3(PLT)
	mov	r2, #1069547520
	mov	r3, #1073741824
	vmov.f64	d11, d0
	vmov.f64	d12, d1
	str	r2, [sp, #56]	@ float
	str	r3, [sp, #60]	@ float
	mov	r2, #1048576000
	vldr.32	s0, [sp, #56]
	vldr.32	s1, [sp, #60]
	movs	r3, #0
	movt	r3, 49216
	str	r2, [sp, #56]	@ float
	str	r3, [sp, #60]	@ float
	vldr.32	s3, [sp, #60]
	vldr.32	s2, [sp, #56]
	vmul.f32	s17, s1, s3
	vmul.f32	s14, s1, s2
	vmla.f32	s14, s0, s3
	vnmls.f32	s17, s0, s2
	vmov.f32	s16, s14
	vcmp.f32	s17, s14
	vmrs	APSR_nzcv, FPSCR
	bvs	.L22
.L8:
	vstr.32	s17, [sp, #56]
	vstr.32	s16, [sp, #60]
	mov	r2, #1048576000
	vldr.32	s0, [sp, #56]
	vldr.32	s1, [sp, #60]
	movs	r3, #0
	movt	r3, 49216
	str	r2, [sp, #56]	@ float
	str	r3, [sp, #60]	@ float
	vldr.32	s3, [sp, #60]
	vldr.32	s2, [sp, #56]
	bl	__divsc3(PLT)
	vstr.64	d9, [sp]
	vmov.f32	s19, s1
	vmov.f32	s18, s0
	ldr	r0, .L23+44
	vmov	r2, r3, d10
	vstr.64	d12, [sp, #16]
	vstr.64	d11, [sp, #8]
.LPIC5:
	add	r0, pc
	bl	printf(PLT)
	vcvt.f64.f32	d5, s19
	vcvt.f64.f32	d7, s16
	vcvt.f64.f32	d6, s17
	vcvt.f64.f32	d9, s18
	ldr	r0, .L23+48
	vstr.64	d5, [sp, #16]
.LPIC6:
	add	r0, pc
	vmov	r2, r3, d6
	vstr.64	d7, [sp]
	vstr.64	d9, [sp, #8]
	bl	printf(PLT)
	adr	r3, .L23+16
	ldrd	r2, [r3]
	strd	r2, [sp, #56]
	strd	r2, [sp, #64]
	vldr.64	d0, [sp, #56]
	vldr.64	d1, [sp, #64]
	strd	r2, [sp, #56]
	strd	r2, [sp, #64]
	vldr.64	d3, [sp, #64]
	vldr.64	d2, [sp, #56]
	bl	__divdc3(PLT)
	ldr	r0, .L23+52
	ldr	r4, .L23+56
	vmov	r2, r3, d0
.LPIC7:
	add	r0, pc
	vstr.64	d1, [sp]
	bl	printf(PLT)
.LPIC8:
	add	r4, pc
	movs	r0, #0
	movs	r1, #2
	dmb	ish
.L11:
	ldrexd	r2, r3, [r4]
	adds	r6, r2, r0
	adc	r7, r3, r1
	strexd	r5, r6, r7, [r4]
	cmp	r5, #0
	bne	.L11
	ldr	r5, .L23+60
	dmb	ish
.LPIC9:
	add	r5, pc
	mov	r0, r5
	bl	printf(PLT)
	movs	r2, #6
	movs	r3, #0
	mov	r6, r2
	mov	r7, r3
	b	.L24
.L25:
	.align	3
.L23:
	.word	1000007
	.word	0
	.word	-1717986918
	.word	1072798105
	.word	-2013235812
	.word	2117592124
	.word	.LC0-(.LPIC1+4)
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC1-(.LPIC2+4)
	.word	.LC2-(.LPIC3+4)
	.word	.LC3-(.LPIC4+4)
	.word	.LC4-(.LPIC5+4)
	.word	.LC5-(.LPIC6+4)
	.word	.LC6-(.LPIC7+4)
	.word	.LANCHOR1-(.LPIC8+4)
	.word	.LC7-(.LPIC9+4)
.L24:
.L12:
	ldrexd	r2, r3, [r4]
	strexd	r1, r6, r7, [r4]
	cmp	r1, #0
	bne	.L12
	mov	r0, r5
	dmb	ish
	bl	printf(PLT)
	movs	r2, #9
	movs	r3, #0
	dmb	ish
.L13:
	ldrexd	r6, r7, [r4]
	subs	r1, r6, #6
	orrs	r1, r1, r7
	bne	.L14
	strexd	r1, r2, r3, [r4]
	cmp	r1, #0
	bne	.L13
	dmb	ish
.L14:
	ldr	r5, .L26
	ite	eq
	moveq	r1, #1
	movne	r1, #0
.LPIC13:
	add	r5, pc
	mov	r0, r5
	bl	printf(PLT)
	movs	r2, #10
	movs	r3, #0
	dmb	ish
.L15:
	ldrexd	r8, r9, [r4]
	cmp	r9, r7
	it	eq
	cmpeq	r8, r6
	bne	.L16
	strexd	r1, r2, r3, [r4]
	cmp	r1, #0
	bne	.L15
.L16:
	ite	eq
	moveq	r1, #1
	movne	r1, #0
	mov	r0, r5
	bl	printf(PLT)
	ldrexd	r0, r1, [r4]
	strd	r0, [sp]
	mov	r3, r9
	ldr	r0, .L26+4
	mov	r2, r8
.LPIC17:
	add	r0, pc
	bl	printf(PLT)
	add	r3, r4, #8
.L17:
	ldrex	r1, [r3]
	orr	r2, r1, #24
	strex	r0, r2, [r3]
	cmp	r0, #0
	bne	.L17
	dmb	ish
.L18:
	ldrex	r2, [r3]
	and	r0, r2, #28
	strex	r5, r0, [r3]
	cmp	r5, #0
	bne	.L18
	ldr	r0, .L26+8
	dmb	ish
	ldr	r3, [r4, #8]
.LPIC21:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #76
	@ sp needed
	vldm	sp!, {d8-d12}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L21:
	bl	__muldc3(PLT)
	vmov.f64	d10, d0
	vmov.f64	d9, d1
	b	.L7
.L22:
	bl	__mulsc3(PLT)
	vmov.f32	s17, s0
	vmov.f32	s16, s1
	b	.L8
.L27:
	.align	2
.L26:
	.word	.LC8-(.LPIC13+4)
	.word	.LC9-(.LPIC17+4)
	.word	.LC10-(.LPIC21+4)
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
	.type	values.0, %object
	.size	values.0, 40
values.0:
	.word	1
	.word	0
	.word	128
	.word	0
	.word	0
	.word	-252645136
	.word	1
	.word	-2147483648
	.word	-1985229329
	.word	19088743
	.data
	.align	3
	.set	.LANCHOR1,. + 0
	.type	shared, %object
	.size	shared, 8
shared:
	.word	5
	.word	0
	.type	small, %object
	.size	small, 4
small:
	.word	7
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
