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
	.p2align	2
	.type	main,%function
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#144
	sub	sp, #144
	ldr	r0, .LCPI0_4
.LPC0_0:
	add	r0, pc
	str	r0, [sp, #32]                   @ 4-byte Spill
	vldr	d16, [r0]
	vstr	d16, [sp, #136]
	vldr	d16, [r0, #8]
	vstr	d16, [sp, #128]
	vldr	d16, [r0, #16]
	vstr	d16, [sp, #120]
	vldr	d16, [r0, #24]
	vstr	d16, [sp, #112]
	vldr	d16, [r0, #32]
	vstr	d16, [sp, #104]
	vldr	d16, [r0, #40]
	vstr	d16, [sp, #96]
	ldr	r0, .LCPI0_5
.LPC0_1:
	add	r0, pc
	str	r0, [sp, #28]                   @ 4-byte Spill
	ldr	r1, [r0]
	str	r1, [sp, #92]
	ldr	r1, [r0, #4]
	str	r1, [sp, #88]
	ldr	r1, [r0, #8]
	str	r1, [sp, #84]
	ldr	r0, [r0, #12]
	str	r0, [sp, #80]
	vldr	d16, [sp, #112]
	vmul.f64	d16, d16, d16
	vstr	d16, [sp, #72]
	vldr	d16, [sp, #72]
	vldr	d17, [sp, #72]
	vsub.f64	d16, d16, d17
	vstr	d16, [sp, #64]
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #128]
	vadd.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #120]
	vsub.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #120]
	vmul.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #120]
	vldr	d17, [sp, #96]
	vdiv.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #128]
	vldr	d0, [sp, #120]
	vfma.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #128]
	vldr	d0, [sp, #120]
	vfnma.f64	d0, d16, d17
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #96]
	vsqrt.f64	d0, d16
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #128]
	vabs.f64	d0, d16
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #104]
	vneg.f64	d0, d16
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #112]
	vmul.f64	d0, d16, d16
	bl	bits64
	bl	print_num
	vldr	d0, [sp, #64]
	bl	bits64
	bl	print_num
	vldr	s0, [sp, #92]
	vldr	s2, [sp, #88]
	vadd.f32	s0, s0, s2
	bl	bits32
	bl	print_num
	vldr	s2, [sp, #92]
	vldr	s4, [sp, #84]
	vldr	s0, [sp, #88]
	vfnms.f32	s0, s2, s4
	bl	bits32
	bl	print_num
	vldr	s0, [sp, #84]
	vmov.f32	s2, #3.000000e+00
	vdiv.f32	s0, s0, s2
	bl	bits32
	bl	print_num
	vldr	s0, [sp, #80]
	vmov.f32	s2, #1.000000e+01
	vmul.f32	s0, s0, s2
	bl	bits32
	bl	print_num
	vldr	s0, [sp, #84]
	vsqrt.f32	s0, s0
	bl	bits32
	bl	print_num
	vldr	s0, [sp, #84]
	vcvt.f64.f32	d0, s0
	bl	bits64
	bl	print_num
	vldr	d16, [sp, #120]
	vcvt.f32.f64	s0, d16
	bl	bits32
	bl	print_num
	vldr	d16, [sp, #112]
	vcvt.f32.f64	s0, d16
	bl	bits32
	bl	print_num
	ldr	r0, .LCPI0_6
.LPC0_2:
	add	r0, pc
	str	r0, [sp, #24]                   @ 4-byte Spill
	ldrd	r0, r1, [r0]
	bl	__aeabi_l2d
	vmov	d0, r0, r1
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrd	r0, r1, [r0, #8]
	bl	__aeabi_l2d
	vmov	d0, r0, r1
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrd	r0, r1, [r0, #8]
	bl	__aeabi_l2f
	vmov	s0, r0
	bl	bits32
	bl	print_num
	ldr	r0, .LCPI0_7
.LPC0_3:
	add	r0, pc
	str	r0, [sp, #20]                   @ 4-byte Spill
	ldrd	r0, r1, [r0]
	bl	__aeabi_ul2d
	vmov	d0, r0, r1
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldrd	r0, r1, [r0, #8]
	bl	__aeabi_ul2d
	vmov	d0, r0, r1
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldrd	r0, r1, [r0, #8]
	bl	__aeabi_ul2f
	vmov	s0, r0
	bl	bits32
	bl	print_num
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrd	r0, r1, [r0, #16]
	vmov	s0, r0
	vcvt.f64.u32	d0, s0
	bl	bits64
	bl	print_num
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrd	r0, r1, [r0]
	vmov	s0, r0
	vcvt.f32.s32	s0, s0
	bl	bits32
	bl	print_num
	vldr	d16, [sp, #128]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	bl	print_num
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	vldr	d16, [r0, #56]
	vcvt.s32.f64	s0, d16
	vmov	r0, s0
	asrs	r1, r0, #31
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
	movs	r1, #0
	str	r1, [sp, #36]                   @ 4-byte Spill
	bl	print_num
	vldr	s0, [sp, #88]
	vcvt.s32.f32	s0, s0
	vmov	r0, s0
	asrs	r1, r0, #31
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
	vldr	d0, [sp, #128]
	bl	floor
	bl	bits64
	bl	print_num
	vldr	d0, [sp, #128]
	bl	ceil
	bl	bits64
	bl	print_num
	vldr	d0, [sp, #128]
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
	vldr	s0, [sp, #88]
	bl	floorf
	bl	bits32
	bl	print_num
	vldr	d0, [sp, #136]
	vldr	d1, [sp, #128]
	bl	fmin
	bl	bits64
	bl	print_num
	vldr	d0, [sp, #64]
	vldr	d1, [sp, #128]
	bl	fmax
	bl	bits64
	bl	print_num
	vldr	s0, [sp, #92]
	vldr	s1, [sp, #88]
	bl	fminf
	bl	bits32
	bl	print_num
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	str	r1, [sp, #60]
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #128]
	ldr	r0, [sp, #60]
	orr	r2, r0, #1
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	it	mi
	movmi	r0, r2
	str	r0, [sp, #60]
	vldr	d16, [sp, #136]
	b.w	.LBB0_5
	.p2align	2
@ %bb.1:
.LCPI0_4:
	.long	vd-(.LPC0_0+4)
	.p2align	2
@ %bb.2:
.LCPI0_5:
	.long	vf-(.LPC0_1+4)
	.p2align	2
@ %bb.3:
.LCPI0_6:
	.long	vl-(.LPC0_2+4)
	.p2align	2
@ %bb.4:
.LCPI0_7:
	.long	vu-(.LPC0_3+4)
	.p2align	1
.LBB0_5:
	vldr	d17, [sp, #128]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	gt
	movgt	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #1
	str	r0, [sp, #60]
	vldr	d16, [sp, #136]
	vcmp.f64	d16, d16
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	vc
	movvc	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #2
	str	r0, [sp, #60]
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #128]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	ge
	movge	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #3
	str	r0, [sp, #60]
	vldr	d16, [sp, #136]
	vcmp.f64	d16, d16
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	vc
	movvc	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #4
	str	r0, [sp, #60]
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #128]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	ne
	movne	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #5
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vldr	d17, [sp, #136]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	mi
	movmi	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #6
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vldr	d17, [sp, #136]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	gt
	movgt	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #7
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vcmp.f64	d16, d16
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	vc
	movvc	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #8
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vcmp.f64	d16, d16
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	vs
	movvs	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #9
	str	r0, [sp, #60]
	vldr	d16, [sp, #64]
	vldr	d17, [sp, #136]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	lt
	movlt	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #10
	str	r0, [sp, #60]
	vldr	s0, [sp, #92]
	vldr	s2, [sp, #88]
	vcmp.f32	s0, s2
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	mi
	movmi	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #11
	str	r0, [sp, #60]
	vldr	s0, [sp, #88]
	vldr	s2, [sp, #92]
	vcmp.f32	s0, s2
	vmrs	APSR_nzcv, fpscr
	mov	r2, r1
	it	ls
	movls	r2, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r2, lsl #12
	str	r0, [sp, #60]
	vldr	d16, [sp, #104]
	vcmp.f64	d16, #0
	vmrs	APSR_nzcv, fpscr
	it	eq
	moveq	r1, #1
	ldr	r0, [sp, #60]
	orr.w	r0, r0, r1, lsl #13
	str	r0, [sp, #60]
	ldr	r0, [sp, #60]
	asr.w	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	str	r0, [sp, #52]
	str	r0, [sp, #48]
	str	r0, [sp, #44]
	movs	r0, #1
	str	r0, [sp, #40]
	b	.LBB0_6
.LBB0_6:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #40]
	cmp	r0, #100
	bgt	.LBB0_9
	b	.LBB0_7
.LBB0_7:                                @   in Loop: Header=BB0_6 Depth=1
	vldr	s0, [sp, #40]
	vcvt.f64.s32	d17, s0
	vmov.f64	d16, #1.000000e+00
	vdiv.f64	d17, d16, d17
	vldr	d16, [sp, #48]
	vadd.f64	d16, d16, d17
	vstr	d16, [sp, #48]
	vldr	s2, [sp, #84]
	vldr	s0, [sp, #40]
	vcvt.f32.s32	s4, s0
	vldr	s0, [sp, #44]
	vfma.f32	s0, s2, s4
	vstr	s0, [sp, #44]
	b	.LBB0_8
.LBB0_8:                                @   in Loop: Header=BB0_6 Depth=1
	ldr	r0, [sp, #40]
	adds	r0, #1
	str	r0, [sp, #40]
	b	.LBB0_6
.LBB0_9:
	vldr	d0, [sp, #48]
	bl	bits64
	bl	print_num
	vldr	s0, [sp, #44]
	bl	bits32
	bl	print_num
	vldr	d16, [sp, #136]
	vldr	d17, [sp, #120]
	vcmp.f64	d16, d17
	vmrs	APSR_nzcv, fpscr
	ble	.LBB0_11
	b	.LBB0_10
.LBB0_10:
	vldr	d16, [sp, #136]
	vstr	d16, [sp, #8]                   @ 8-byte Spill
	b	.LBB0_12
.LBB0_11:
	vldr	d16, [sp, #120]
	vstr	d16, [sp, #8]                   @ 8-byte Spill
	b	.LBB0_12
.LBB0_12:
	vldr	d0, [sp, #8]                    @ 8-byte Reload
	bl	bits64
	bl	print_num
	vldr	s0, [sp, #92]
	vldr	s2, [sp, #88]
	vcmp.f32	s0, s2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB0_14
	b	.LBB0_13
.LBB0_13:
	vldr	s0, [sp, #92]
	vstr	s0, [sp, #4]                    @ 4-byte Spill
	b	.LBB0_15
.LBB0_14:
	vldr	s0, [sp, #88]
	vstr	s0, [sp, #4]                    @ 4-byte Spill
	b	.LBB0_15
.LBB0_15:
	vldr	s0, [sp, #4]                    @ 4-byte Reload
	bl	bits32
	bl	print_num
	movs	r0, #0
	add	sp, #144
	pop	{r7, pc}
@ %bb.16:
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print_num
	.type	print_num,%function
	.code	16                              @ @print_num
	.thumb_func
print_num:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#40
	sub	sp, #40
                                        @ kill: def $r2 killed $r1
                                        @ kill: def $r2 killed $r0
	str	r1, [sp, #36]
	str	r0, [sp, #32]
	movs	r0, #23
	str	r0, [sp, #4]
	ldr	r2, [sp, #4]
	add	r1, sp, #8
	movs	r0, #10
	strb	r0, [r1, r2]
	b	.LBB1_1
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	ldr	r2, [sp, #36]
	lsrs	r1, r0, #1
	orr.w	r1, r1, r2, lsl #31
	adds.w	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add.w	r3, r3, r12, lsr #2
	subs	r1, r1, r3
	and	r0, r0, #1
	orr.w	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	subs	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r1, [sp, #32]
	ldr	r0, [sp, #36]
	lsr.w	r1, r1, #1
	orr.w	r1, r1, r0, lsl #31
	adds.w	r3, r1, r0, lsr #1
	adc	r3, r3, #0
	umull	r12, lr, r3, r2
	bic	r12, lr, #3
	add.w	r12, r12, lr, lsr #2
	sub.w	r3, r3, r12
	subs	r3, r1, r3
	umull	r1, lr, r3, r2
	mov.w	r12, #-858993460
	mla	r3, r3, r12, lr
	lsr.w	r0, r0, #1
	sbc	r0, r0, #0
	mla	r0, r0, r2, r3
	str	r1, [sp, #32]
	str	r0, [sp, #36]
	b	.LBB1_2
.LBB1_2:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	orrs	r0, r1
	cmp	r0, #0
	bne	.LBB1_1
	b	.LBB1_3
.LBB1_3:
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r0, r1
	rsb.w	r1, r1, #24
	bl	print
	add	sp, #40
	pop	{r7, pc}
.Lfunc_end1:
	.size	print_num, .Lfunc_end1-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function bits64
	.type	bits64,%function
	.code	16                              @ @bits64
	.thumb_func
bits64:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, #16
	vstr	d0, [sp, #8]
	vldr	d16, [sp, #8]
	vstr	d16, [sp]
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	add	sp, #16
	bx	lr
.Lfunc_end2:
	.size	bits64, .Lfunc_end2-bits64
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function bits32
	.type	bits32,%function
	.code	16                              @ @bits32
	.thumb_func
bits32:
	.fnstart
@ %bb.0:
	.pad	#8
	sub	sp, #8
	vstr	s0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp]
	ldr	r0, [sp]
	movs	r1, #0
	add	sp, #8
	bx	lr
.Lfunc_end3:
	.size	bits32, .Lfunc_end3-bits32
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print
	.type	print,%function
	.code	16                              @ @print
	.thumb_func
print:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#8
	sub	sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movs	r0, #4
	movs	r1, #1
	bl	sys3
	add	sp, #8
	pop	{r7, pc}
.Lfunc_end4:
	.size	print, .Lfunc_end4-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sys3
	.type	sys3,%function
	.code	16                              @ @sys3
	.thumb_func
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#32
	sub	sp, #32
	str	r0, [sp, #28]
	str	r1, [sp, #24]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [sp, #28]
	str	r0, [sp, #12]
	ldr	r0, [sp, #24]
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
	add	sp, #32
	pop	{r7, pc}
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
