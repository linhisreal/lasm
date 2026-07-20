# exit: 0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.cpu	cortex-a15
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	neon-vfpv4
	.eabi_attribute	36, 1	@ Tag_FP_HP_extension
	.eabi_attribute	42, 1	@ Tag_MPextension_use
	.eabi_attribute	44, 2	@ Tag_DIV_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	68, 3	@ Tag_Virtualization_use
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	28, 1	@ Tag_ABI_VFP_args
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"floats.c"
	.globl	main                            @ -- Begin function main
	.p2align	3
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#144
	sub	sp, sp, #144
	ldr	r0, .LCPI0_2
.LPC0_0:
	add	r0, pc, r0
	str	r0, [sp, #32]                   @ 4-byte Spill
	vldr	d16, [r0]
	vstr	d16, [r11, #-8]
	vldr	d16, [r0, #8]
	vstr	d16, [r11, #-16]
	vldr	d16, [r0, #16]
	vstr	d16, [r11, #-24]
	vldr	d16, [r0, #24]
	vstr	d16, [r11, #-32]
	vldr	d16, [r0, #32]
	vstr	d16, [r11, #-40]
	vldr	d16, [r0, #40]
	vstr	d16, [r11, #-48]
	ldr	r0, .LCPI0_3
.LPC0_1:
	add	r0, pc, r0
	str	r0, [sp, #28]                   @ 4-byte Spill
	ldr	r1, .LCPI0_4
.LPC0_2:
	ldr	r1, [pc, r1]
	str	r1, [r11, #-52]
	ldr	r1, [r0, #4]
	str	r1, [r11, #-56]
	ldr	r1, [r0, #8]
	str	r1, [r11, #-60]
	ldr	r0, [r0, #12]
	str	r0, [r11, #-64]
	vldr	d16, [r11, #-32]
	vmul.f64	d16, d16, d16
	vstr	d16, [sp, #72]
	vldr	d16, [sp, #72]
	vldr	d17, [sp, #72]
	vsub.f64	d16, d16, d17
	vstr	d16, [sp, #64]
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-16]
	vadd.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-24]
	vsub.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-24]
	vmul.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-24]
	vldr	d17, [r11, #-48]
	vdiv.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-16]
	vldr	d0, [r11, #-24]
	vfma.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-16]
	vldr	d0, [r11, #-24]
	vfnma.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-48]
	vsqrt.f64	d0, d16
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-16]
	vabs.f64	d0, d16
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-40]
	vneg.f64	d0, d16
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-32]
	vmul.f64	d0, d16, d16
	bl	bits64
	bl	print_num
	vldr	d0, [sp, #64]
	bl	bits64
	bl	print_num
	vldr	s0, [r11, #-52]
	vldr	s2, [r11, #-56]
	vadd.f32	s0, s0, s2
	bl	bits32
	bl	print_num
	vldr	s2, [r11, #-52]
	vldr	s4, [r11, #-60]
	vldr	s0, [r11, #-56]
	vfnms.f32	s0, s2, s4
	bl	bits32
	bl	print_num
	vldr	s0, [r11, #-60]
	vmov.f32	s2, #3.000000e+00
	vdiv.f32	s0, s0, s2
	bl	bits32
	bl	print_num
	vldr	s0, [r11, #-64]
	vmov.f32	s2, #1.000000e+01
	vmul.f32	s0, s0, s2
	bl	bits32
	bl	print_num
	vldr	s0, [r11, #-60]
	vsqrt.f32	s0, s0
	bl	bits32
	bl	print_num
	vldr	s0, [r11, #-60]
	vcvt.f64.f32	d0, s0
	bl	bits64
	bl	print_num
	vldr	d16, [r11, #-24]
	vcvt.f32.f64	s0, d16
	bl	bits32
	bl	print_num
	vldr	d16, [r11, #-32]
	vcvt.f32.f64	s0, d16
	bl	bits32
	bl	print_num
	ldr	r0, .LCPI0_5
.LPC0_3:
	add	r0, pc, r0
	str	r0, [sp, #24]                   @ 4-byte Spill
	ldrd	r2, r3, [r0]
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_l2d
	vmov	d0, r0, r1
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrd	r2, r3, [r0, #8]
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_l2d
	vmov	d0, r0, r1
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrd	r2, r3, [r0, #8]
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_l2f
	vmov	s0, r0
	bl	bits32
	bl	print_num
	ldr	r0, .LCPI0_6
.LPC0_4:
	add	r0, pc, r0
	str	r0, [sp, #20]                   @ 4-byte Spill
	ldrd	r2, r3, [r0]
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_ul2d
	vmov	d0, r0, r1
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldrd	r2, r3, [r0, #8]
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_ul2d
	vmov	d0, r0, r1
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldrd	r2, r3, [r0, #8]
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_ul2f
	vmov	s0, r0
	bl	bits32
	bl	print_num
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrd	r0, r1, [r0, #16]
                                        @ kill: def $r0 killed $r0 killed $r0_r1
	vmov	s0, r0
	vcvt.f64.u32	d0, s0
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrd	r0, r1, [r0]
                                        @ kill: def $r0 killed $r0 killed $r0_r1
	vmov	s0, r0
	vcvt.f32.s32	s0, s0
	bl	bits32
	bl	print_num
	vldr	d16, [r11, #-16]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d16, [r0, #56]
	vcvt.s32.f64	s0, d16
	vmov	r0, s0
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d16, [r0, #64]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d16, [r0, #72]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d16, [r0, #64]
	vmov	r0, r1, d16
	bl	__aeabi_d2ulz
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d16, [r0, #80]
	vcvt.u32.f64	s0, d16
	vmov	r0, s0
	mov	r1, #0
	str	r1, [sp, #36]                   @ 4-byte Spill
	bl	print_num
	vldr	s0, [r11, #-56]
	vcvt.s32.f32	s0, s0
	vmov	r0, s0
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldr	r0, [r0, #28]
	bl	__aeabi_f2lz
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d0, [r0, #48]
	bl	llround
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d0, [r0, #56]
	bl	llround
	bl	print_num
	vldr	d0, [r11, #-16]
	bl	floor
	bl	bits64
	bl	print_num
	vldr	d0, [r11, #-16]
	bl	ceil
	bl	bits64
	bl	print_num
	vldr	d0, [r11, #-16]
	bl	trunc
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d0, [r0, #48]
	bl	round
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d0, [r0, #48]
	bl	rint
	bl	bits64
	bl	print_num
	vldr	s0, [r11, #-56]
	bl	floorf
	bl	bits32
	bl	print_num
	vldr	d0, [r11, #-8]
	vldr	d1, [r11, #-16]
	bl	fmin
	bl	bits64
	bl	print_num
	vldr	d0, [sp, #64]
	vldr	d1, [r11, #-16]
	bl	fmax
	bl	bits64
	bl	print_num
	vldr	s0, [r11, #-52]
	vldr	s1, [r11, #-56]
	bl	fminf
	bl	bits32
	bl	print_num
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	str	r1, [sp, #60]
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-16]
	ldr	r0, [sp, #60]
	orr	r2, r0, #1
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	movmi	r0, r2
	str	r0, [sp, #60]
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-16]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwgt	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #1
	str	r0, [sp, #60]
	vldr	d16, [r11, #-8]
	vcmp.f64	d16, d16
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwvc	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #2
	str	r0, [sp, #60]
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-16]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwge	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #3
	str	r0, [sp, #60]
	vldr	d16, [r11, #-8]
	vcmp.f64	d16, d16
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwvc	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #4
	str	r0, [sp, #60]
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-16]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwne	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #5
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vldr	d17, [r11, #-8]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwmi	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #6
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vldr	d17, [r11, #-8]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwgt	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #7
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vcmp.f64	d16, d16
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwvc	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #8
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vcmp.f64	d16, d16
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwvs	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #9
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vldr	d17, [r11, #-8]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwlt	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #10
	str	r0, [sp, #60]
	vldr	s0, [r11, #-52]
	vldr	s2, [r11, #-56]
	vcmp.f32	s0, s2
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwmi	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #11
	str	r0, [sp, #60]
	vldr	s0, [r11, #-56]
	vldr	s2, [r11, #-52]
	vcmp.f32	s0, s2
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	movwls	r2, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r2, lsl #12
	str	r0, [sp, #60]
	vldr	d16, [r11, #-40]
	vcmp.f64	d16, #0
	vmrs	APSR_nzcv, fpscr
	movweq	r1, #1
	ldr	r0, [sp, #60]
	orr	r0, r0, r1, lsl #13
	str	r0, [sp, #60]
	ldr	r0, [sp, #60]
	asr	r1, r0, #31
	bl	print_num
	vldr	d16, .LCPI0_1
	vstr	d16, [sp, #48]
	vldr	s0, .LCPI0_0
	vstr	s0, [sp, #44]
	movw	r0, #1
	str	r0, [sp, #40]
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #40]
	cmp	r0, #100
	bgt	.LBB0_4
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #40]
	vmov	s0, r0
	vcvt.f64.s32	d17, s0
	vmov.f64	d16, #1.000000e+00
	vdiv.f64	d17, d16, d17
	vldr	d16, [sp, #48]
	vadd.f64	d16, d16, d17
	vstr	d16, [sp, #48]
	vldr	s2, [r11, #-60]
	ldr	r0, [sp, #40]
	vmov	s0, r0
	vcvt.f32.s32	s4, s0
	vldr	s0, [sp, #44]
	vfma.f32	s0, s2, s4
	vstr	s0, [sp, #44]
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #40]
	add	r0, r0, #1
	str	r0, [sp, #40]
	b	.LBB0_1
.LBB0_4:
	vldr	d0, [sp, #48]
	bl	bits64
	bl	print_num
	vldr	s0, [sp, #44]
	bl	bits32
	bl	print_num
	vldr	d16, [r11, #-8]
	vldr	d17, [r11, #-24]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	ble	.LBB0_6
@ %bb.5:
	vldr	d16, [r11, #-8]
	vstr	d16, [sp, #8]                   @ 8-byte Spill
	b	.LBB0_7
.LBB0_6:
	vldr	d16, [r11, #-24]
	vstr	d16, [sp, #8]                   @ 8-byte Spill
.LBB0_7:
	vldr	d0, [sp, #8]                    @ 8-byte Reload
	bl	bits64
	bl	print_num
	vldr	s0, [r11, #-52]
	vldr	s2, [r11, #-56]
	vcmp.f32	s0, s2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB0_9
@ %bb.8:
	vldr	s0, [r11, #-52]
	vstr	s0, [sp, #4]                    @ 4-byte Spill
	b	.LBB0_10
.LBB0_9:
	vldr	s0, [r11, #-56]
	vstr	s0, [sp, #4]                    @ 4-byte Spill
.LBB0_10:
	vldr	s0, [sp, #4]                    @ 4-byte Reload
	bl	bits32
	bl	print_num
	movw	r0, #0
	mov	sp, r11
	pop	{r11, pc}
	.p2align	3
@ %bb.11:
.LCPI0_1:
	.long	0                               @ double 0
	.long	0
.LCPI0_0:
	.long	0x00000000                      @ float 0
.LCPI0_2:
	.long	vd-(.LPC0_0+8)
.LCPI0_3:
	.long	vf-(.LPC0_1+8)
.LCPI0_4:
	.long	vf-(.LPC0_2+8)
.LCPI0_5:
	.long	vl-(.LPC0_3+8)
.LCPI0_6:
	.long	vu-(.LPC0_4+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function print_num
	.type	print_num,%function
	.code	32                              @ @print_num
print_num:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#40
	sub	sp, sp, #40
	str	r0, [r11, #-8]
	str	r1, [r11, #-4]
	movw	r0, #23
	str	r0, [sp, #4]
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r1, r0, r1
	movw	r0, #10
	strb	r0, [r1]
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-8]
	ldr	r2, [r11, #-4]
	lsr	r1, r0, #1
	orr	r1, r1, r2, lsl #31
	adds	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add	r3, r3, r12, lsr #2
	sub	r1, r1, r3
	and	r0, r0, #1
	orr	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	sub	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r0, [r11, #-8]
	ldr	r12, [r11, #-4]
	lsr	r0, r0, #1
	orr	r0, r0, r12, lsl #31
	adds	r1, r0, r12, lsr #1
	adc	r1, r1, #0
	umull	r3, lr, r1, r2
	bic	r3, lr, #3
	add	r3, r3, lr, lsr #2
	sub	r1, r1, r3
	subs	r0, r0, r1
	umull	r1, lr, r0, r2
	movw	r3, #52428
	movt	r3, #52428
	mla	r3, r0, r3, lr
	mov	r0, #0
	rsc	r0, r0, r12, lsr #1
	mla	r0, r0, r2, r3
	str	r1, [r11, #-8]
	str	r0, [r11, #-4]
@ %bb.2:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	orr	r0, r0, r1
	cmp	r0, #0
	bne	.LBB1_1
	b	.LBB1_3
.LBB1_3:
	add	r0, sp, #8
	ldr	r1, [sp, #4]
	add	r0, r0, r1
	ldr	r2, [sp, #4]
	movw	r1, #24
	sub	r1, r1, r2
	bl	print
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end1:
	.size	print_num, .Lfunc_end1-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function bits64
	.type	bits64,%function
	.code	32                              @ @bits64
bits64:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, sp, #16
	vstr	d0, [sp, #8]
	vldr	d16, [sp, #8]
	vstr	d16, [sp]
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	add	sp, sp, #16
	bx	lr
.Lfunc_end2:
	.size	bits64, .Lfunc_end2-bits64
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function bits32
	.type	bits32,%function
	.code	32                              @ @bits32
bits32:
	.fnstart
@ %bb.0:
	.pad	#8
	sub	sp, sp, #8
	vstr	s0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp]
	ldr	r0, [sp]
	mov	r1, #0
	add	sp, sp, #8
	bx	lr
.Lfunc_end3:
	.size	bits32, .Lfunc_end3-bits32
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function print
	.type	print,%function
	.code	32                              @ @print
print:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#8
	sub	sp, sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movw	r0, #4
	movw	r1, #1
	bl	sys3
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end4:
	.size	print, .Lfunc_end4-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function sys3
	.type	sys3,%function
	.code	32                              @ @sys3
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, r10, r11, lr}
	push	{r7, r10, r11, lr}
	.setfp	r11, sp, #8
	add	r11, sp, #8
	.pad	#32
	sub	sp, sp, #32
	str	r0, [r11, #-12]
	str	r1, [r11, #-16]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [r11, #-12]
	str	r0, [sp, #12]
	ldr	r0, [r11, #-16]
	str	r0, [sp, #8]
	ldr	r0, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	str	r0, [sp]
	ldr	r0, [sp, #8]
	ldr	r7, [sp, #12]
	ldr	r1, [sp, #4]
	ldr	r2, [sp]
	@APP
	svc	#0
	@NO_APP
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	sub	sp, r11, #8
	pop	{r7, r10, r11, pc}
.Lfunc_end5:
	.size	sys3, .Lfunc_end5-sys3
	.cantunwind
	.fnend
                                        @ -- End function
	.type	vd,%object                      @ @vd
	.data
	.p2align	3, 0x0
vd:
	.long	0                               @ double 1.5
	.long	1073217536
	.long	0                               @ double -2.25
	.long	3221356544
	.long	2576980378                      @ double 0.10000000000000001
	.long	1069128089
	.long	2281731484                      @ double 1.0000000000000001E+300
	.long	2117592124
	.long	0                               @ double -0
	.long	2147483648
	.long	0                               @ double 3
	.long	1074266112
	.long	0                               @ double 2.5
	.long	1074003968
	.long	0                               @ double -2.5
	.long	3221487616
	.long	1620131072                      @ double 1.0E+19
	.long	1138841828
	.long	1620131072                      @ double -1.0E+19
	.long	3286325476
	.long	0                               @ double 4.0E+9
	.long	1106103653
	.size	vd, 88

	.type	vf,%object                      @ @vf
	.p2align	2, 0x0
vf:
	.long	0x3fc00000                      @ float 1.5
	.long	0xc0100000                      @ float -2.25
	.long	0x3dcccccd                      @ float 0.100000001
	.long	0x7f61b1e6                      @ float 3.00000001E+38
	.long	0x80000000                      @ float -0
	.long	0x40400000                      @ float 3
	.long	0x40200000                      @ float 2.5
	.long	0xc0f80000                      @ float -7.75
	.size	vf, 32

	.type	vl,%object                      @ @vl
	.p2align	3, 0x0
vl:
	.long	4294967291                      @ 0xfffffffffffffffb
	.long	4294967295
	.long	1                               @ 0x20000000000001
	.long	2097152
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.size	vl, 24

	.type	vu,%object                      @ @vu
	.p2align	3, 0x0
vu:
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	1                               @ 0x8000000000000001
	.long	2147483648
	.size	vu, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym print_num
	.addrsig_sym bits64
	.addrsig_sym bits32
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym vd
	.addrsig_sym vf
	.addrsig_sym vl
	.addrsig_sym vu
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals
