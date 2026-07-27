	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"maths.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#68
	sub	sp, sp, #68
	ldr	r0, .LCPI0_248
.LPC0_0:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_249
	mov	r4, #0
	ldr	r9, .LCPI0_250
	ldr	r5, .LCPI0_251
.LPC0_1:
	add	r8, pc, r8
.LPC0_2:
	add	r9, pc, r9
.LPC0_3:
	add	r5, pc, r5
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	sin
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_4
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_3:                                @   in Loop: Header=BB0_1 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_1
	b	.LBB0_5
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_3
.LBB0_5:
	ldr	r0, .LCPI0_252
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_253
	mov	r7, #0
	ldr	r5, .LCPI0_254
.LPC0_5:
	add	r4, pc, r4
.LPC0_6:
	add	r5, pc, r5
.LBB0_6:                                @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	sinf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_9
@ %bb.7:                                @   in Loop: Header=BB0_6 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_8:                                @   in Loop: Header=BB0_6 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_6
	b	.LBB0_10
.LBB0_9:                                @   in Loop: Header=BB0_6 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_8
.LBB0_10:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_255
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_256
	mov	r4, #0
	ldr	r5, .LCPI0_257
.LPC0_8:
	add	r9, pc, r9
.LPC0_9:
	add	r5, pc, r5
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	cos
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_14
@ %bb.12:                               @   in Loop: Header=BB0_11 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_13:                               @   in Loop: Header=BB0_11 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_11
	b	.LBB0_15
.LBB0_14:                               @   in Loop: Header=BB0_11 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_13
.LBB0_15:
	ldr	r0, .LCPI0_258
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_259
	mov	r7, #0
	ldr	r5, .LCPI0_260
.LPC0_11:
	add	r4, pc, r4
.LPC0_12:
	add	r5, pc, r5
.LBB0_16:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	cosf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_19
@ %bb.17:                               @   in Loop: Header=BB0_16 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_18:                               @   in Loop: Header=BB0_16 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_16
	b	.LBB0_20
.LBB0_19:                               @   in Loop: Header=BB0_16 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_18
.LBB0_20:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_261
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_262
	mov	r4, #0
	ldr	r5, .LCPI0_263
.LPC0_14:
	add	r9, pc, r9
.LPC0_15:
	add	r5, pc, r5
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	tan
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_24
@ %bb.22:                               @   in Loop: Header=BB0_21 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_23:                               @   in Loop: Header=BB0_21 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_21
	b	.LBB0_25
.LBB0_24:                               @   in Loop: Header=BB0_21 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_23
.LBB0_25:
	ldr	r0, .LCPI0_264
.LPC0_16:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_265
	mov	r7, #0
	ldr	r5, .LCPI0_266
.LPC0_17:
	add	r4, pc, r4
.LPC0_18:
	add	r5, pc, r5
.LBB0_26:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	tanf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_29
@ %bb.27:                               @   in Loop: Header=BB0_26 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_28:                               @   in Loop: Header=BB0_26 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_26
	b	.LBB0_30
.LBB0_29:                               @   in Loop: Header=BB0_26 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_28
.LBB0_30:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_267
.LPC0_19:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_268
	mov	r4, #0
	ldr	r5, .LCPI0_269
.LPC0_20:
	add	r9, pc, r9
.LPC0_21:
	add	r5, pc, r5
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	asin
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_34
@ %bb.32:                               @   in Loop: Header=BB0_31 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_33:                               @   in Loop: Header=BB0_31 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_31
	b	.LBB0_35
.LBB0_34:                               @   in Loop: Header=BB0_31 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_33
.LBB0_35:
	ldr	r0, .LCPI0_270
.LPC0_22:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_271
	mov	r7, #0
	ldr	r5, .LCPI0_272
.LPC0_23:
	add	r4, pc, r4
.LPC0_24:
	add	r5, pc, r5
.LBB0_36:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	asinf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_39
@ %bb.37:                               @   in Loop: Header=BB0_36 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_38:                               @   in Loop: Header=BB0_36 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_36
	b	.LBB0_40
.LBB0_39:                               @   in Loop: Header=BB0_36 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_38
.LBB0_40:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_273
.LPC0_25:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_274
	mov	r4, #0
	ldr	r5, .LCPI0_275
.LPC0_26:
	add	r9, pc, r9
.LPC0_27:
	add	r5, pc, r5
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	acos
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_44
@ %bb.42:                               @   in Loop: Header=BB0_41 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_43:                               @   in Loop: Header=BB0_41 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_41
	b	.LBB0_45
.LBB0_44:                               @   in Loop: Header=BB0_41 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_43
.LBB0_45:
	ldr	r0, .LCPI0_276
.LPC0_28:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_277
	mov	r7, #0
	ldr	r5, .LCPI0_278
.LPC0_29:
	add	r4, pc, r4
.LPC0_30:
	add	r5, pc, r5
.LBB0_46:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	acosf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_49
@ %bb.47:                               @   in Loop: Header=BB0_46 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_48:                               @   in Loop: Header=BB0_46 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_46
	b	.LBB0_50
.LBB0_49:                               @   in Loop: Header=BB0_46 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_48
.LBB0_50:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_279
.LPC0_31:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_280
	mov	r4, #0
	ldr	r5, .LCPI0_281
.LPC0_32:
	add	r9, pc, r9
.LPC0_33:
	add	r5, pc, r5
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	atan
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_54
@ %bb.52:                               @   in Loop: Header=BB0_51 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_53:                               @   in Loop: Header=BB0_51 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_51
	b	.LBB0_55
.LBB0_54:                               @   in Loop: Header=BB0_51 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_53
.LBB0_55:
	ldr	r0, .LCPI0_282
.LPC0_34:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_283
	mov	r7, #0
	ldr	r5, .LCPI0_284
.LPC0_35:
	add	r4, pc, r4
.LPC0_36:
	add	r5, pc, r5
.LBB0_56:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	atanf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_59
@ %bb.57:                               @   in Loop: Header=BB0_56 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_58:                               @   in Loop: Header=BB0_56 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_56
	b	.LBB0_60
.LBB0_59:                               @   in Loop: Header=BB0_56 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_58
.LBB0_60:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_285
.LPC0_37:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_286
	mov	r4, #0
	ldr	r5, .LCPI0_287
.LPC0_38:
	add	r9, pc, r9
.LPC0_39:
	add	r5, pc, r5
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	sinh
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_64
@ %bb.62:                               @   in Loop: Header=BB0_61 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_63:                               @   in Loop: Header=BB0_61 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_61
	b	.LBB0_65
.LBB0_64:                               @   in Loop: Header=BB0_61 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_63
.LBB0_65:
	ldr	r0, .LCPI0_288
.LPC0_40:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_289
	mov	r7, #0
	ldr	r5, .LCPI0_290
.LPC0_41:
	add	r4, pc, r4
.LPC0_42:
	add	r5, pc, r5
.LBB0_66:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	sinhf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_69
@ %bb.67:                               @   in Loop: Header=BB0_66 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_68:                               @   in Loop: Header=BB0_66 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_66
	b	.LBB0_70
.LBB0_69:                               @   in Loop: Header=BB0_66 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_68
.LBB0_70:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_291
.LPC0_43:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_292
	mov	r4, #0
	ldr	r5, .LCPI0_293
.LPC0_44:
	add	r9, pc, r9
.LPC0_45:
	add	r5, pc, r5
.LBB0_71:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	cosh
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_74
@ %bb.72:                               @   in Loop: Header=BB0_71 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_73:                               @   in Loop: Header=BB0_71 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_71
	b	.LBB0_75
.LBB0_74:                               @   in Loop: Header=BB0_71 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_73
.LBB0_75:
	ldr	r0, .LCPI0_294
.LPC0_46:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_295
	mov	r7, #0
	ldr	r5, .LCPI0_296
.LPC0_47:
	add	r4, pc, r4
.LPC0_48:
	add	r5, pc, r5
.LBB0_76:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	coshf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_79
@ %bb.77:                               @   in Loop: Header=BB0_76 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_78:                               @   in Loop: Header=BB0_76 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_76
	b	.LBB0_80
.LBB0_79:                               @   in Loop: Header=BB0_76 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_78
.LBB0_80:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_297
.LPC0_49:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_298
	mov	r4, #0
	ldr	r5, .LCPI0_299
.LPC0_50:
	add	r9, pc, r9
.LPC0_51:
	add	r5, pc, r5
.LBB0_81:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	tanh
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_84
@ %bb.82:                               @   in Loop: Header=BB0_81 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_83:                               @   in Loop: Header=BB0_81 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_81
	b	.LBB0_85
.LBB0_84:                               @   in Loop: Header=BB0_81 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_83
.LBB0_85:
	ldr	r0, .LCPI0_300
.LPC0_52:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_301
	mov	r7, #0
	ldr	r5, .LCPI0_302
.LPC0_53:
	add	r4, pc, r4
.LPC0_54:
	add	r5, pc, r5
.LBB0_86:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	tanhf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_89
@ %bb.87:                               @   in Loop: Header=BB0_86 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_88:                               @   in Loop: Header=BB0_86 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_86
	b	.LBB0_90
.LBB0_89:                               @   in Loop: Header=BB0_86 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_88
.LBB0_90:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_303
.LPC0_55:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_304
	mov	r4, #0
	ldr	r5, .LCPI0_305
.LPC0_56:
	add	r9, pc, r9
.LPC0_57:
	add	r5, pc, r5
.LBB0_91:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	asinh
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_94
@ %bb.92:                               @   in Loop: Header=BB0_91 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_93:                               @   in Loop: Header=BB0_91 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_91
	b	.LBB0_95
.LBB0_94:                               @   in Loop: Header=BB0_91 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_93
.LBB0_95:
	ldr	r0, .LCPI0_306
.LPC0_58:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_307
	mov	r7, #0
	ldr	r5, .LCPI0_308
.LPC0_59:
	add	r4, pc, r4
.LPC0_60:
	add	r5, pc, r5
.LBB0_96:                               @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	asinhf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_99
@ %bb.97:                               @   in Loop: Header=BB0_96 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_98:                               @   in Loop: Header=BB0_96 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_96
	b	.LBB0_100
.LBB0_99:                               @   in Loop: Header=BB0_96 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_98
.LBB0_100:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_309
.LPC0_61:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_310
	mov	r4, #0
	ldr	r5, .LCPI0_311
.LPC0_62:
	add	r9, pc, r9
.LPC0_63:
	add	r5, pc, r5
.LBB0_101:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	acosh
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_104
@ %bb.102:                              @   in Loop: Header=BB0_101 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_103:                              @   in Loop: Header=BB0_101 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_101
	b	.LBB0_105
.LBB0_104:                              @   in Loop: Header=BB0_101 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_103
.LBB0_105:
	ldr	r0, .LCPI0_312
.LPC0_64:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_313
	mov	r7, #0
	ldr	r5, .LCPI0_314
.LPC0_65:
	add	r4, pc, r4
.LPC0_66:
	add	r5, pc, r5
.LBB0_106:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	acoshf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_109
@ %bb.107:                              @   in Loop: Header=BB0_106 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_108:                              @   in Loop: Header=BB0_106 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_106
	b	.LBB0_110
.LBB0_109:                              @   in Loop: Header=BB0_106 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_108
.LBB0_110:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_315
.LPC0_67:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_316
	mov	r4, #0
	ldr	r5, .LCPI0_317
.LPC0_68:
	add	r9, pc, r9
.LPC0_69:
	add	r5, pc, r5
.LBB0_111:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	atanh
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_114
@ %bb.112:                              @   in Loop: Header=BB0_111 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_113:                              @   in Loop: Header=BB0_111 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_111
	b	.LBB0_115
.LBB0_114:                              @   in Loop: Header=BB0_111 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_113
.LBB0_115:
	ldr	r0, .LCPI0_318
.LPC0_70:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_319
	mov	r7, #0
	ldr	r5, .LCPI0_320
.LPC0_71:
	add	r4, pc, r4
.LPC0_72:
	add	r5, pc, r5
.LBB0_116:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	atanhf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_119
@ %bb.117:                              @   in Loop: Header=BB0_116 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_118:                              @   in Loop: Header=BB0_116 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_116
	b	.LBB0_120
.LBB0_119:                              @   in Loop: Header=BB0_116 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_118
.LBB0_120:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_321
.LPC0_73:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_322
	mov	r4, #0
	ldr	r5, .LCPI0_323
.LPC0_74:
	add	r9, pc, r9
.LPC0_75:
	add	r5, pc, r5
.LBB0_121:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	exp
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_124
@ %bb.122:                              @   in Loop: Header=BB0_121 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_123:                              @   in Loop: Header=BB0_121 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_121
	b	.LBB0_125
.LBB0_124:                              @   in Loop: Header=BB0_121 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_123
.LBB0_125:
	ldr	r0, .LCPI0_324
.LPC0_76:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_325
	mov	r7, #0
	ldr	r5, .LCPI0_326
.LPC0_77:
	add	r4, pc, r4
.LPC0_78:
	add	r5, pc, r5
.LBB0_126:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	expf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_129
@ %bb.127:                              @   in Loop: Header=BB0_126 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_128:                              @   in Loop: Header=BB0_126 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_126
	b	.LBB0_130
.LBB0_129:                              @   in Loop: Header=BB0_126 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_128
.LBB0_130:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_327
.LPC0_79:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_328
	mov	r4, #0
	ldr	r5, .LCPI0_329
.LPC0_80:
	add	r9, pc, r9
.LPC0_81:
	add	r5, pc, r5
.LBB0_131:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	exp2
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_134
@ %bb.132:                              @   in Loop: Header=BB0_131 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_133:                              @   in Loop: Header=BB0_131 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_131
	b	.LBB0_135
.LBB0_134:                              @   in Loop: Header=BB0_131 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_133
.LBB0_135:
	ldr	r0, .LCPI0_330
.LPC0_82:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_331
	mov	r7, #0
	ldr	r5, .LCPI0_332
.LPC0_83:
	add	r4, pc, r4
.LPC0_84:
	add	r5, pc, r5
.LBB0_136:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	exp2f
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_139
@ %bb.137:                              @   in Loop: Header=BB0_136 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_138:                              @   in Loop: Header=BB0_136 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_136
	b	.LBB0_140
.LBB0_139:                              @   in Loop: Header=BB0_136 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_138
.LBB0_140:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_333
.LPC0_85:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_334
	mov	r4, #0
	ldr	r5, .LCPI0_335
.LPC0_86:
	add	r9, pc, r9
.LPC0_87:
	add	r5, pc, r5
.LBB0_141:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	expm1
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_144
@ %bb.142:                              @   in Loop: Header=BB0_141 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_143:                              @   in Loop: Header=BB0_141 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_141
	b	.LBB0_145
.LBB0_144:                              @   in Loop: Header=BB0_141 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_143
.LBB0_145:
	ldr	r0, .LCPI0_336
.LPC0_88:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_337
	mov	r7, #0
	ldr	r5, .LCPI0_338
.LPC0_89:
	add	r4, pc, r4
.LPC0_90:
	add	r5, pc, r5
.LBB0_146:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	expm1f
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_149
@ %bb.147:                              @   in Loop: Header=BB0_146 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_148:                              @   in Loop: Header=BB0_146 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_146
	b	.LBB0_150
.LBB0_149:                              @   in Loop: Header=BB0_146 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_148
.LBB0_150:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_339
.LPC0_91:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_340
	mov	r4, #0
	ldr	r5, .LCPI0_341
.LPC0_92:
	add	r9, pc, r9
.LPC0_93:
	add	r5, pc, r5
.LBB0_151:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	log
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_154
@ %bb.152:                              @   in Loop: Header=BB0_151 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_153:                              @   in Loop: Header=BB0_151 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_151
	b	.LBB0_155
.LBB0_154:                              @   in Loop: Header=BB0_151 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_153
.LBB0_155:
	ldr	r0, .LCPI0_342
.LPC0_94:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_343
	mov	r7, #0
	ldr	r5, .LCPI0_344
.LPC0_95:
	add	r4, pc, r4
.LPC0_96:
	add	r5, pc, r5
.LBB0_156:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	logf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_159
@ %bb.157:                              @   in Loop: Header=BB0_156 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_158:                              @   in Loop: Header=BB0_156 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_156
	b	.LBB0_164
.LBB0_159:                              @   in Loop: Header=BB0_156 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_158
	.p2align	2
@ %bb.160:
.LCPI0_248:
	.long	.L.str-(.LPC0_0+8)
	.p2align	2
@ %bb.161:
.LCPI0_249:
	.long	values-(.LPC0_1+8)
	.p2align	2
@ %bb.162:
.LCPI0_250:
	.long	.L.str.45-(.LPC0_2+8)
	.p2align	2
@ %bb.163:
.LCPI0_251:
	.long	.L.str.46-(.LPC0_3+8)
	.p2align	2
.LBB0_164:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_345
.LPC0_97:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_346
	mov	r4, #0
	ldr	r5, .LCPI0_347
.LPC0_98:
	add	r9, pc, r9
.LPC0_99:
	add	r5, pc, r5
.LBB0_165:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	log2
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_168
@ %bb.166:                              @   in Loop: Header=BB0_165 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_167:                              @   in Loop: Header=BB0_165 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_165
	b	.LBB0_172
.LBB0_168:                              @   in Loop: Header=BB0_165 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_167
	.p2align	2
@ %bb.169:
.LCPI0_252:
	.long	.L.str.1-(.LPC0_4+8)
	.p2align	2
@ %bb.170:
.LCPI0_253:
	.long	.L.str.45-(.LPC0_5+8)
	.p2align	2
@ %bb.171:
.LCPI0_254:
	.long	.L.str.47-(.LPC0_6+8)
	.p2align	2
.LBB0_172:
	ldr	r0, .LCPI0_348
.LPC0_100:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_349
	mov	r7, #0
	ldr	r5, .LCPI0_350
.LPC0_101:
	add	r4, pc, r4
.LPC0_102:
	add	r5, pc, r5
.LBB0_173:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	log2f
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_176
@ %bb.174:                              @   in Loop: Header=BB0_173 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_175:                              @   in Loop: Header=BB0_173 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_173
	b	.LBB0_180
.LBB0_176:                              @   in Loop: Header=BB0_173 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_175
	.p2align	2
@ %bb.177:
.LCPI0_255:
	.long	.L.str.3-(.LPC0_7+8)
	.p2align	2
@ %bb.178:
.LCPI0_256:
	.long	.L.str.45-(.LPC0_8+8)
	.p2align	2
@ %bb.179:
.LCPI0_257:
	.long	.L.str.46-(.LPC0_9+8)
	.p2align	2
.LBB0_180:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_351
.LPC0_103:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_352
	mov	r4, #0
	ldr	r5, .LCPI0_353
.LPC0_104:
	add	r9, pc, r9
.LPC0_105:
	add	r5, pc, r5
.LBB0_181:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	log10
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_184
@ %bb.182:                              @   in Loop: Header=BB0_181 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_183:                              @   in Loop: Header=BB0_181 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_181
	b	.LBB0_188
.LBB0_184:                              @   in Loop: Header=BB0_181 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_183
	.p2align	2
@ %bb.185:
.LCPI0_258:
	.long	.L.str.1-(.LPC0_10+8)
	.p2align	2
@ %bb.186:
.LCPI0_259:
	.long	.L.str.45-(.LPC0_11+8)
	.p2align	2
@ %bb.187:
.LCPI0_260:
	.long	.L.str.47-(.LPC0_12+8)
	.p2align	2
.LBB0_188:
	ldr	r0, .LCPI0_354
.LPC0_106:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_355
	mov	r7, #0
	ldr	r5, .LCPI0_356
.LPC0_107:
	add	r4, pc, r4
.LPC0_108:
	add	r5, pc, r5
.LBB0_189:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	log10f
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_192
@ %bb.190:                              @   in Loop: Header=BB0_189 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_191:                              @   in Loop: Header=BB0_189 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_189
	b	.LBB0_196
.LBB0_192:                              @   in Loop: Header=BB0_189 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_191
	.p2align	2
@ %bb.193:
.LCPI0_261:
	.long	.L.str.4-(.LPC0_13+8)
	.p2align	2
@ %bb.194:
.LCPI0_262:
	.long	.L.str.45-(.LPC0_14+8)
	.p2align	2
@ %bb.195:
.LCPI0_263:
	.long	.L.str.46-(.LPC0_15+8)
	.p2align	2
.LBB0_196:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_357
.LPC0_109:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_358
	mov	r4, #0
	ldr	r5, .LCPI0_359
.LPC0_110:
	add	r9, pc, r9
.LPC0_111:
	add	r5, pc, r5
.LBB0_197:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	log1p
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_200
@ %bb.198:                              @   in Loop: Header=BB0_197 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_199:                              @   in Loop: Header=BB0_197 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_197
	b	.LBB0_204
.LBB0_200:                              @   in Loop: Header=BB0_197 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_199
	.p2align	2
@ %bb.201:
.LCPI0_264:
	.long	.L.str.1-(.LPC0_16+8)
	.p2align	2
@ %bb.202:
.LCPI0_265:
	.long	.L.str.45-(.LPC0_17+8)
	.p2align	2
@ %bb.203:
.LCPI0_266:
	.long	.L.str.47-(.LPC0_18+8)
	.p2align	2
.LBB0_204:
	ldr	r0, .LCPI0_360
.LPC0_112:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_361
	mov	r7, #0
	ldr	r5, .LCPI0_362
.LPC0_113:
	add	r4, pc, r4
.LPC0_114:
	add	r5, pc, r5
.LBB0_205:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	log1pf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_208
@ %bb.206:                              @   in Loop: Header=BB0_205 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_207:                              @   in Loop: Header=BB0_205 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_205
	b	.LBB0_213
.LBB0_208:                              @   in Loop: Header=BB0_205 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_207
	.p2align	2
@ %bb.209:
.LCPI0_267:
	.long	.L.str.5-(.LPC0_19+8)
	.p2align	2
@ %bb.210:
.LCPI0_268:
	.long	.L.str.45-(.LPC0_20+8)
	.p2align	2
@ %bb.211:
.LCPI0_269:
	.long	.L.str.46-(.LPC0_21+8)
	.p2align	2
@ %bb.212:
.LCPI0_270:
	.long	.L.str.1-(.LPC0_22+8)
	.p2align	2
.LBB0_213:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_363
.LPC0_115:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_364
	mov	r4, #0
	ldr	r5, .LCPI0_365
.LPC0_116:
	add	r9, pc, r9
.LPC0_117:
	add	r5, pc, r5
.LBB0_214:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	cbrt
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_219
@ %bb.215:                              @   in Loop: Header=BB0_214 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_216:                              @   in Loop: Header=BB0_214 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_214
	b	.LBB0_222
	.p2align	2
@ %bb.217:
.LCPI0_271:
	.long	.L.str.45-(.LPC0_23+8)
	.p2align	2
@ %bb.218:
.LCPI0_272:
	.long	.L.str.47-(.LPC0_24+8)
	.p2align	2
.LBB0_219:                              @   in Loop: Header=BB0_214 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_216
	.p2align	2
@ %bb.220:
.LCPI0_273:
	.long	.L.str.6-(.LPC0_25+8)
	.p2align	2
@ %bb.221:
.LCPI0_274:
	.long	.L.str.45-(.LPC0_26+8)
	.p2align	2
.LBB0_222:
	ldr	r0, .LCPI0_366
.LPC0_118:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_367
	mov	r7, #0
	ldr	r5, .LCPI0_368
.LPC0_119:
	add	r4, pc, r4
.LPC0_120:
	add	r5, pc, r5
.LBB0_223:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	cbrtf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_227
@ %bb.224:                              @   in Loop: Header=BB0_223 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_225:                              @   in Loop: Header=BB0_223 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_223
	b	.LBB0_231
	.p2align	2
@ %bb.226:
.LCPI0_275:
	.long	.L.str.46-(.LPC0_27+8)
	.p2align	2
.LBB0_227:                              @   in Loop: Header=BB0_223 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_225
	.p2align	2
@ %bb.228:
.LCPI0_276:
	.long	.L.str.1-(.LPC0_28+8)
	.p2align	2
@ %bb.229:
.LCPI0_277:
	.long	.L.str.45-(.LPC0_29+8)
	.p2align	2
@ %bb.230:
.LCPI0_278:
	.long	.L.str.47-(.LPC0_30+8)
	.p2align	2
.LBB0_231:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_369
.LPC0_121:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_370
	mov	r4, #0
	ldr	r5, .LCPI0_371
.LPC0_122:
	add	r9, pc, r9
.LPC0_123:
	add	r5, pc, r5
.LBB0_232:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	sqrt
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_235
@ %bb.233:                              @   in Loop: Header=BB0_232 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_234:                              @   in Loop: Header=BB0_232 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_232
	b	.LBB0_239
.LBB0_235:                              @   in Loop: Header=BB0_232 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_234
	.p2align	2
@ %bb.236:
.LCPI0_279:
	.long	.L.str.7-(.LPC0_31+8)
	.p2align	2
@ %bb.237:
.LCPI0_280:
	.long	.L.str.45-(.LPC0_32+8)
	.p2align	2
@ %bb.238:
.LCPI0_281:
	.long	.L.str.46-(.LPC0_33+8)
	.p2align	2
.LBB0_239:
	ldr	r0, .LCPI0_372
.LPC0_124:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_373
	mov	r7, #0
	ldr	r5, .LCPI0_374
.LPC0_125:
	add	r4, pc, r4
.LPC0_126:
	add	r5, pc, r5
.LBB0_240:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	sqrtf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_243
@ %bb.241:                              @   in Loop: Header=BB0_240 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_242:                              @   in Loop: Header=BB0_240 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_240
	b	.LBB0_248
.LBB0_243:                              @   in Loop: Header=BB0_240 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_242
	.p2align	2
@ %bb.244:
.LCPI0_282:
	.long	.L.str.1-(.LPC0_34+8)
	.p2align	2
@ %bb.245:
.LCPI0_283:
	.long	.L.str.45-(.LPC0_35+8)
	.p2align	2
@ %bb.246:
.LCPI0_284:
	.long	.L.str.47-(.LPC0_36+8)
	.p2align	2
@ %bb.247:
.LCPI0_285:
	.long	.L.str.8-(.LPC0_37+8)
	.p2align	2
.LBB0_248:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_375
.LPC0_127:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_376
	mov	r5, #0
.LPC0_128:
	add	r4, pc, r4
.LBB0_249:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r8
	ldr	r2, [r0, r5]!
	ldr	r0, [r0, #4]
	bic	r3, r0, #-2147483648
	mov	r0, r4
	bl	printf
	add	r5, r5, #8
	cmp	r5, #136
	bne	.LBB0_249
@ %bb.250:
	ldr	r4, .LCPI0_377
.LPC0_129:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	ldr	r0, .LCPI0_378
.LPC0_130:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI0_379
	mov	r7, #0
.LPC0_131:
	add	r5, pc, r5
.LBB0_251:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_256
@ %bb.252:                              @   in Loop: Header=BB0_251 Depth=1
	bic	r0, r6, #-2147483648
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_253:                              @   in Loop: Header=BB0_251 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_251
	b	.LBB0_260
	.p2align	2
@ %bb.254:
.LCPI0_286:
	.long	.L.str.45-(.LPC0_38+8)
	.p2align	2
@ %bb.255:
.LCPI0_287:
	.long	.L.str.46-(.LPC0_39+8)
	.p2align	2
.LBB0_256:                              @   in Loop: Header=BB0_251 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_253
	.p2align	2
@ %bb.257:
.LCPI0_288:
	.long	.L.str.1-(.LPC0_40+8)
	.p2align	2
@ %bb.258:
.LCPI0_289:
	.long	.L.str.45-(.LPC0_41+8)
	.p2align	2
@ %bb.259:
.LCPI0_290:
	.long	.L.str.47-(.LPC0_42+8)
	.p2align	2
.LBB0_260:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_380
.LPC0_132:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_381
	mov	r4, #0
	ldr	r5, .LCPI0_382
.LPC0_133:
	add	r9, pc, r9
.LPC0_134:
	add	r5, pc, r5
.LBB0_261:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	floor
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_264
@ %bb.262:                              @   in Loop: Header=BB0_261 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_263:                              @   in Loop: Header=BB0_261 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_261
	b	.LBB0_268
.LBB0_264:                              @   in Loop: Header=BB0_261 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_263
	.p2align	2
@ %bb.265:
.LCPI0_291:
	.long	.L.str.9-(.LPC0_43+8)
	.p2align	2
@ %bb.266:
.LCPI0_292:
	.long	.L.str.45-(.LPC0_44+8)
	.p2align	2
@ %bb.267:
.LCPI0_293:
	.long	.L.str.46-(.LPC0_45+8)
	.p2align	2
.LBB0_268:
	ldr	r0, .LCPI0_383
.LPC0_135:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_384
	mov	r7, #0
	ldr	r5, .LCPI0_385
.LPC0_136:
	add	r4, pc, r4
.LPC0_137:
	add	r5, pc, r5
.LBB0_269:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	floorf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_272
@ %bb.270:                              @   in Loop: Header=BB0_269 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_271:                              @   in Loop: Header=BB0_269 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_269
	b	.LBB0_276
.LBB0_272:                              @   in Loop: Header=BB0_269 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_271
	.p2align	2
@ %bb.273:
.LCPI0_294:
	.long	.L.str.1-(.LPC0_46+8)
	.p2align	2
@ %bb.274:
.LCPI0_295:
	.long	.L.str.45-(.LPC0_47+8)
	.p2align	2
@ %bb.275:
.LCPI0_296:
	.long	.L.str.47-(.LPC0_48+8)
	.p2align	2
.LBB0_276:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_386
.LPC0_138:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_387
	mov	r4, #0
	ldr	r5, .LCPI0_388
.LPC0_139:
	add	r9, pc, r9
.LPC0_140:
	add	r5, pc, r5
.LBB0_277:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	ceil
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_280
@ %bb.278:                              @   in Loop: Header=BB0_277 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_279:                              @   in Loop: Header=BB0_277 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_277
	b	.LBB0_284
.LBB0_280:                              @   in Loop: Header=BB0_277 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_279
	.p2align	2
@ %bb.281:
.LCPI0_297:
	.long	.L.str.10-(.LPC0_49+8)
	.p2align	2
@ %bb.282:
.LCPI0_298:
	.long	.L.str.45-(.LPC0_50+8)
	.p2align	2
@ %bb.283:
.LCPI0_299:
	.long	.L.str.46-(.LPC0_51+8)
	.p2align	2
.LBB0_284:
	ldr	r0, .LCPI0_389
.LPC0_141:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_390
	mov	r7, #0
	ldr	r5, .LCPI0_391
.LPC0_142:
	add	r4, pc, r4
.LPC0_143:
	add	r5, pc, r5
.LBB0_285:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	ceilf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_288
@ %bb.286:                              @   in Loop: Header=BB0_285 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_287:                              @   in Loop: Header=BB0_285 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_285
	b	.LBB0_292
.LBB0_288:                              @   in Loop: Header=BB0_285 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_287
	.p2align	2
@ %bb.289:
.LCPI0_300:
	.long	.L.str.1-(.LPC0_52+8)
	.p2align	2
@ %bb.290:
.LCPI0_301:
	.long	.L.str.45-(.LPC0_53+8)
	.p2align	2
@ %bb.291:
.LCPI0_302:
	.long	.L.str.47-(.LPC0_54+8)
	.p2align	2
.LBB0_292:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_392
.LPC0_144:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_393
	mov	r4, #0
	ldr	r5, .LCPI0_394
.LPC0_145:
	add	r9, pc, r9
.LPC0_146:
	add	r5, pc, r5
.LBB0_293:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	trunc
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_296
@ %bb.294:                              @   in Loop: Header=BB0_293 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_295:                              @   in Loop: Header=BB0_293 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_293
	b	.LBB0_300
.LBB0_296:                              @   in Loop: Header=BB0_293 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_295
	.p2align	2
@ %bb.297:
.LCPI0_303:
	.long	.L.str.11-(.LPC0_55+8)
	.p2align	2
@ %bb.298:
.LCPI0_304:
	.long	.L.str.45-(.LPC0_56+8)
	.p2align	2
@ %bb.299:
.LCPI0_305:
	.long	.L.str.46-(.LPC0_57+8)
	.p2align	2
.LBB0_300:
	ldr	r0, .LCPI0_395
.LPC0_147:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_396
	mov	r7, #0
	ldr	r5, .LCPI0_397
.LPC0_148:
	add	r4, pc, r4
.LPC0_149:
	add	r5, pc, r5
.LBB0_301:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	truncf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_304
@ %bb.302:                              @   in Loop: Header=BB0_301 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_303:                              @   in Loop: Header=BB0_301 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_301
	b	.LBB0_308
.LBB0_304:                              @   in Loop: Header=BB0_301 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_303
	.p2align	2
@ %bb.305:
.LCPI0_306:
	.long	.L.str.1-(.LPC0_58+8)
	.p2align	2
@ %bb.306:
.LCPI0_307:
	.long	.L.str.45-(.LPC0_59+8)
	.p2align	2
@ %bb.307:
.LCPI0_308:
	.long	.L.str.47-(.LPC0_60+8)
	.p2align	2
.LBB0_308:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_398
.LPC0_150:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_399
	mov	r4, #0
	ldr	r5, .LCPI0_400
.LPC0_151:
	add	r9, pc, r9
.LPC0_152:
	add	r5, pc, r5
.LBB0_309:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	round
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_312
@ %bb.310:                              @   in Loop: Header=BB0_309 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_311:                              @   in Loop: Header=BB0_309 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_309
	b	.LBB0_316
.LBB0_312:                              @   in Loop: Header=BB0_309 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_311
	.p2align	2
@ %bb.313:
.LCPI0_309:
	.long	.L.str.12-(.LPC0_61+8)
	.p2align	2
@ %bb.314:
.LCPI0_310:
	.long	.L.str.45-(.LPC0_62+8)
	.p2align	2
@ %bb.315:
.LCPI0_311:
	.long	.L.str.46-(.LPC0_63+8)
	.p2align	2
.LBB0_316:
	ldr	r0, .LCPI0_401
.LPC0_153:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_402
	mov	r7, #0
	ldr	r5, .LCPI0_403
.LPC0_154:
	add	r4, pc, r4
.LPC0_155:
	add	r5, pc, r5
.LBB0_317:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	roundf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_321
@ %bb.318:                              @   in Loop: Header=BB0_317 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_319:                              @   in Loop: Header=BB0_317 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_317
	b	.LBB0_324
	.p2align	2
@ %bb.320:
.LCPI0_312:
	.long	.L.str.1-(.LPC0_64+8)
	.p2align	2
.LBB0_321:                              @   in Loop: Header=BB0_317 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_319
	.p2align	2
@ %bb.322:
.LCPI0_313:
	.long	.L.str.45-(.LPC0_65+8)
	.p2align	2
@ %bb.323:
.LCPI0_314:
	.long	.L.str.47-(.LPC0_66+8)
	.p2align	2
.LBB0_324:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_404
.LPC0_156:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_405
	mov	r4, #0
	ldr	r5, .LCPI0_406
.LPC0_157:
	add	r9, pc, r9
.LPC0_158:
	add	r5, pc, r5
.LBB0_325:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	rint
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_330
@ %bb.326:                              @   in Loop: Header=BB0_325 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_327:                              @   in Loop: Header=BB0_325 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_325
	b	.LBB0_335
	.p2align	2
@ %bb.328:
.LCPI0_315:
	.long	.L.str.13-(.LPC0_67+8)
	.p2align	2
@ %bb.329:
.LCPI0_316:
	.long	.L.str.45-(.LPC0_68+8)
	.p2align	2
.LBB0_330:                              @   in Loop: Header=BB0_325 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_327
	.p2align	2
@ %bb.331:
.LCPI0_317:
	.long	.L.str.46-(.LPC0_69+8)
	.p2align	2
@ %bb.332:
.LCPI0_318:
	.long	.L.str.1-(.LPC0_70+8)
	.p2align	2
@ %bb.333:
.LCPI0_319:
	.long	.L.str.45-(.LPC0_71+8)
	.p2align	2
@ %bb.334:
.LCPI0_320:
	.long	.L.str.47-(.LPC0_72+8)
	.p2align	2
.LBB0_335:
	ldr	r0, .LCPI0_407
.LPC0_159:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_408
	mov	r7, #0
	ldr	r5, .LCPI0_409
.LPC0_160:
	add	r4, pc, r4
.LPC0_161:
	add	r5, pc, r5
.LBB0_336:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	rintf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_339
@ %bb.337:                              @   in Loop: Header=BB0_336 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_338:                              @   in Loop: Header=BB0_336 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_336
	b	.LBB0_343
.LBB0_339:                              @   in Loop: Header=BB0_336 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_338
	.p2align	2
@ %bb.340:
.LCPI0_321:
	.long	.L.str.14-(.LPC0_73+8)
	.p2align	2
@ %bb.341:
.LCPI0_322:
	.long	.L.str.45-(.LPC0_74+8)
	.p2align	2
@ %bb.342:
.LCPI0_323:
	.long	.L.str.46-(.LPC0_75+8)
	.p2align	2
.LBB0_343:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_410
.LPC0_162:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_411
	mov	r4, #0
	ldr	r5, .LCPI0_412
.LPC0_163:
	add	r9, pc, r9
.LPC0_164:
	add	r5, pc, r5
.LBB0_344:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	nearbyint
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_347
@ %bb.345:                              @   in Loop: Header=BB0_344 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_346:                              @   in Loop: Header=BB0_344 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_344
	b	.LBB0_351
.LBB0_347:                              @   in Loop: Header=BB0_344 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_346
	.p2align	2
@ %bb.348:
.LCPI0_324:
	.long	.L.str.1-(.LPC0_76+8)
	.p2align	2
@ %bb.349:
.LCPI0_325:
	.long	.L.str.45-(.LPC0_77+8)
	.p2align	2
@ %bb.350:
.LCPI0_326:
	.long	.L.str.47-(.LPC0_78+8)
	.p2align	2
.LBB0_351:
	ldr	r0, .LCPI0_413
.LPC0_165:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_414
	mov	r7, #0
	ldr	r5, .LCPI0_415
.LPC0_166:
	add	r4, pc, r4
.LPC0_167:
	add	r5, pc, r5
.LBB0_352:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	nearbyintf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_355
@ %bb.353:                              @   in Loop: Header=BB0_352 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_354:                              @   in Loop: Header=BB0_352 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_352
	b	.LBB0_359
.LBB0_355:                              @   in Loop: Header=BB0_352 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_354
	.p2align	2
@ %bb.356:
.LCPI0_327:
	.long	.L.str.15-(.LPC0_79+8)
	.p2align	2
@ %bb.357:
.LCPI0_328:
	.long	.L.str.45-(.LPC0_80+8)
	.p2align	2
@ %bb.358:
.LCPI0_329:
	.long	.L.str.46-(.LPC0_81+8)
	.p2align	2
.LBB0_359:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_416
.LPC0_168:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_417
	mov	r4, #0
	ldr	r5, .LCPI0_418
.LPC0_169:
	add	r9, pc, r9
.LPC0_170:
	add	r5, pc, r5
.LBB0_360:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r4]!
	ldr	r1, [r1, #4]
	bl	logb
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_363
@ %bb.361:                              @   in Loop: Header=BB0_360 Depth=1
	mov	r0, r5
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_362:                              @   in Loop: Header=BB0_360 Depth=1
	add	r4, r4, #8
	cmp	r4, #144
	bne	.LBB0_360
	b	.LBB0_367
.LBB0_363:                              @   in Loop: Header=BB0_360 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_362
	.p2align	2
@ %bb.364:
.LCPI0_330:
	.long	.L.str.1-(.LPC0_82+8)
	.p2align	2
@ %bb.365:
.LCPI0_331:
	.long	.L.str.45-(.LPC0_83+8)
	.p2align	2
@ %bb.366:
.LCPI0_332:
	.long	.L.str.47-(.LPC0_84+8)
	.p2align	2
.LBB0_367:
	ldr	r0, .LCPI0_419
.LPC0_171:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_420
	mov	r7, #0
	ldr	r5, .LCPI0_421
.LPC0_172:
	add	r4, pc, r4
.LPC0_173:
	add	r5, pc, r5
.LBB0_368:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r8
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	bl	logbf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_371
@ %bb.369:                              @   in Loop: Header=BB0_368 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_370:                              @   in Loop: Header=BB0_368 Depth=1
	add	r7, r7, #8
	cmp	r7, #72
	bne	.LBB0_368
	b	.LBB0_377
.LBB0_371:                              @   in Loop: Header=BB0_368 Depth=1
	mov	r0, r4
	bl	printf
	b	.LBB0_370
	.p2align	2
@ %bb.372:
.LCPI0_333:
	.long	.L.str.16-(.LPC0_85+8)
	.p2align	2
@ %bb.373:
.LCPI0_334:
	.long	.L.str.45-(.LPC0_86+8)
	.p2align	2
@ %bb.374:
.LCPI0_335:
	.long	.L.str.46-(.LPC0_87+8)
	.p2align	2
@ %bb.375:
.LCPI0_336:
	.long	.L.str.1-(.LPC0_88+8)
	.p2align	2
@ %bb.376:
.LCPI0_337:
	.long	.L.str.45-(.LPC0_89+8)
	.p2align	2
.LBB0_377:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_422
.LPC0_174:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_423
	mov	r4, #0
	ldr	r11, .LCPI0_176
	mov	r10, #57
.LPC0_175:
	add	r9, pc, r9
	mov	r5, r8
.LPC0_176:
	add	r11, pc, r11
.LBB0_378:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r4, r4, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r8
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r5]
	bl	pow
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_382
@ %bb.379:                              @   in Loop: Header=BB0_378 Depth=1
	mov	r0, r11
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_380:                              @   in Loop: Header=BB0_378 Depth=1
	add	r4, r4, #1
	add	r5, r5, #8
	cmp	r4, #18
	bne	.LBB0_378
	b	.LBB0_386
	.p2align	2
@ %bb.381:
.LCPI0_338:
	.long	.L.str.47-(.LPC0_90+8)
	.p2align	2
.LBB0_382:                              @   in Loop: Header=BB0_378 Depth=1
	mov	r0, r9
	bl	printf
	b	.LBB0_380
	.p2align	2
@ %bb.383:
.LCPI0_339:
	.long	.L.str.17-(.LPC0_91+8)
	.p2align	2
@ %bb.384:
.LCPI0_340:
	.long	.L.str.45-(.LPC0_92+8)
	.p2align	2
@ %bb.385:
.LCPI0_341:
	.long	.L.str.46-(.LPC0_93+8)
	.p2align	2
.LBB0_386:
	ldr	r0, .LCPI0_177
.LPC0_177:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_178
	mov	r5, #16
	ldr	r8, .LCPI0_179
	ldr	r9, .LCPI0_180
.LPC0_178:
	add	r11, pc, r11
	add	r7, r11, #56
.LPC0_179:
	add	r8, pc, r8
.LPC0_180:
	add	r9, pc, r9
.LBB0_387:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r11
	ldr	r0, [r1, r5]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r7]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	powf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_390
@ %bb.388:                              @   in Loop: Header=BB0_387 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r9
	mov	r3, r1
	bl	printf
.LBB0_389:                              @   in Loop: Header=BB0_387 Depth=1
	add	r5, r5, #8
	sub	r7, r7, #8
	cmp	r5, #64
	bne	.LBB0_387
	b	.LBB0_394
.LBB0_390:                              @   in Loop: Header=BB0_387 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_389
	.p2align	2
@ %bb.391:
.LCPI0_342:
	.long	.L.str.1-(.LPC0_94+8)
	.p2align	2
@ %bb.392:
.LCPI0_343:
	.long	.L.str.45-(.LPC0_95+8)
	.p2align	2
@ %bb.393:
.LCPI0_344:
	.long	.L.str.47-(.LPC0_96+8)
	.p2align	2
.LBB0_394:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_181
.LPC0_181:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_182
	mov	r5, #0
	ldr	r9, .LCPI0_183
	mov	r10, #57
.LPC0_182:
	add	r8, pc, r8
	mov	r4, r11
.LPC0_183:
	add	r9, pc, r9
.LBB0_395:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	bl	atan2
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_398
@ %bb.396:                              @   in Loop: Header=BB0_395 Depth=1
	mov	r0, r9
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_397:                              @   in Loop: Header=BB0_395 Depth=1
	add	r5, r5, #1
	add	r4, r4, #8
	cmp	r5, #18
	bne	.LBB0_395
	b	.LBB0_405
.LBB0_398:                              @   in Loop: Header=BB0_395 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_397
	.p2align	2
@ %bb.399:
.LCPI0_345:
	.long	.L.str.18-(.LPC0_97+8)
	.p2align	2
@ %bb.400:
.LCPI0_346:
	.long	.L.str.45-(.LPC0_98+8)
	.p2align	2
@ %bb.401:
.LCPI0_347:
	.long	.L.str.46-(.LPC0_99+8)
	.p2align	2
@ %bb.402:
.LCPI0_348:
	.long	.L.str.1-(.LPC0_100+8)
	.p2align	2
@ %bb.403:
.LCPI0_349:
	.long	.L.str.45-(.LPC0_101+8)
	.p2align	2
@ %bb.404:
.LCPI0_350:
	.long	.L.str.47-(.LPC0_102+8)
	.p2align	2
.LBB0_405:
	ldr	r0, .LCPI0_184
.LPC0_184:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_185
	mov	r5, #16
	ldr	r8, .LCPI0_186
	ldr	r9, .LCPI0_187
.LPC0_185:
	add	r11, pc, r11
	add	r7, r11, #56
.LPC0_186:
	add	r8, pc, r8
.LPC0_187:
	add	r9, pc, r9
.LBB0_406:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r11
	ldr	r0, [r1, r5]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r7]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	atan2f
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_409
@ %bb.407:                              @   in Loop: Header=BB0_406 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r9
	mov	r3, r1
	bl	printf
.LBB0_408:                              @   in Loop: Header=BB0_406 Depth=1
	add	r5, r5, #8
	sub	r7, r7, #8
	cmp	r5, #64
	bne	.LBB0_406
	b	.LBB0_413
.LBB0_409:                              @   in Loop: Header=BB0_406 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_408
	.p2align	2
@ %bb.410:
.LCPI0_351:
	.long	.L.str.19-(.LPC0_103+8)
	.p2align	2
@ %bb.411:
.LCPI0_352:
	.long	.L.str.45-(.LPC0_104+8)
	.p2align	2
@ %bb.412:
.LCPI0_353:
	.long	.L.str.46-(.LPC0_105+8)
	.p2align	2
.LBB0_413:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_188
.LPC0_188:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_189
	mov	r5, #0
	ldr	r9, .LCPI0_190
	mov	r10, #57
.LPC0_189:
	add	r8, pc, r8
	mov	r4, r11
.LPC0_190:
	add	r9, pc, r9
.LBB0_414:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	bl	hypot
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_417
@ %bb.415:                              @   in Loop: Header=BB0_414 Depth=1
	mov	r0, r9
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_416:                              @   in Loop: Header=BB0_414 Depth=1
	add	r5, r5, #1
	add	r4, r4, #8
	cmp	r5, #18
	bne	.LBB0_414
	b	.LBB0_421
.LBB0_417:                              @   in Loop: Header=BB0_414 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_416
	.p2align	2
@ %bb.418:
.LCPI0_354:
	.long	.L.str.1-(.LPC0_106+8)
	.p2align	2
@ %bb.419:
.LCPI0_355:
	.long	.L.str.45-(.LPC0_107+8)
	.p2align	2
@ %bb.420:
.LCPI0_356:
	.long	.L.str.47-(.LPC0_108+8)
	.p2align	2
.LBB0_421:
	ldr	r0, .LCPI0_191
.LPC0_191:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_192
	mov	r5, #16
	ldr	r8, .LCPI0_193
	ldr	r9, .LCPI0_194
.LPC0_192:
	add	r11, pc, r11
	add	r7, r11, #56
.LPC0_193:
	add	r8, pc, r8
.LPC0_194:
	add	r9, pc, r9
.LBB0_422:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r11
	ldr	r0, [r1, r5]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r7]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	hypotf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_425
@ %bb.423:                              @   in Loop: Header=BB0_422 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r9
	mov	r3, r1
	bl	printf
.LBB0_424:                              @   in Loop: Header=BB0_422 Depth=1
	add	r5, r5, #8
	sub	r7, r7, #8
	cmp	r5, #64
	bne	.LBB0_422
	b	.LBB0_432
.LBB0_425:                              @   in Loop: Header=BB0_422 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_424
	.p2align	2
@ %bb.426:
.LCPI0_357:
	.long	.L.str.20-(.LPC0_109+8)
	.p2align	2
@ %bb.427:
.LCPI0_358:
	.long	.L.str.45-(.LPC0_110+8)
	.p2align	2
@ %bb.428:
.LCPI0_359:
	.long	.L.str.46-(.LPC0_111+8)
	.p2align	2
@ %bb.429:
.LCPI0_360:
	.long	.L.str.1-(.LPC0_112+8)
	.p2align	2
@ %bb.430:
.LCPI0_361:
	.long	.L.str.45-(.LPC0_113+8)
	.p2align	2
@ %bb.431:
.LCPI0_362:
	.long	.L.str.47-(.LPC0_114+8)
	.p2align	2
.LBB0_432:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_195
.LPC0_195:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_196
	mov	r5, #0
	ldr	r9, .LCPI0_197
	mov	r10, #57
.LPC0_196:
	add	r8, pc, r8
	mov	r4, r11
.LPC0_197:
	add	r9, pc, r9
.LBB0_433:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	bl	fmod
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_436
@ %bb.434:                              @   in Loop: Header=BB0_433 Depth=1
	mov	r0, r9
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_435:                              @   in Loop: Header=BB0_433 Depth=1
	add	r5, r5, #1
	add	r4, r4, #8
	cmp	r5, #18
	bne	.LBB0_433
	b	.LBB0_440
.LBB0_436:                              @   in Loop: Header=BB0_433 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_435
	.p2align	2
@ %bb.437:
.LCPI0_363:
	.long	.L.str.21-(.LPC0_115+8)
	.p2align	2
@ %bb.438:
.LCPI0_364:
	.long	.L.str.45-(.LPC0_116+8)
	.p2align	2
@ %bb.439:
.LCPI0_365:
	.long	.L.str.46-(.LPC0_117+8)
	.p2align	2
.LBB0_440:
	ldr	r0, .LCPI0_198
.LPC0_198:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_199
	mov	r5, #16
	ldr	r8, .LCPI0_200
	ldr	r9, .LCPI0_201
.LPC0_199:
	add	r11, pc, r11
	add	r7, r11, #56
.LPC0_200:
	add	r8, pc, r8
.LPC0_201:
	add	r9, pc, r9
.LBB0_441:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r11
	ldr	r0, [r1, r5]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r7]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	fmodf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_444
@ %bb.442:                              @   in Loop: Header=BB0_441 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r9
	mov	r3, r1
	bl	printf
.LBB0_443:                              @   in Loop: Header=BB0_441 Depth=1
	add	r5, r5, #8
	sub	r7, r7, #8
	cmp	r5, #64
	bne	.LBB0_441
	b	.LBB0_448
.LBB0_444:                              @   in Loop: Header=BB0_441 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_443
	.p2align	2
@ %bb.445:
.LCPI0_366:
	.long	.L.str.1-(.LPC0_118+8)
	.p2align	2
@ %bb.446:
.LCPI0_367:
	.long	.L.str.45-(.LPC0_119+8)
	.p2align	2
@ %bb.447:
.LCPI0_368:
	.long	.L.str.47-(.LPC0_120+8)
	.p2align	2
.LBB0_448:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_202
.LPC0_202:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_203
	mov	r5, #0
	ldr	r9, .LCPI0_204
	mov	r10, #57
.LPC0_203:
	add	r8, pc, r8
	mov	r4, r11
.LPC0_204:
	add	r9, pc, r9
.LBB0_449:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	bl	remainder
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_452
@ %bb.450:                              @   in Loop: Header=BB0_449 Depth=1
	mov	r0, r9
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_451:                              @   in Loop: Header=BB0_449 Depth=1
	add	r5, r5, #1
	add	r4, r4, #8
	cmp	r5, #18
	bne	.LBB0_449
	b	.LBB0_458
.LBB0_452:                              @   in Loop: Header=BB0_449 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_451
	.p2align	2
@ %bb.453:
.LCPI0_369:
	.long	.L.str.22-(.LPC0_121+8)
	.p2align	2
@ %bb.454:
.LCPI0_370:
	.long	.L.str.45-(.LPC0_122+8)
	.p2align	2
@ %bb.455:
.LCPI0_371:
	.long	.L.str.46-(.LPC0_123+8)
	.p2align	2
@ %bb.456:
.LCPI0_372:
	.long	.L.str.1-(.LPC0_124+8)
	.p2align	2
@ %bb.457:
.LCPI0_373:
	.long	.L.str.45-(.LPC0_125+8)
	.p2align	2
.LBB0_458:
	ldr	r0, .LCPI0_205
.LPC0_205:
	add	r0, pc, r0
	bl	printf
	ldr	r10, .LCPI0_206
	mov	r5, #16
	ldr	r8, .LCPI0_207
	ldr	r9, .LCPI0_208
.LPC0_206:
	add	r10, pc, r10
	add	r4, r10, #56
.LPC0_207:
	add	r8, pc, r8
.LPC0_208:
	add	r9, pc, r9
.LBB0_459:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r10
	ldr	r0, [r1, r5]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r4]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	remainderf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_463
@ %bb.460:                              @   in Loop: Header=BB0_459 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r9
	mov	r3, r1
	bl	printf
.LBB0_461:                              @   in Loop: Header=BB0_459 Depth=1
	add	r5, r5, #8
	sub	r4, r4, #8
	cmp	r5, #64
	bne	.LBB0_459
	b	.LBB0_466
	.p2align	2
@ %bb.462:
.LCPI0_374:
	.long	.L.str.47-(.LPC0_126+8)
	.p2align	2
.LBB0_463:                              @   in Loop: Header=BB0_459 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_461
	.p2align	2
@ %bb.464:
.LCPI0_375:
	.long	.L.str.23-(.LPC0_127+8)
	.p2align	2
@ %bb.465:
.LCPI0_376:
	.long	.L.str.46-(.LPC0_128+8)
	.p2align	2
.LBB0_466:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_209
.LPC0_209:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_210
	mov	r6, #0
	ldr	r5, .LCPI0_211
	mov	r11, #57
.LPC0_210:
	add	r8, pc, r8
	mov	r7, r10
.LPC0_211:
	add	r5, pc, r5
.LBB0_467:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r6, r6, lsl #3
	ldm	r7, {r4, r9}
	add	r0, r0, #3
	uxtb	r1, r0
	mov	r2, r4
	smulbb	r1, r1, r11
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	uxtb	r0, r0
	add	r0, r10, r0, lsl #3
	ldr	r0, [r0, #4]
	lsr	r0, r0, #31
	bfi	r9, r0, #31, #1
	mov	r0, r4
	mov	r1, r9
	mov	r3, r9
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_471
@ %bb.468:                              @   in Loop: Header=BB0_467 Depth=1
	mov	r0, r5
	mov	r2, r4
	mov	r3, r9
	bl	printf
.LBB0_469:                              @   in Loop: Header=BB0_467 Depth=1
	add	r6, r6, #1
	add	r7, r7, #8
	cmp	r6, #18
	bne	.LBB0_467
	b	.LBB0_475
	.p2align	2
@ %bb.470:
.LCPI0_377:
	.long	.L.str.45-(.LPC0_129+8)
	.p2align	2
.LBB0_471:                              @   in Loop: Header=BB0_467 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_469
	.p2align	2
@ %bb.472:
.LCPI0_378:
	.long	.L.str.1-(.LPC0_130+8)
	.p2align	2
@ %bb.473:
.LCPI0_379:
	.long	.L.str.47-(.LPC0_131+8)
	.p2align	2
@ %bb.474:
.LCPI0_380:
	.long	.L.str.24-(.LPC0_132+8)
	.p2align	2
.LBB0_475:
	ldr	r0, .LCPI0_212
.LPC0_212:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_213
	mov	r7, #16
	ldr	r8, .LCPI0_214
	ldr	r5, .LCPI0_215
.LPC0_213:
	add	r11, pc, r11
	add	r4, r11, #56
.LPC0_214:
	add	r8, pc, r8
.LPC0_215:
	add	r5, pc, r5
.LBB0_476:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r11
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldr	r0, [r4, #4]
	lsr	r0, r0, #31
	bfi	r6, r0, #31, #1
	mov	r0, r6
	mov	r1, r6
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_481
@ %bb.477:                              @   in Loop: Header=BB0_476 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_478:                              @   in Loop: Header=BB0_476 Depth=1
	add	r7, r7, #8
	sub	r4, r4, #8
	cmp	r7, #64
	bne	.LBB0_476
	b	.LBB0_485
	.p2align	2
@ %bb.479:
.LCPI0_381:
	.long	.L.str.45-(.LPC0_133+8)
	.p2align	2
@ %bb.480:
.LCPI0_382:
	.long	.L.str.46-(.LPC0_134+8)
	.p2align	2
.LBB0_481:                              @   in Loop: Header=BB0_476 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_478
	.p2align	2
@ %bb.482:
.LCPI0_383:
	.long	.L.str.1-(.LPC0_135+8)
	.p2align	2
@ %bb.483:
.LCPI0_384:
	.long	.L.str.45-(.LPC0_136+8)
	.p2align	2
@ %bb.484:
.LCPI0_385:
	.long	.L.str.47-(.LPC0_137+8)
	.p2align	2
.LBB0_485:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_216
.LPC0_216:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_217
	mov	r5, #0
	ldr	r9, .LCPI0_218
	mov	r10, #57
.LPC0_217:
	add	r8, pc, r8
	mov	r4, r11
.LPC0_218:
	add	r9, pc, r9
.LBB0_486:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	bl	fmin
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_489
@ %bb.487:                              @   in Loop: Header=BB0_486 Depth=1
	mov	r0, r9
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_488:                              @   in Loop: Header=BB0_486 Depth=1
	add	r5, r5, #1
	add	r4, r4, #8
	cmp	r5, #18
	bne	.LBB0_486
	b	.LBB0_493
.LBB0_489:                              @   in Loop: Header=BB0_486 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_488
	.p2align	2
@ %bb.490:
.LCPI0_386:
	.long	.L.str.25-(.LPC0_138+8)
	.p2align	2
@ %bb.491:
.LCPI0_387:
	.long	.L.str.45-(.LPC0_139+8)
	.p2align	2
@ %bb.492:
.LCPI0_388:
	.long	.L.str.46-(.LPC0_140+8)
	.p2align	2
.LBB0_493:
	ldr	r0, .LCPI0_219
.LPC0_219:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_220
	mov	r5, #16
	ldr	r8, .LCPI0_221
	ldr	r9, .LCPI0_222
.LPC0_220:
	add	r11, pc, r11
	add	r7, r11, #56
.LPC0_221:
	add	r8, pc, r8
.LPC0_222:
	add	r9, pc, r9
.LBB0_494:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r11
	ldr	r0, [r1, r5]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r7]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	fminf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_497
@ %bb.495:                              @   in Loop: Header=BB0_494 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r9
	mov	r3, r1
	bl	printf
.LBB0_496:                              @   in Loop: Header=BB0_494 Depth=1
	add	r5, r5, #8
	sub	r7, r7, #8
	cmp	r5, #64
	bne	.LBB0_494
	b	.LBB0_504
.LBB0_497:                              @   in Loop: Header=BB0_494 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_496
	.p2align	2
@ %bb.498:
.LCPI0_389:
	.long	.L.str.1-(.LPC0_141+8)
	.p2align	2
@ %bb.499:
.LCPI0_390:
	.long	.L.str.45-(.LPC0_142+8)
	.p2align	2
@ %bb.500:
.LCPI0_391:
	.long	.L.str.47-(.LPC0_143+8)
	.p2align	2
@ %bb.501:
.LCPI0_392:
	.long	.L.str.26-(.LPC0_144+8)
	.p2align	2
@ %bb.502:
.LCPI0_393:
	.long	.L.str.45-(.LPC0_145+8)
	.p2align	2
@ %bb.503:
.LCPI0_394:
	.long	.L.str.46-(.LPC0_146+8)
	.p2align	2
.LBB0_504:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_223
.LPC0_223:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_224
	mov	r5, #0
	ldr	r9, .LCPI0_225
	mov	r10, #57
.LPC0_224:
	add	r8, pc, r8
	mov	r4, r11
.LPC0_225:
	add	r9, pc, r9
.LBB0_505:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	bl	fmax
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_508
@ %bb.506:                              @   in Loop: Header=BB0_505 Depth=1
	mov	r0, r9
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_507:                              @   in Loop: Header=BB0_505 Depth=1
	add	r5, r5, #1
	add	r4, r4, #8
	cmp	r5, #18
	bne	.LBB0_505
	b	.LBB0_512
.LBB0_508:                              @   in Loop: Header=BB0_505 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_507
	.p2align	2
@ %bb.509:
.LCPI0_395:
	.long	.L.str.1-(.LPC0_147+8)
	.p2align	2
@ %bb.510:
.LCPI0_396:
	.long	.L.str.45-(.LPC0_148+8)
	.p2align	2
@ %bb.511:
.LCPI0_397:
	.long	.L.str.47-(.LPC0_149+8)
	.p2align	2
.LBB0_512:
	ldr	r0, .LCPI0_226
.LPC0_226:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_227
	mov	r5, #16
	ldr	r8, .LCPI0_228
	ldr	r9, .LCPI0_229
.LPC0_227:
	add	r11, pc, r11
	add	r7, r11, #56
.LPC0_228:
	add	r8, pc, r8
.LPC0_229:
	add	r9, pc, r9
.LBB0_513:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r11
	ldr	r0, [r1, r5]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r7]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	fmaxf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_516
