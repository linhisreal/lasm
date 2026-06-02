	.arch armv8.2-a
	.fpu neon-fp-armv8
	.arch_extension fp16
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 6
	.eabi_attribute 34, 1
	.eabi_attribute 38, 1
	.eabi_attribute 18, 4
	.file	"halves.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	sys3, %function
sys3:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r7, [sp, #-4]!
	sub	sp, sp, #20
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	str	r2, [sp, #4]
	str	r3, [sp]
	ldr	r7, [sp, #12]
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [sp]
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	mov	r3, r0
	mov	r0, r3
	add	sp, sp, #20
	@ sp needed
	ldr	r7, [sp], #4
	bx	lr
	.size	sys3, .-sys3
	.align	2
	.syntax unified
	.arm
	.type	print, %function
print:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	str	lr, [sp, #-4]!
	sub	sp, sp, #12
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	mov	r1, #1
	mov	r0, #4
	bl	sys3(PLT)
	nop
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	print, .-print
	.global	__aeabi_uldivmod
	.align	2
	.syntax unified
	.arm
	.type	print_num, %function
print_num:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	str	lr, [sp, #-4]!
	sub	sp, sp, #44
	strd	r0, [sp]
	mov	r3, #23
	str	r3, [sp, #36]
	add	r2, sp, #12
	ldr	r3, [sp, #36]
	add	r3, r2, r3
	mov	r2, #10
	strb	r2, [r3]
.L5:
	ldrd	r0, [sp]
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod(PLT)
	uxtb	r3, r2
	ldr	r2, [sp, #36]
	sub	r2, r2, #1
	str	r2, [sp, #36]
	add	r3, r3, #48
	uxtb	r1, r3
	add	r2, sp, #12
	ldr	r3, [sp, #36]
	add	r3, r2, r3
	mov	r2, r1
	strb	r2, [r3]
	ldrd	r0, [sp]
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod(PLT)
	mov	r2, r0
	mov	r3, r1
	strd	r2, [sp]
	ldrd	r2, [sp]
	orrs	r3, r2, r3
	bne	.L5
	ldr	r3, [sp, #36]
	add	r2, sp, #12
	add	r2, r2, r3
	ldr	r3, [sp, #36]
	rsb	r3, r3, #24
	mov	r1, r3
	mov	r0, r2
	bl	print(PLT)
	nop
	add	sp, sp, #44
	@ sp needed
	ldr	pc, [sp], #4
	.size	print_num, .-print_num
	.align	2
	.syntax unified
	.arm
	.type	bits, %function
bits:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #16
	add	r3, sp, #6
	vst1.16	{d0[0]}, [r3]
	ldrh	r3, [sp, #6]
	strh	r3, [sp, #14]	@ movhi
	ldrh	r3, [sp, #14]
	mov	r0, r3
	add	sp, sp, #16
	@ sp needed
	bx	lr
	.size	bits, .-bits
	.align	2
	.syntax unified
	.arm
	.type	from, %function
from:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #16
	mov	r3, r0
	strh	r3, [sp, #6]	@ movhi
	ldrh	r3, [sp, #6]
	strh	r3, [sp, #14]	@ movhi
	add	r3, sp, #14
	vld1.16	{d7[2]}, [r3]
	vmov	s0, s15	@ __fp16
	add	sp, sp, #16
	@ sp needed
	bx	lr
	.size	from, .-from
	.align	2
	.global	poly
	.syntax unified
	.arm
	.type	poly, %function
poly:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #16
	add	r3, sp, #6
	vst1.16	{d0[0]}, [r3]
	add	r3, sp, #4
	vst1.16	{d0[2]}, [r3]
	add	r3, sp, #2
	vst1.16	{d1[0]}, [r3]
	add	r3, sp, #6
	vld1.16	{d7[2]}, [r3]
	vmul.f16	s15, s15, s15
	add	r3, sp, #14
	vst1.16	{d7[2]}, [r3]
	add	r3, sp, #14
	vld1.16	{d7[0]}, [r3]
	add	r3, sp, #4
	vld1.16	{d7[2]}, [r3]
	vmul.f16	s15, s14, s15
	add	r3, sp, #12
	vst1.16	{d7[2]}, [r3]
	add	r3, sp, #6
	vld1.16	{d7[0]}, [r3]
	add	r3, sp, #2
	vld1.16	{d7[2]}, [r3]
	vdiv.f16	s15, s14, s15
	add	r3, sp, #10
	vst1.16	{d7[2]}, [r3]
	add	r3, sp, #12
	vld1.16	{d7[0]}, [r3]
	add	r3, sp, #10
	vld1.16	{d7[2]}, [r3]
	vsub.f16	s15, s14, s15
	vmov.f16	s14, #1.5e+0	@ __fp16
	vadd.f16	s15, s15, s14
	vmov	s0, s15	@ __fp16
	add	sp, sp, #16
	@ sp needed
	bx	lr
	.size	poly, .-poly
	.align	2
	.global	larger
	.syntax unified
	.arm
	.type	larger, %function
larger:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	add	r3, sp, #6
	vst1.16	{d0[0]}, [r3]
	add	r3, sp, #4
	vst1.16	{d0[2]}, [r3]
	add	r3, sp, #6
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s14, s15
	add	r3, sp, #4
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s15, s15
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	ble	.L18
	add	r3, sp, #6
	vld1.16	{d7[2]}, [r3]
	b	.L16
.L18:
	add	r3, sp, #4
	vld1.16	{d7[2]}, [r3]
.L16:
	vmov	s0, s15	@ __fp16
	add	sp, sp, #8
	@ sp needed
	bx	lr
	.size	larger, .-larger
	.align	2
	.global	axpy
	.syntax unified
	.arm
	.type	axpy, %function
axpy:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #24
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	add	r3, sp, #6
	vst1.16	{d0[0]}, [r3]
	str	r2, [sp]
	mov	r3, #0
	str	r3, [sp, #20]
	b	.L20
.L21:
	ldr	r3, [sp, #20]
	lsl	r3, r3, #1
	ldr	r2, [sp, #12]
	add	r3, r2, r3
	vld1.16	{d7[0]}, [r3]
	ldr	r3, [sp, #20]
	lsl	r3, r3, #1
	ldr	r2, [sp, #8]
	add	r3, r2, r3
	vld1.16	{d6[2]}, [r3]
	add	r3, sp, #6
	vld1.16	{d7[2]}, [r3]
	vmul.f16	s15, s13, s15
	ldr	r3, [sp, #20]
	lsl	r3, r3, #1
	ldr	r2, [sp, #12]
	add	r3, r2, r3
	vadd.f16	s15, s14, s15
	vst1.16	{d7[2]}, [r3]
	ldr	r3, [sp, #20]
	add	r3, r3, #1
	str	r3, [sp, #20]
.L20:
	ldr	r2, [sp, #20]
	ldr	r3, [sp]
	cmp	r2, r3
	blt	.L21
	nop
	nop
	add	sp, sp, #24
	@ sp needed
	bx	lr
	.size	axpy, .-axpy
	.align	2
	.global	sum
	.syntax unified
	.arm
	.type	sum, %function
sum:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #16
	str	r0, [sp, #4]
	str	r1, [sp]
	mov	r3, #0
	str	r3, [sp, #12]	@ float
	mov	r3, #0
	str	r3, [sp, #8]
	b	.L23
.L24:
	ldr	r3, [sp, #8]
	lsl	r3, r3, #1
	ldr	r2, [sp, #4]
	add	r3, r2, r3
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s15, s15
	vldr.32	s14, [sp, #12]
	vadd.f32	s15, s14, s15
	vstr.32	s15, [sp, #12]
	ldr	r3, [sp, #8]
	add	r3, r3, #1
	str	r3, [sp, #8]
.L23:
	ldr	r2, [sp, #8]
	ldr	r3, [sp]
	cmp	r2, r3
	blt	.L24
	ldr	r3, [sp, #12]	@ float
	vmov	s15, r3
	vmov.f32	s0, s15
	add	sp, sp, #16
	@ sp needed
	bx	lr
	.size	sum, .-sum
	.align	2
	.global	whole
	.syntax unified
	.arm
	.type	whole, %function
whole:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #24
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	str	r2, [sp, #4]
	mov	r3, #0
	str	r3, [sp, #20]
	b	.L27
.L28:
	ldr	r3, [sp, #20]
	lsl	r3, r3, #1
	ldr	r2, [sp, #8]
	add	r3, r2, r3
	vld1.16	{d7[2]}, [r3]
	ldr	r3, [sp, #20]
	lsl	r3, r3, #1
	ldr	r2, [sp, #12]
	add	r3, r2, r3
	vcvtb.f32.f16	s15, s15
	vcvt.s32.f32	s15, s15
	vmov.f16	r2, s15	@ int
	sxth	r2, r2
	strh	r2, [r3]	@ movhi
	ldr	r3, [sp, #20]
	add	r3, r3, #1
	str	r3, [sp, #20]
.L27:
	ldr	r2, [sp, #20]
	ldr	r3, [sp, #4]
	cmp	r2, r3
	blt	.L28
	nop
	nop
	add	sp, sp, #24
	@ sp needed
	bx	lr
	.size	whole, .-whole
	.global	__aeabi_f2lz
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #80
	movw	r3, #12345
	str	r3, [sp, #76]
	mov	r3, #0
	str	r3, [sp, #72]
	b	.L30
.L32:
	ldr	r2, [sp, #76]
	movw	r3, #20077
	movt	r3, 16838
	mul	r3, r3, r2
	add	r3, r3, #12288
	add	r3, r3, #57
	str	r3, [sp, #76]
	ldr	r3, [sp, #76]
	lsr	r3, r3, #15
	uxth	r1, r3
	ldr	r2, .L56
.LPIC0:
	add	r2, pc, r2
	ldr	r3, [sp, #72]
	lsl	r3, r3, #1
	add	r3, r2, r3
	strh	r1, [r3]	@ movhi
	ldr	r2, .L56+4
.LPIC1:
	add	r2, pc, r2
	ldr	r3, [sp, #72]
	lsl	r3, r3, #1
	add	r3, r2, r3
	ldrh	r3, [r3]
	and	r3, r3, #31744
	cmp	r3, #31744
	bne	.L31
	ldr	r2, .L56+8
.LPIC2:
	add	r2, pc, r2
	ldr	r3, [sp, #72]
	lsl	r3, r3, #1
	add	r3, r2, r3
	ldrh	r3, [r3]
	eor	r3, r3, #16384
	uxth	r1, r3
	ldr	r2, .L56+12
.LPIC3:
	add	r2, pc, r2
	ldr	r3, [sp, #72]
	lsl	r3, r3, #1
	add	r3, r2, r3
	strh	r1, [r3]	@ movhi
.L31:
	ldr	r3, [sp, #72]
	add	r3, r3, #1
	str	r3, [sp, #72]
.L30:
	ldr	r3, [sp, #72]
	cmp	r3, #23
	ble	.L32
	mov	r3, #0
	str	r3, [sp, #68]
	b	.L33
.L44:
	ldr	r2, .L56+16
.LPIC4:
	add	r2, pc, r2
	ldr	r3, [sp, #68]
	lsl	r3, r3, #1
	add	r3, r2, r3
	ldrh	r3, [r3]
	mov	r0, r3
	bl	from(PLT)
	add	r3, sp, #54
	vst1.16	{d0[0]}, [r3]
	ldr	r3, [sp, #68]
	add	r1, r3, #7
	movw	r3, #43691
	movt	r3, 10922
	smull	r2, r3, r3, r1
	asr	r2, r3, #2
	asr	r3, r1, #31
	sub	r3, r2, r3
	mov	r2, #24
	mul	r3, r2, r3
	sub	r3, r1, r3
	ldr	r2, .L56+20
.LPIC5:
	add	r2, pc, r2
	lsl	r3, r3, #1
	add	r3, r2, r3
	ldrh	r3, [r3]
	mov	r0, r3
	bl	from(PLT)
	add	r3, sp, #52
	vst1.16	{d0[0]}, [r3]
	ldr	r3, [sp, #68]
	add	r1, r3, #13
	movw	r3, #43691
	movt	r3, 10922
	smull	r2, r3, r3, r1
	asr	r2, r3, #2
	asr	r3, r1, #31
	sub	r3, r2, r3
	mov	r2, #24
	mul	r3, r2, r3
	sub	r3, r1, r3
	ldr	r2, .L56+24
.LPIC6:
	add	r2, pc, r2
	lsl	r3, r3, #1
	add	r3, r2, r3
	ldrh	r3, [r3]
	mov	r0, r3
	bl	from(PLT)
	add	r3, sp, #50
	vst1.16	{d0[0]}, [r3]
	add	r3, sp, #50
	vld1.16	{d1[0]}, [r3]
	add	r3, sp, #52
	vld1.16	{d0[2]}, [r3]
	add	r3, sp, #54
	vld1.16	{d0[0]}, [r3]
	bl	poly(PLT)
	vmov	s15, s0	@ __fp16
	vmov	s0, s15	@ __fp16
	bl	bits(PLT)
	mov	r3, r0
	lsl	r4, r3, #16
	add	r3, sp, #52
	vld1.16	{d0[2]}, [r3]
	add	r3, sp, #54
	vld1.16	{d0[0]}, [r3]
	bl	larger(PLT)
	vmov	s15, s0	@ __fp16
	vmov	s0, s15	@ __fp16
	bl	bits(PLT)
	mov	r3, r0
	orr	r3, r4, r3
	mov	r2, #0
	str	r3, [sp]
	str	r2, [sp, #4]
	ldrd	r0, [sp]
	bl	print_num(PLT)
	add	r3, sp, #54
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s15, s15
	vcvt.s32.f32	s15, s15
	vmov	r2, s15	@ int
	mov	r3, #0
	str	r2, [sp, #8]
	str	r3, [sp, #12]
	ldrd	r0, [sp, #8]
	bl	print_num(PLT)
	add	r3, sp, #52
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s14, s15
	movw	r3, #0
	vmov.f16	s15, r3	@ __fp16
	vcvtb.f32.f16	s15, s15
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	bpl	.L54
	add	r3, sp, #52
	vld1.16	{d7[2]}, [r3]
	vneg.f16	s15, s15
	vcvtb.f32.f16	s15, s15
	vmov	r0, s15
	bl	__aeabi_f2lz(PLT)
	mov	r2, r0
	mov	r3, r1
	b	.L36
.L54:
	add	r3, sp, #52
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s15, s15
	vmov	r0, s15
	bl	__aeabi_f2lz(PLT)
	mov	r2, r0
	mov	r3, r1
.L36:
	mov	r3, #0
	str	r2, [sp, #16]
	str	r3, [sp, #20]
	ldrd	r0, [sp, #16]
	bl	print_num(PLT)
	ldr	r2, [sp, #76]
	ldr	r3, [sp, #68]
	lsr	r3, r2, r3
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	vcvtb.f16.f32	s15, s15
	vmov	s0, s15	@ __fp16
	bl	bits(PLT)
	mov	r3, r0
	lsl	r4, r3, #16
	add	r3, sp, #54
	vld1.16	{d7[2]}, [r3]
	vcvtb.f64.f16	d16, s15
	vmov.f64	d17, #3.0e+0
	vmul.f64	d16, d16, d17
	vcvtb.f16.f64	s15, d16
	vmov	s0, s15	@ __fp16
	bl	bits(PLT)
	mov	r3, r0
	orr	r3, r4, r3
	mov	r2, #0
	str	r3, [sp, #24]
	str	r2, [sp, #28]
	ldrd	r0, [sp, #24]
	bl	print_num(PLT)
	add	r3, sp, #54
	vld1.16	{d7[0]}, [r3]
	add	r3, sp, #52
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s14, s14
	vcvtb.f32.f16	s15, s15
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	movmi	r3, #1
	movpl	r3, #0
	uxtb	r3, r3
	mov	r2, r3
	add	r3, sp, #54
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s14, s15
	add	r3, sp, #50
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s15, s15
	vcmp.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	bne	.L37
	mov	r3, #2
	b	.L38
.L37:
	mov	r3, #0
.L38:
	orr	r2, r3, r2
	add	r3, sp, #54
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s14, s15
	add	r3, sp, #50
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s15, s15
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	blt	.L55
	mov	r3, #4
	b	.L41
.L55:
	mov	r3, #0
.L41:
	orr	r2, r3, r2
	add	r3, sp, #54
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s14, s15
	add	r3, sp, #52
	vld1.16	{d7[2]}, [r3]
	vcvtb.f32.f16	s15, s15
	vcmp.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	beq	.L42
	mov	r3, #8
	b	.L43
.L42:
	mov	r3, #0
.L43:
	orr	r3, r3, r2
	mov	r2, r3
	mov	r3, #0
	str	r2, [sp, #32]
	str	r3, [sp, #36]
	ldrd	r0, [sp, #32]
	bl	print_num(PLT)
	ldr	r3, [sp, #68]
	uxth	r3, r3
	mov	r2, r3	@ movhi
	mov	r3, r2	@ movhi
	lsl	r3, r3, #2
	add	r3, r3, r2
	lsl	r3, r3, #3
	uxth	r3, r3
	add	r3, r3, #15360
	uxth	r3, r3
	mov	r0, r3
	bl	from(PLT)
	vmov	s15, s0	@ __fp16
	ldr	r2, .L56+28
.LPIC7:
	add	r2, pc, r2
	ldr	r3, [sp, #68]
	lsl	r3, r3, #1
	add	r3, r2, r3
	vst1.16	{d7[2]}, [r3]
	ldr	r3, [sp, #68]
	add	r3, r3, #1
	str	r3, [sp, #68]
.L33:
	ldr	r3, [sp, #68]
	cmp	r3, #23
	ble	.L44
	mov	r2, #24
	vmov.f16	s0, #2.5e-1	@ __fp16
	ldr	r3, .L56+32
.LPIC8:
	add	r3, pc, r3
	mov	r1, r3
	ldr	r3, .L56+36
.LPIC9:
	add	r3, pc, r3
	mov	r0, r3
	bl	axpy(PLT)
	mov	r3, #0
	str	r3, [sp, #64]
	b	.L45
.L46:
	ldr	r2, .L56+40
.LPIC10:
	add	r2, pc, r2
	ldr	r3, [sp, #64]
	lsl	r3, r3, #1
	add	r3, r2, r3
	vld1.16	{d7[2]}, [r3]
	vmov	s0, s15	@ __fp16
	bl	bits(PLT)
	mov	r3, r0
	mov	r2, #0
	mov	r10, r3
	mov	fp, r2
	mov	r0, r10
	mov	r1, fp
	bl	print_num(PLT)
	ldr	r3, [sp, #64]
	add	r3, r3, #1
	str	r3, [sp, #64]
.L45:
	ldr	r3, [sp, #64]
	cmp	r3, #23
	ble	.L46
	mov	r3, #0
	str	r3, [sp, #60]
	b	.L47
.L48:
	ldr	r3, [sp, #60]
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	vmov.f32	s14, #1.25e+0
	vmul.f32	s15, s15, s14
	vmov.f32	s14, #9.0e+0
	vsub.f32	s15, s15, s14
	vcvtb.f16.f32	s15, s15
	ldr	r2, .L56+44
.LPIC11:
	add	r2, pc, r2
	ldr	r3, [sp, #60]
	lsl	r3, r3, #1
	add	r3, r2, r3
	vst1.16	{d7[2]}, [r3]
	ldr	r3, [sp, #60]
	add	r3, r3, #1
	str	r3, [sp, #60]
.L47:
	ldr	r3, [sp, #60]
	cmp	r3, #22
	ble	.L48
	mov	r1, #23
	ldr	r3, .L56+48
.LPIC12:
	add	r3, pc, r3
	mov	r0, r3
	bl	sum(PLT)
	vmov.f32	s15, s0
	vstr.32	s15, [sp, #40]
	ldr	r3, [sp, #40]
	str	r3, [sp, #44]
	ldr	r3, [sp, #44]
	mov	r2, #0
	mov	r8, r3
	mov	r9, r2
	mov	r0, r8
	mov	r1, r9
	bl	print_num(PLT)
	mov	r2, #23
	ldr	r3, .L56+52
.LPIC13:
	add	r3, pc, r3
	mov	r1, r3
	ldr	r3, .L56+56
.LPIC14:
	add	r3, pc, r3
	mov	r0, r3
	bl	whole(PLT)
	mov	r3, #0
	str	r3, [sp, #56]
	b	.L49
.L50:
	ldr	r2, .L56+60
.LPIC15:
	add	r2, pc, r2
	ldr	r3, [sp, #56]
	lsl	r3, r3, #1
	add	r3, r2, r3
	ldrsh	r3, [r3]
	mov	r2, r3
	mov	r3, #0
	mov	r6, r2
	mov	r7, r3
	mov	r0, r6
	mov	r1, r7
	bl	print_num(PLT)
	ldr	r3, [sp, #56]
	add	r3, r3, #1
	str	r3, [sp, #56]
.L49:
	ldr	r3, [sp, #56]
	cmp	r3, #22
	ble	.L50
	mov	r3, #0
	mov	r0, r3
	add	sp, sp, #80
	@ sp needed
	pop	{r4, r6, r7, r8, r9, r10, fp, pc}
.L57:
	.align	2
.L56:
	.word	table.3-(.LPIC0+8)
	.word	table.3-(.LPIC1+8)
	.word	table.3-(.LPIC2+8)
	.word	table.3-(.LPIC3+8)
	.word	table.3-(.LPIC4+8)
	.word	table.3-(.LPIC5+8)
	.word	table.3-(.LPIC6+8)
	.word	out.2-(.LPIC7+8)
	.word	table.3-(.LPIC8+8)
	.word	out.2-(.LPIC9+8)
	.word	out.2-(.LPIC10+8)
	.word	small.1-(.LPIC11+8)
	.word	small.1-(.LPIC12+8)
	.word	small.1-(.LPIC13+8)
	.word	ints.0-(.LPIC14+8)
	.word	ints.0-(.LPIC15+8)
	.size	main, .-main
	.local	table.3
	.comm	table.3,48,4
	.local	out.2
	.comm	out.2,48,4
	.local	small.1
	.comm	small.1,46,4
	.local	ints.0
	.comm	ints.0,46,4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