@ %bb.514:                              @   in Loop: Header=BB0_513 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r9
	mov	r3, r1
	bl	printf
.LBB0_515:                              @   in Loop: Header=BB0_513 Depth=1
	add	r5, r5, #8
	sub	r7, r7, #8
	cmp	r5, #64
	bne	.LBB0_513
	b	.LBB0_520
.LBB0_516:                              @   in Loop: Header=BB0_513 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_515
	.p2align	2
@ %bb.517:
.LCPI0_398:
	.long	.L.str.27-(.LPC0_150+8)
	.p2align	2
@ %bb.518:
.LCPI0_399:
	.long	.L.str.45-(.LPC0_151+8)
	.p2align	2
@ %bb.519:
.LCPI0_400:
	.long	.L.str.46-(.LPC0_152+8)
	.p2align	2
.LBB0_520:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_230
.LPC0_230:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_231
	mov	r5, #0
	ldr	r9, .LCPI0_232
	mov	r10, #57
.LPC0_231:
	add	r8, pc, r8
	mov	r4, r11
.LPC0_232:
	add	r9, pc, r9
.LBB0_521:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	bl	fdim
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_524
@ %bb.522:                              @   in Loop: Header=BB0_521 Depth=1
	mov	r0, r9
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_523:                              @   in Loop: Header=BB0_521 Depth=1
	add	r5, r5, #1
	add	r4, r4, #8
	cmp	r5, #18
	bne	.LBB0_521
	b	.LBB0_529
.LBB0_524:                              @   in Loop: Header=BB0_521 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_523
	.p2align	2
@ %bb.525:
.LCPI0_401:
	.long	.L.str.1-(.LPC0_153+8)
	.p2align	2
@ %bb.526:
.LCPI0_402:
	.long	.L.str.45-(.LPC0_154+8)
	.p2align	2
@ %bb.527:
.LCPI0_403:
	.long	.L.str.47-(.LPC0_155+8)
	.p2align	2
@ %bb.528:
.LCPI0_404:
	.long	.L.str.28-(.LPC0_156+8)
	.p2align	2
.LBB0_529:
	ldr	r0, .LCPI0_233
.LPC0_233:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_234
	mov	r5, #16
	ldr	r8, .LCPI0_235
	ldr	r9, .LCPI0_236
.LPC0_234:
	add	r11, pc, r11
	add	r7, r11, #56
.LPC0_235:
	add	r8, pc, r8
.LPC0_236:
	add	r9, pc, r9
.LBB0_530:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r11
	ldr	r0, [r1, r5]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r7]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	fdimf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_535
@ %bb.531:                              @   in Loop: Header=BB0_530 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r9
	mov	r3, r1
	bl	printf
.LBB0_532:                              @   in Loop: Header=BB0_530 Depth=1
	add	r5, r5, #8
	sub	r7, r7, #8
	cmp	r5, #64
	bne	.LBB0_530
	b	.LBB0_539
	.p2align	2
@ %bb.533:
.LCPI0_405:
	.long	.L.str.45-(.LPC0_157+8)
	.p2align	2
@ %bb.534:
.LCPI0_406:
	.long	.L.str.46-(.LPC0_158+8)
	.p2align	2
.LBB0_535:                              @   in Loop: Header=BB0_530 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_532
	.p2align	2
@ %bb.536:
.LCPI0_407:
	.long	.L.str.1-(.LPC0_159+8)
	.p2align	2
@ %bb.537:
.LCPI0_408:
	.long	.L.str.45-(.LPC0_160+8)
	.p2align	2
@ %bb.538:
.LCPI0_409:
	.long	.L.str.47-(.LPC0_161+8)
	.p2align	2
.LBB0_539:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_237
.LPC0_237:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_238
	mov	r5, #0
	ldr	r9, .LCPI0_239
	mov	r10, #57
.LPC0_238:
	add	r8, pc, r8
	mov	r4, r11
.LPC0_239:
	add	r9, pc, r9
.LBB0_540:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, #3
	uxtb	r1, r0
	smulbb	r1, r1, r10
	lsr	r1, r1, #10
	add	r1, r1, r1, lsl #3
	sub	r0, r0, r1, lsl #1
	mov	r1, r11
	uxtb	r0, r0
	ldr	r2, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	ldrd	r0, r1, [r4]
	bl	nextafter
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_543
@ %bb.541:                              @   in Loop: Header=BB0_540 Depth=1
	mov	r0, r9
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_542:                              @   in Loop: Header=BB0_540 Depth=1
	add	r5, r5, #1
	add	r4, r4, #8
	cmp	r5, #18
	bne	.LBB0_540
	b	.LBB0_547
.LBB0_543:                              @   in Loop: Header=BB0_540 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_542
	.p2align	2
@ %bb.544:
.LCPI0_410:
	.long	.L.str.29-(.LPC0_162+8)
	.p2align	2
@ %bb.545:
.LCPI0_411:
	.long	.L.str.45-(.LPC0_163+8)
	.p2align	2
@ %bb.546:
.LCPI0_412:
	.long	.L.str.46-(.LPC0_164+8)
	.p2align	2
.LBB0_547:
	ldr	r0, .LCPI0_240
.LPC0_240:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_241
	mov	r7, #16
	ldr	r8, .LCPI0_242
	ldr	r5, .LCPI0_243
.LPC0_241:
	add	r9, pc, r9
	add	r4, r9, #56
.LPC0_242:
	add	r8, pc, r8
.LPC0_243:
	add	r5, pc, r5
.LBB0_548:                              @ =>This Inner Loop Header: Depth=1
	mov	r1, r9
	ldr	r0, [r1, r7]!
	ldr	r1, [r1, #4]
	bl	__aeabi_d2f
	mov	r6, r0
	ldrd	r0, r1, [r4]
	bl	__aeabi_d2f
	mov	r1, r0
	mov	r0, r6
	bl	nextafterf
	mov	r1, r0
	mov	r6, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_551
@ %bb.549:                              @   in Loop: Header=BB0_548 Depth=1
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
.LBB0_550:                              @   in Loop: Header=BB0_548 Depth=1
	add	r7, r7, #8
	sub	r4, r4, #8
	cmp	r7, #64
	bne	.LBB0_548
	b	.LBB0_563
.LBB0_551:                              @   in Loop: Header=BB0_548 Depth=1
	mov	r0, r8
	bl	printf
	b	.LBB0_550
	.p2align	2
@ %bb.552:
.LCPI0_413:
	.long	.L.str.1-(.LPC0_165+8)
	.p2align	2
@ %bb.553:
.LCPI0_414:
	.long	.L.str.45-(.LPC0_166+8)
	.p2align	2
@ %bb.554:
.LCPI0_415:
	.long	.L.str.47-(.LPC0_167+8)
	.p2align	2
@ %bb.555:
.LCPI0_416:
	.long	.L.str.30-(.LPC0_168+8)
	.p2align	2
@ %bb.556:
.LCPI0_417:
	.long	.L.str.45-(.LPC0_169+8)
	.p2align	2
@ %bb.557:
.LCPI0_418:
	.long	.L.str.46-(.LPC0_170+8)
	.p2align	2
@ %bb.558:
.LCPI0_419:
	.long	.L.str.1-(.LPC0_171+8)
	.p2align	2
@ %bb.559:
.LCPI0_420:
	.long	.L.str.45-(.LPC0_172+8)
	.p2align	2
@ %bb.560:
.LCPI0_421:
	.long	.L.str.47-(.LPC0_173+8)
	.p2align	2
@ %bb.561:
.LCPI0_422:
	.long	.L.str.31-(.LPC0_174+8)
	.p2align	2
@ %bb.562:
.LCPI0_423:
	.long	.L.str.45-(.LPC0_175+8)
	.p2align	2
.LBB0_563:
	mov	r0, #10
	bl	putchar
	movw	r1, #18944
	add	r2, sp, #64
	movt	r1, #49299
	mov	r0, #0
	mov	r8, #0
	bl	frexp
	movw	r2, #64466
	mov	r5, r1
	movw	r1, #0
	mov	r9, r0
	movt	r1, #16360
	movt	r2, #65535
	mov	r0, #0
	ldr	r4, [sp, #64]
	bl	ldexp
	mov	r6, r0
	movw	r0, #58923
	mov	r7, r1
	movt	r0, #35696
	movw	r1, #4712
	bl	ilogb
	str	r6, [sp, #8]
	mov	r2, r9
	str	r7, [sp, #12]
	mov	r3, r5
	str	r0, [sp, #16]
	str	r4, [sp]
	ldr	r0, .LCPI0_244
.LPC0_244:
	add	r0, pc, r0
	bl	printf
	movw	r1, #0
	add	r2, sp, #56
	movt	r1, #49166
	mov	r0, #0
	bl	modf
	mov	r5, r1
	movw	r1, #0
	add	r2, sp, #48
	add	r3, sp, #40
	mov	r4, r0
	movt	r1, #16386
	mov	r0, #0
	bl	sincos
	ldr	r0, [sp, #56]
	ldr	r6, [sp, #44]
	ldr	r1, [sp, #60]
	ldr	r2, [sp, #48]
	ldr	r3, [sp, #52]
	ldr	r7, [sp, #40]
	stm	sp, {r0, r1, r2, r3, r7}
	mov	r2, r4
	mov	r3, r5
	str	r6, [sp, #20]
	ldr	r0, .LCPI0_245
.LPC0_245:
	add	r0, pc, r0
	bl	printf
	movw	r1, #0
	mov	r0, #0
	movt	r1, #49156
	bl	lround
	movw	r1, #27637
	mov	r5, r0
	movw	r0, #4
	movt	r1, #17164
	movt	r0, #9780
	bl	llround
	movw	r4, #0
	mov	r6, r0
	movt	r4, #16388
	mov	r7, r1
	mov	r0, #0
	mov	r1, r4
	bl	lrint
	movw	r9, #0
	str	r0, [sp]
	movt	r9, #15504
	mov	r1, r5
	strd	r8, r9, [sp, #8]
	mov	r2, r6
	ldr	r0, .LCPI0_246
	mov	r3, r7
.LPC0_246:
	add	r0, pc, r0
	bl	printf
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16409
	bl	sqrtl
	orr	r1, r1, #-2147483648
	movw	r3, #0
	movt	r3, #49160
	str	r8, [sp]
	strd	r0, r1, [sp, #32]
	mov	r0, #-1073741824
	stmib	sp, {r0, r8}
	mov	r2, #0
	str	r0, [sp, #12]
	str	r8, [sp, #16]
	str	r3, [sp, #20]
	str	r8, [sp, #24]
	str	r4, [sp, #28]
	ldr	r0, .LCPI0_247
.LPC0_247:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #68
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.564:
.LCPI0_176:
	.long	.L.str.46-(.LPC0_176+8)
.LCPI0_177:
	.long	.L.str.1-(.LPC0_177+8)
.LCPI0_178:
	.long	values-(.LPC0_178+8)
.LCPI0_179:
	.long	.L.str.45-(.LPC0_179+8)
.LCPI0_180:
	.long	.L.str.47-(.LPC0_180+8)
.LCPI0_181:
	.long	.L.str.32-(.LPC0_181+8)
.LCPI0_182:
	.long	.L.str.45-(.LPC0_182+8)
.LCPI0_183:
	.long	.L.str.46-(.LPC0_183+8)
.LCPI0_184:
	.long	.L.str.1-(.LPC0_184+8)
.LCPI0_185:
	.long	values-(.LPC0_185+8)
.LCPI0_186:
	.long	.L.str.45-(.LPC0_186+8)
.LCPI0_187:
	.long	.L.str.47-(.LPC0_187+8)
.LCPI0_188:
	.long	.L.str.33-(.LPC0_188+8)
.LCPI0_189:
	.long	.L.str.45-(.LPC0_189+8)
.LCPI0_190:
	.long	.L.str.46-(.LPC0_190+8)
.LCPI0_191:
	.long	.L.str.1-(.LPC0_191+8)
.LCPI0_192:
	.long	values-(.LPC0_192+8)
.LCPI0_193:
	.long	.L.str.45-(.LPC0_193+8)
.LCPI0_194:
	.long	.L.str.47-(.LPC0_194+8)
.LCPI0_195:
	.long	.L.str.34-(.LPC0_195+8)
.LCPI0_196:
	.long	.L.str.45-(.LPC0_196+8)
.LCPI0_197:
	.long	.L.str.46-(.LPC0_197+8)
.LCPI0_198:
	.long	.L.str.1-(.LPC0_198+8)
.LCPI0_199:
	.long	values-(.LPC0_199+8)
.LCPI0_200:
	.long	.L.str.45-(.LPC0_200+8)
.LCPI0_201:
	.long	.L.str.47-(.LPC0_201+8)
.LCPI0_202:
	.long	.L.str.35-(.LPC0_202+8)
.LCPI0_203:
	.long	.L.str.45-(.LPC0_203+8)
.LCPI0_204:
	.long	.L.str.46-(.LPC0_204+8)
.LCPI0_205:
	.long	.L.str.1-(.LPC0_205+8)
.LCPI0_206:
	.long	values-(.LPC0_206+8)
.LCPI0_207:
	.long	.L.str.45-(.LPC0_207+8)
.LCPI0_208:
	.long	.L.str.47-(.LPC0_208+8)
.LCPI0_209:
	.long	.L.str.36-(.LPC0_209+8)
.LCPI0_210:
	.long	.L.str.45-(.LPC0_210+8)
.LCPI0_211:
	.long	.L.str.46-(.LPC0_211+8)
.LCPI0_212:
	.long	.L.str.1-(.LPC0_212+8)
.LCPI0_213:
	.long	values-(.LPC0_213+8)
.LCPI0_214:
	.long	.L.str.45-(.LPC0_214+8)
.LCPI0_215:
	.long	.L.str.47-(.LPC0_215+8)
.LCPI0_216:
	.long	.L.str.37-(.LPC0_216+8)
.LCPI0_217:
	.long	.L.str.45-(.LPC0_217+8)
.LCPI0_218:
	.long	.L.str.46-(.LPC0_218+8)
.LCPI0_219:
	.long	.L.str.1-(.LPC0_219+8)
.LCPI0_220:
	.long	values-(.LPC0_220+8)
.LCPI0_221:
	.long	.L.str.45-(.LPC0_221+8)
.LCPI0_222:
	.long	.L.str.47-(.LPC0_222+8)
.LCPI0_223:
	.long	.L.str.38-(.LPC0_223+8)
.LCPI0_224:
	.long	.L.str.45-(.LPC0_224+8)
.LCPI0_225:
	.long	.L.str.46-(.LPC0_225+8)
.LCPI0_226:
	.long	.L.str.1-(.LPC0_226+8)
.LCPI0_227:
	.long	values-(.LPC0_227+8)
.LCPI0_228:
	.long	.L.str.45-(.LPC0_228+8)
.LCPI0_229:
	.long	.L.str.47-(.LPC0_229+8)
.LCPI0_230:
	.long	.L.str.39-(.LPC0_230+8)
.LCPI0_231:
	.long	.L.str.45-(.LPC0_231+8)
.LCPI0_232:
	.long	.L.str.46-(.LPC0_232+8)
.LCPI0_233:
	.long	.L.str.1-(.LPC0_233+8)
.LCPI0_234:
	.long	values-(.LPC0_234+8)
.LCPI0_235:
	.long	.L.str.45-(.LPC0_235+8)
.LCPI0_236:
	.long	.L.str.47-(.LPC0_236+8)
.LCPI0_237:
	.long	.L.str.40-(.LPC0_237+8)
.LCPI0_238:
	.long	.L.str.45-(.LPC0_238+8)
.LCPI0_239:
	.long	.L.str.46-(.LPC0_239+8)
.LCPI0_240:
	.long	.L.str.1-(.LPC0_240+8)
.LCPI0_241:
	.long	values-(.LPC0_241+8)
.LCPI0_242:
	.long	.L.str.45-(.LPC0_242+8)
.LCPI0_243:
	.long	.L.str.47-(.LPC0_243+8)
.LCPI0_244:
	.long	.L.str.41-(.LPC0_244+8)
.LCPI0_245:
	.long	.L.str.42-(.LPC0_245+8)
.LCPI0_246:
	.long	.L.str.43-(.LPC0_246+8)
.LCPI0_247:
	.long	.L.str.44-(.LPC0_247+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"sin"
	.size	.L.str, 4

	.type	values,%object                  @ @values
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
values:
	.long	0                               @ double 0
	.long	0
	.long	0                               @ double -0
	.long	2147483648
	.long	858993459                       @ double 0.29999999999999999
	.long	1070805811
	.long	1717986918                      @ double -0.69999999999999996
	.long	3219547750
	.long	0                               @ double 1
	.long	1072693248
	.long	0                               @ double 1.5
	.long	1073217536
	.long	0                               @ double -2.5
	.long	3221487616
	.long	0                               @ double 10
	.long	1076101120
	.long	1834810029                      @ double 1234.5678
	.long	1083394629
	.long	0                               @ double -1.0E+6
	.long	3241051264
	.long	105764242                       @ double 1.0E+22
	.long	1149300943
	.long	3894859413                      @ double 1.0000000000000001E-9
	.long	1041313291
	.long	0                               @ double 710.5
	.long	1082536960
	.long	0                               @ double -745
	.long	3230091264
	.long	2281731484                      @ double 1.0000000000000001E+300
	.long	2117592124
	.long	2339431979                      @ double 9.9999999999999694E-311
	.long	4712
	.long	0                               @ double +Inf
	.long	2146435072
	.long	0                               @ double NaN
	.long	2146959360
	.size	values, 144

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	" |"
	.size	.L.str.1, 3

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"cos"
	.size	.L.str.3, 4

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"tan"
	.size	.L.str.4, 4

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"asin"
	.size	.L.str.5, 5

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"acos"
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"atan"
	.size	.L.str.7, 5

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"sinh"
	.size	.L.str.8, 5

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"cosh"
	.size	.L.str.9, 5

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"tanh"
	.size	.L.str.10, 5

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"asinh"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"acosh"
	.size	.L.str.12, 6

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"atanh"
	.size	.L.str.13, 6

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"exp"
	.size	.L.str.14, 4

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"exp2"
	.size	.L.str.15, 5

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"expm1"
	.size	.L.str.16, 6

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"log"
	.size	.L.str.17, 4

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"log2"
	.size	.L.str.18, 5

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"log10"
	.size	.L.str.19, 6

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"log1p"
	.size	.L.str.20, 6

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"cbrt"
	.size	.L.str.21, 5

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"sqrt"
	.size	.L.str.22, 5

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"fabs"
	.size	.L.str.23, 5

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"floor"
	.size	.L.str.24, 6

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"ceil"
	.size	.L.str.25, 5

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"trunc"
	.size	.L.str.26, 6

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"round"
	.size	.L.str.27, 6

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"rint"
	.size	.L.str.28, 5

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"nearbyint"
	.size	.L.str.29, 10

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"logb"
	.size	.L.str.30, 5

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"pow"
	.size	.L.str.31, 4

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"atan2"
	.size	.L.str.32, 6

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"hypot"
	.size	.L.str.33, 6

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"fmod"
	.size	.L.str.34, 5

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"remainder"
	.size	.L.str.35, 10

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"copysign"
	.size	.L.str.36, 9

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"fmin"
	.size	.L.str.37, 5

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"fmax"
	.size	.L.str.38, 5

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"fdim"
	.size	.L.str.39, 5

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"nextafter"
	.size	.L.str.40, 10

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"%g %d %g %d\n"
	.size	.L.str.41, 13

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"%g %g %.14g %.14g\n"
	.size	.L.str.42, 19

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"%ld %lld %ld %.17g\n"
	.size	.L.str.43, 20

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"%Lg %Lg %Lg %Lg %Lg %Lg\n"
	.size	.L.str.44, 25

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	" nan"
	.size	.L.str.45, 5

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	" %.14g"
	.size	.L.str.46, 7

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	" %.5g"
	.size	.L.str.47, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
