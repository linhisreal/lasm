# exit: 0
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
	.file	"raw_more.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#748
	sub	sp, sp, #748
	mov	r0, #1
	add	r1, sp, #712
	str	r0, [sp, #712]
	mov	r0, #2
	str	r0, [sp, #688]
	mov	r0, #3
	add	r2, sp, #688
	add	r3, sp, #664
	str	r0, [sp, #664]
	mov	r0, #209
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_2
@ %bb.1:
	mov	r2, r0
	ldr	r0, .LCPI0_311
.LPC0_1:
	add	r0, pc, r0
	b	.LBB0_3
.LBB0_2:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_312
.LPC0_0:
	add	r0, pc, r0
.LBB0_3:
	ldr	r1, .LCPI0_313
.LPC0_2:
	add	r1, pc, r1
	bl	printf
	ldr	r4, [sp, #712]
	bl	getuid
	sub	r0, r4, r0
	ldr	r2, [sp, #688]
	clz	r0, r0
	ldr	r3, [sp, #664]
	lsr	r1, r0, #5
	ldr	r0, [sp, #712]
	sub	r2, r2, r0
	sub	r0, r3, r0
	clz	r0, r0
	clz	r2, r2
	lsr	r3, r0, #5
	ldr	r0, .LCPI0_314
	lsr	r2, r2, #5
.LPC0_3:
	add	r0, pc, r0
	bl	printf
	bl	getuid
	mov	r2, r0
	mov	r0, #70
	mvn	r1, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_5
@ %bb.4:
	mov	r2, r0
	ldr	r0, .LCPI0_315
.LPC0_5:
	add	r0, pc, r0
	b	.LBB0_6
.LBB0_5:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_316
.LPC0_4:
	add	r0, pc, r0
.LBB0_6:
	ldr	r1, .LCPI0_317
.LPC0_6:
	add	r1, pc, r1
	bl	printf
	bl	getgid
	mov	r3, r0
	mov	r0, #170
	mvn	r1, #0
	mvn	r2, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_8
@ %bb.7:
	mov	r2, r0
	ldr	r0, .LCPI0_318
.LPC0_8:
	add	r0, pc, r0
	b	.LBB0_9
.LBB0_8:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_319
.LPC0_7:
	add	r0, pc, r0
.LBB0_9:
	ldr	r1, .LCPI0_320
.LPC0_9:
	add	r1, pc, r1
	bl	printf
	mov	r0, #164
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_11
@ %bb.10:
	mov	r2, r0
	ldr	r0, .LCPI0_321
.LPC0_11:
	add	r0, pc, r0
	b	.LBB0_12
.LBB0_11:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_322
.LPC0_10:
	add	r0, pc, r0
.LBB0_12:
	ldr	r1, .LCPI0_323
.LPC0_12:
	add	r1, pc, r1
	bl	printf
	mov	r0, #138
	mvn	r1, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_14
@ %bb.13:
	mov	r2, r0
	ldr	r0, .LCPI0_324
.LPC0_14:
	add	r0, pc, r0
	b	.LBB0_15
.LBB0_14:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_325
.LPC0_13:
	add	r0, pc, r0
.LBB0_15:
	ldr	r1, .LCPI0_326
.LPC0_15:
	add	r1, pc, r1
	bl	printf
	mov	r0, #80
	mov	r1, #0
	mov	r2, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_17
@ %bb.16:
	mov	r2, r0
	ldr	r0, .LCPI0_327
.LPC0_17:
	add	r0, pc, r0
	b	.LBB0_18
.LBB0_17:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_328
.LPC0_16:
	add	r0, pc, r0
.LBB0_18:
	ldr	r1, .LCPI0_329
.LPC0_18:
	add	r1, pc, r1
	bl	printf
	mov	r0, #81
	mov	r1, #0
	mov	r2, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_20
@ %bb.19:
	mov	r2, r0
	ldr	r0, .LCPI0_330
.LPC0_20:
	add	r0, pc, r0
	b	.LBB0_21
.LBB0_20:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_331
.LPC0_19:
	add	r0, pc, r0
.LBB0_21:
	ldr	r1, .LCPI0_332
.LPC0_21:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	add	r2, sp, #24
	str	r0, [sp, #548]
	movw	r0, #1314
	movt	r0, #8200
	mov	r1, r2
	str	r0, [sp, #544]
	ldr	r12, .LCPI0_333
.LPC0_22:
	add	r12, pc, r12
	ldm	r12, {r0, r3, r4, r5, r6, r7}
	stm	r1, {r0, r3, r4, r5, r6, r7}
	add	r1, sp, #544
	mov	r0, #184
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_23
@ %bb.22:
	mov	r2, r0
	ldr	r0, .LCPI0_334
.LPC0_24:
	add	r0, pc, r0
	b	.LBB0_24
.LBB0_23:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_335
.LPC0_23:
	add	r0, pc, r0
.LBB0_24:
	ldr	r1, .LCPI0_336
.LPC0_25:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #28]
	ldr	r0, .LCPI0_337
.LPC0_26:
	add	r0, pc, r0
	bl	printf
	mov	r0, #5
	add	r1, sp, #544
	add	r2, sp, #24
	str	r0, [sp, #544]
	mov	r0, #184
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_26
@ %bb.25:
	mov	r2, r0
	ldr	r0, .LCPI0_338
.LPC0_28:
	add	r0, pc, r0
	b	.LBB0_27
.LBB0_26:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_339
.LPC0_27:
	add	r0, pc, r0
.LBB0_27:
	ldr	r1, .LCPI0_340
.LPC0_29:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #544]
	ldr	r0, .LCPI0_341
.LPC0_30:
	add	r0, pc, r0
	bl	printf
	mov	r0, #96
	mov	r1, #0
	mov	r2, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_29
@ %bb.28:
	mov	r2, r0
	ldr	r0, .LCPI0_342
.LPC0_32:
	add	r0, pc, r0
	b	.LBB0_30
.LBB0_29:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_343
.LPC0_31:
	add	r0, pc, r0
.LBB0_30:
	ldr	r1, .LCPI0_344
.LPC0_33:
	add	r1, pc, r1
	bl	printf
	mov	r0, #97
	mov	r1, #0
	mov	r2, #0
	mov	r3, #3
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_32
@ %bb.31:
	mov	r2, r0
	ldr	r0, .LCPI0_345
.LPC0_35:
	add	r0, pc, r0
	b	.LBB0_33
.LBB0_32:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_346
.LPC0_34:
	add	r0, pc, r0
.LBB0_33:
	ldr	r1, .LCPI0_347
.LPC0_36:
	add	r1, pc, r1
	bl	printf
	mov	r0, #96
	mov	r1, #0
	mov	r2, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_35
@ %bb.34:
	mov	r2, r0
	ldr	r0, .LCPI0_348
.LPC0_38:
	add	r0, pc, r0
	b	.LBB0_36
.LBB0_35:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_349
.LPC0_37:
	add	r0, pc, r0
.LBB0_36:
	ldr	r1, .LCPI0_350
.LPC0_39:
	add	r1, pc, r1
	bl	printf
	mov	r0, #97
	mov	r1, #0
	mov	r2, #0
	mvn	r3, #4
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_38
@ %bb.37:
	mov	r2, r0
	ldr	r0, .LCPI0_351
.LPC0_41:
	add	r0, pc, r0
	b	.LBB0_39
.LBB0_38:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_352
.LPC0_40:
	add	r0, pc, r0
.LBB0_39:
	ldr	r1, .LCPI0_353
.LPC0_42:
	add	r1, pc, r1
	bl	printf
	mov	r0, #97
	mov	r1, #7
	mov	r2, #0
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_41
@ %bb.40:
	mov	r2, r0
	ldr	r0, .LCPI0_354
.LPC0_44:
	add	r0, pc, r0
	b	.LBB0_42
.LBB0_41:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_355
.LPC0_43:
	add	r0, pc, r0
.LBB0_42:
	ldr	r1, .LCPI0_356
.LPC0_45:
	add	r1, pc, r1
	bl	printf
	mov	r0, #9
	mov	r1, #0
	str	r0, [sp, #544]
	mov	r0, #157
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_44
@ %bb.43:
	mov	r2, r0
	ldr	r0, .LCPI0_357
.LPC0_47:
	add	r0, pc, r0
	b	.LBB0_45
.LBB0_44:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_358
.LPC0_46:
	add	r0, pc, r0
.LBB0_45:
	ldr	r1, .LCPI0_359
.LPC0_48:
	add	r1, pc, r1
	bl	printf
	add	r2, sp, #544
	mov	r0, #155
	mov	r1, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_47
@ %bb.46:
	mov	r2, r0
	ldr	r0, .LCPI0_360
.LPC0_50:
	add	r0, pc, r0
	b	.LBB0_48
.LBB0_47:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_361
.LPC0_49:
	add	r0, pc, r0
.LBB0_48:
	ldr	r1, .LCPI0_362
.LPC0_51:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #544]
	ldr	r0, .LCPI0_363
.LPC0_52:
	add	r0, pc, r0
	bl	printf
	mov	r0, #159
	mov	r1, #1
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_50
@ %bb.49:
	mov	r2, r0
	ldr	r0, .LCPI0_364
.LPC0_54:
	add	r0, pc, r0
	b	.LBB0_51
.LBB0_50:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_365
.LPC0_53:
	add	r0, pc, r0
.LBB0_51:
	ldr	r1, .LCPI0_366
.LPC0_55:
	add	r1, pc, r1
	bl	printf
	mov	r0, #160
	mov	r1, #2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_53
@ %bb.52:
	mov	r2, r0
	ldr	r0, .LCPI0_367
.LPC0_57:
	add	r0, pc, r0
	b	.LBB0_54
.LBB0_53:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_368
.LPC0_56:
	add	r0, pc, r0
.LBB0_54:
	ldr	r1, .LCPI0_369
.LPC0_58:
	add	r1, pc, r1
	bl	printf
	mov	r0, #159
	mov	r1, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_56
@ %bb.55:
	mov	r2, r0
	ldr	r0, .LCPI0_370
.LPC0_60:
	add	r0, pc, r0
	b	.LBB0_57
.LBB0_56:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_371
.LPC0_59:
	add	r0, pc, r0
.LBB0_57:
	ldr	r1, .LCPI0_372
.LPC0_61:
	add	r1, pc, r1
	bl	printf
	mov	r0, #159
	mov	r1, #77
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_59
@ %bb.58:
	mov	r2, r0
	ldr	r0, .LCPI0_373
.LPC0_63:
	add	r0, pc, r0
	b	.LBB0_60
.LBB0_59:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_374
.LPC0_62:
	add	r0, pc, r0
.LBB0_60:
	ldr	r1, .LCPI0_375
.LPC0_64:
	add	r1, pc, r1
	bl	printf
	mov	r0, #5
	add	r3, sp, #544
	str	r0, [sp, #544]
	mov	r0, #156
	mov	r1, #0
	mov	r2, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_62
@ %bb.61:
	mov	r2, r0
	ldr	r0, .LCPI0_376
.LPC0_66:
	add	r0, pc, r0
	b	.LBB0_63
.LBB0_62:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_377
.LPC0_65:
	add	r0, pc, r0
.LBB0_63:
	ldr	r1, .LCPI0_378
.LPC0_67:
	add	r1, pc, r1
	bl	printf
	add	r3, sp, #544
	mov	r0, #156
	mov	r1, #0
	mov	r2, #1
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_65
@ %bb.64:
	mov	r2, r0
	ldr	r0, .LCPI0_379
.LPC0_69:
	add	r0, pc, r0
	b	.LBB0_66
.LBB0_65:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_380
.LPC0_68:
	add	r0, pc, r0
.LBB0_66:
	ldr	r1, .LCPI0_381
.LPC0_70:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	add	r3, sp, #544
	str	r0, [sp, #544]
	mov	r0, #156
	mov	r1, #0
	mov	r2, #3
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_68
@ %bb.67:
	mov	r2, r0
	ldr	r0, .LCPI0_382
.LPC0_72:
	add	r0, pc, r0
	b	.LBB0_69
.LBB0_68:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_383
.LPC0_71:
	add	r0, pc, r0
.LBB0_69:
	ldr	r1, .LCPI0_384
.LPC0_73:
	add	r1, pc, r1
	bl	printf
	mov	r0, #157
	mov	r1, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_71
@ %bb.70:
	mov	r2, r0
	ldr	r0, .LCPI0_385
.LPC0_75:
	add	r0, pc, r0
	b	.LBB0_72
.LBB0_71:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_386
.LPC0_74:
	add	r0, pc, r0
.LBB0_72:
	ldr	r1, .LCPI0_387
.LPC0_76:
	add	r1, pc, r1
	bl	printf
	add	r4, sp, #24
	mov	r1, #0
	mov	r2, #64
	mov	r0, r4
	bl	memset
	mov	r0, #242
	mov	r1, #0
	mov	r2, #64
	mov	r3, r4
	bl	syscall
	cmp	r0, #0
	ldr	r2, [sp, #24]
	ldr	r0, .LCPI0_388
	mov	r1, #0
	movwgt	r1, #1
	cmp	r2, #0
.LPC0_77:
	add	r0, pc, r0
	movwne	r2, #1
	bl	printf
	mov	r0, #241
	mov	r1, #0
	mov	r2, #64
	mov	r3, r4
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_74
@ %bb.73:
	mov	r2, r0
	ldr	r0, .LCPI0_389
.LPC0_79:
	add	r0, pc, r0
	b	.LBB0_75
.LBB0_74:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_390
.LPC0_78:
	add	r0, pc, r0
.LBB0_75:
	ldr	r1, .LCPI0_391
.LPC0_80:
	add	r1, pc, r1
	bl	printf
	add	r4, sp, #24
	mov	r1, #0
	mov	r2, #64
	mov	r0, r4
	bl	memset
	mov	r0, #241
	mov	r1, #0
	mov	r2, #64
	mov	r3, r4
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_77
@ %bb.76:
	mov	r2, r0
	ldr	r0, .LCPI0_392
.LPC0_82:
	add	r0, pc, r0
	b	.LBB0_78
.LBB0_77:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_393
.LPC0_81:
	add	r0, pc, r0
.LBB0_78:
	ldr	r1, .LCPI0_394
.LPC0_83:
	add	r1, pc, r1
	bl	printf
	add	r3, sp, #24
	mov	r0, #242
	mov	r1, #0
	mov	r2, #3
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_80
@ %bb.79:
	mov	r2, r0
	ldr	r0, .LCPI0_395
.LPC0_85:
	add	r0, pc, r0
	b	.LBB0_81
.LBB0_80:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_396
.LPC0_84:
	add	r0, pc, r0
.LBB0_81:
	ldr	r1, .LCPI0_397
.LPC0_86:
	add	r1, pc, r1
	bl	printf
	movw	r0, #65535
	add	r1, sp, #712
	str	r0, [sp, #712]
	movw	r0, #345
	mov	r2, #0
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_83
@ %bb.82:
	mov	r2, r0
	ldr	r0, .LCPI0_398
.LPC0_88:
	add	r0, pc, r0
	b	.LBB0_84
.LBB0_83:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_399
.LPC0_87:
	add	r0, pc, r0
.LBB0_84:
	ldr	r1, .LCPI0_400
.LPC0_89:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #712]
	movw	r0, #65535
	mov	r4, #0
	cmp	r1, r0
	ldr	r0, .LCPI0_401
	mov	r1, #0
.LPC0_90:
	add	r0, pc, r0
	movwlo	r1, #1
	bl	printf
	strb	r4, [sp, #40]
	mov	r0, #172
	str	r4, [sp, #36]
	mov	r1, #15
	str	r4, [sp, #32]
	mov	r3, #0
	str	r4, [sp, #28]
	str	r4, [sp, #24]
	str	r4, [sp]
	str	r4, [sp, #4]
	ldr	r2, .LCPI0_402
.LPC0_91:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_86
@ %bb.85:
	mov	r2, r0
	ldr	r0, .LCPI0_403
.LPC0_93:
	add	r0, pc, r0
	b	.LBB0_87
.LBB0_86:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_404
.LPC0_92:
	add	r0, pc, r0
.LBB0_87:
	ldr	r1, .LCPI0_405
.LPC0_94:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	add	r2, sp, #24
	str	r0, [sp]
	mov	r1, #16
	str	r0, [sp, #4]
	mov	r0, #172
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_89
@ %bb.88:
	mov	r2, r0
	ldr	r0, .LCPI0_406
.LPC0_96:
	add	r0, pc, r0
	b	.LBB0_90
.LBB0_89:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_407
.LPC0_95:
	add	r0, pc, r0
.LBB0_90:
	ldr	r1, .LCPI0_408
.LPC0_97:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_409
	add	r1, sp, #24
.LPC0_98:
	add	r0, pc, r0
	bl	printf
	mov	r0, #5
	mov	r1, #1
	str	r0, [sp, #544]
	mov	r0, #0
	str	r0, [sp]
	mov	r2, #10
	str	r0, [sp, #4]
	mov	r0, #172
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_92
@ %bb.91:
	mov	r2, r0
	ldr	r0, .LCPI0_410
.LPC0_100:
	add	r0, pc, r0
	b	.LBB0_93
.LBB0_92:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_411
.LPC0_99:
	add	r0, pc, r0
.LBB0_93:
	ldr	r1, .LCPI0_412
.LPC0_101:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	add	r2, sp, #544
	str	r0, [sp]
	mov	r1, #2
	str	r0, [sp, #4]
	mov	r0, #172
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_95
@ %bb.94:
	mov	r2, r0
	ldr	r0, .LCPI0_413
.LPC0_103:
	add	r0, pc, r0
	b	.LBB0_96
.LBB0_95:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_414
.LPC0_102:
	add	r0, pc, r0
.LBB0_96:
	ldr	r1, .LCPI0_415
.LPC0_104:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #544]
	ldr	r0, .LCPI0_416
.LPC0_105:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	mov	r1, #38
	str	r0, [sp]
	mov	r2, #1
	str	r0, [sp, #4]
	mov	r0, #172
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_98
@ %bb.97:
	mov	r2, r0
	ldr	r0, .LCPI0_417
.LPC0_107:
	add	r0, pc, r0
	b	.LBB0_99
.LBB0_98:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_418
.LPC0_106:
	add	r0, pc, r0
.LBB0_99:
	ldr	r1, .LCPI0_419
.LPC0_108:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #39
	str	r0, [sp]
	mov	r2, #0
	str	r0, [sp, #4]
	mov	r0, #172
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_101
@ %bb.100:
	mov	r2, r0
	ldr	r0, .LCPI0_420
.LPC0_110:
	add	r0, pc, r0
	b	.LBB0_102
.LBB0_101:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_421
.LPC0_109:
	add	r0, pc, r0
.LBB0_102:
	ldr	r1, .LCPI0_422
.LPC0_111:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #30
	str	r0, [sp]
	mov	r2, #0
	str	r0, [sp, #4]
	mov	r0, #172
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_104
@ %bb.103:
	mov	r2, r0
	ldr	r0, .LCPI0_423
.LPC0_113:
	add	r0, pc, r0
	b	.LBB0_105
.LBB0_104:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_424
.LPC0_112:
	add	r0, pc, r0
.LBB0_105:
	ldr	r1, .LCPI0_425
.LPC0_114:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	movw	r1, #9999
	str	r0, [sp]
	mov	r2, #0
	str	r0, [sp, #4]
	mov	r0, #172
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_107
@ %bb.106:
	mov	r2, r0
	ldr	r0, .LCPI0_426
.LPC0_116:
	add	r0, pc, r0
	b	.LBB0_108
.LBB0_107:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_427
.LPC0_115:
	add	r0, pc, r0
.LBB0_108:
	ldr	r1, .LCPI0_428
.LPC0_117:
	add	r1, pc, r1
	bl	printf
	mov	r0, #136
	mvn	r1, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_110
@ %bb.109:
	mov	r2, r0
	ldr	r0, .LCPI0_429
.LPC0_119:
	add	r0, pc, r0
	b	.LBB0_111
.LBB0_110:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_430
.LPC0_118:
	add	r0, pc, r0
.LBB0_111:
	ldr	r1, .LCPI0_431
.LPC0_120:
	add	r1, pc, r1
	bl	printf
	mov	r5, #0
	mvn	r4, #0
	mov	r0, #0
	mov	r1, #8192
	mov	r2, #3
	mov	r3, #34
	strd	r4, r5, [sp]
	bl	mmap
	mov	r4, r0
	mov	r0, #4096
	mov	r1, #1
	mov	r2, r4
	strb	r1, [r2], r0
	add	lr, sp, #512
	add	r3, sp, #712
	mov	r0, #219
	strb	r1, [r2]
	mov	r1, r4
	mov	r2, #8192
	strh	r5, [lr, #200]
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_113
@ %bb.112:
	mov	r2, r0
	ldr	r0, .LCPI0_432
.LPC0_122:
	add	r0, pc, r0
	b	.LBB0_114
.LBB0_113:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_433
.LPC0_121:
	add	r0, pc, r0
.LBB0_114:
	ldr	r1, .LCPI0_434
.LPC0_123:
	add	r1, pc, r1
	bl	printf
	ldrb	r0, [sp, #712]
	ldrb	r2, [sp, #713]
	and	r1, r0, #1
	ldr	r0, .LCPI0_435
	and	r2, r2, #1
.LPC0_124:
	add	r0, pc, r0
	bl	printf
	add	r1, r4, #1
	add	r3, sp, #712
	mov	r0, #219
	mov	r2, #4096
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_116
@ %bb.115:
	mov	r2, r0
	ldr	r0, .LCPI0_436
.LPC0_126:
	add	r0, pc, r0
	b	.LBB0_117
.LBB0_116:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_437
.LPC0_125:
	add	r0, pc, r0
.LBB0_117:
	ldr	r1, .LCPI0_438
.LPC0_127:
	add	r1, pc, r1
	bl	printf
	movw	r0, #390
	mov	r1, r4
	mov	r2, #4096
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_119
@ %bb.118:
	mov	r2, r0
	ldr	r0, .LCPI0_439
.LPC0_129:
	add	r0, pc, r0
	b	.LBB0_120
.LBB0_119:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_440
.LPC0_128:
	add	r0, pc, r0
.LBB0_120:
	ldr	r1, .LCPI0_441
.LPC0_130:
	add	r1, pc, r1
	bl	printf
	mov	r0, #153
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_122
@ %bb.121:
	mov	r2, r0
	ldr	r0, .LCPI0_442
.LPC0_132:
	add	r0, pc, r0
	b	.LBB0_123
.LBB0_122:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_443
.LPC0_131:
	add	r0, pc, r0
.LBB0_123:
	ldr	r1, .LCPI0_444
.LPC0_133:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mov	r1, #8192
	bl	munmap
	ldr	r1, .LCPI0_445
	mov	r0, #10
.LPC0_134:
	add	r1, pc, r1
	bl	signal
	mov	r0, #0
	mov	r1, #512
	str	r0, [sp, #668]
	add	r2, sp, #664
	str	r0, [sp, #644]
	mov	r3, #0
	str	r0, [sp, #640]
	str	r0, [sp, #740]
	mov	r0, #9
	str	r0, [sp, #736]
	mov	r0, #8
	str	r1, [sp, #664]
	mov	r1, #0
	str	r0, [sp]
	mov	r0, #175
	bl	syscall
	add	r1, sp, #736
	mov	r0, #176
	mov	r2, #8
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_125
@ %bb.124:
	mov	r2, r0
	ldr	r0, .LCPI0_446
.LPC0_136:
	add	r0, pc, r0
	b	.LBB0_126
.LBB0_125:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_447
.LPC0_135:
	add	r0, pc, r0
.LBB0_126:
	ldr	r1, .LCPI0_448
.LPC0_137:
	add	r1, pc, r1
	bl	printf
	ldr	r2, [sp, #736]
	ldr	r3, [sp, #740]
	ldr	r0, .LCPI0_449
.LPC0_138:
	add	r0, pc, r0
	bl	printf
	bl	getpid
	mov	r1, r0
	mov	r0, #37
	mov	r2, #10
	bl	syscall
	add	r1, sp, #736
	mov	r0, #176
	mov	r2, #8
	bl	syscall
	ldr	r2, [sp, #736]
	ldr	r3, [sp, #740]
	ldr	r0, .LCPI0_450
.LPC0_139:
	ldr	r0, [pc, r0]
	str	r0, [sp]
	ldr	r0, .LCPI0_451
.LPC0_140:
	add	r0, pc, r0
	bl	printf
	add	r6, sp, #640
	mov	r0, #179
	mov	r2, #8
	mov	r1, r6
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_128
@ %bb.127:
	mov	r2, r0
	ldr	r0, .LCPI0_452
.LPC0_142:
	add	r0, pc, r0
	b	.LBB0_129
.LBB0_128:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_453
.LPC0_141:
	add	r0, pc, r0
.LBB0_129:
	ldr	r1, .LCPI0_454
.LPC0_143:
	add	r1, pc, r1
	bl	printf
	ldr	r1, .LCPI0_455
.LPC0_144:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI0_456
.LPC0_145:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_457
	mov	r5, #0
.LPC0_146:
	add	r0, pc, r0
	str	r5, [r0]
	bl	getpid
	mov	r1, r0
	mov	r0, #37
	mov	r2, #10
	bl	syscall
	add	r4, sp, #24
	mov	r1, #0
	mov	r2, #128
	mov	r0, r4
	bl	memset
	mov	r0, #8
	add	r1, sp, #664
	add	r3, sp, #544
	str	r0, [sp]
	movw	r0, #421
	mov	r2, r4
	str	r5, [sp, #556]
	str	r5, [sp, #552]
	str	r5, [sp, #548]
	str	r5, [sp, #544]
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_131
@ %bb.130:
	mov	r2, r0
	ldr	r0, .LCPI0_458
.LPC0_148:
	add	r0, pc, r0
	b	.LBB0_132
.LBB0_131:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_459
.LPC0_147:
	add	r0, pc, r0
.LBB0_132:
	ldr	r1, .LCPI0_460
.LPC0_149:
	add	r1, pc, r1
	bl	printf
	ldr	r4, [sp, #24]
	ldr	r5, [sp, #36]
	bl	getpid
	ldr	r3, .LCPI0_461
	sub	r0, r5, r0
	clz	r0, r0
	mov	r1, r4
	lsr	r2, r0, #5
.LPC0_150:
	ldr	r3, [pc, r3]
	ldr	r0, .LCPI0_462
.LPC0_151:
	add	r0, pc, r0
	bl	printf
	mov	r0, #8
	add	r1, sp, #664
	add	r2, sp, #24
	add	r3, sp, #544
	str	r0, [sp]
	movw	r0, #421
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_134
@ %bb.133:
	mov	r2, r0
	ldr	r0, .LCPI0_463
.LPC0_153:
	add	r0, pc, r0
	b	.LBB0_135
.LBB0_134:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_464
.LPC0_152:
	add	r0, pc, r0
.LBB0_135:
	ldr	r1, .LCPI0_465
.LPC0_154:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #65536
	str	r1, [sp, #720]
	add	r1, sp, #712
	str	r0, [sp, #716]
	add	r2, sp, #688
	ldr	r4, .LCPI0_466
	str	r0, [sp, #696]
	str	r0, [sp, #692]
.LPC0_155:
	add	r4, pc, r4
	str	r0, [sp, #688]
	mov	r0, #186
	str	r4, [sp, #712]
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_141
@ %bb.136:
	mov	r2, r0
	ldr	r0, .LCPI0_467
.LPC0_157:
	add	r0, pc, r0
	b	.LBB0_142
	.p2align	2
@ %bb.137:
.LCPI0_311:
	.long	.L.str.12-(.LPC0_1+8)
	.p2align	2
@ %bb.138:
.LCPI0_312:
	.long	.L.str.11-(.LPC0_0+8)
	.p2align	2
@ %bb.139:
.LCPI0_313:
	.long	.L.str-(.LPC0_2+8)
	.p2align	2
@ %bb.140:
.LCPI0_314:
	.long	.L.str.1-(.LPC0_3+8)
	.p2align	2
.LBB0_141:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_468
.LPC0_156:
	add	r0, pc, r0
.LBB0_142:
	ldr	r1, .LCPI0_469
.LPC0_158:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #692]
	ldr	r0, .LCPI0_470
.LPC0_159:
	add	r0, pc, r0
	bl	printf
	add	r2, sp, #688
	mov	r0, #186
	mov	r1, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_150
@ %bb.143:
	mov	r2, r0
	ldr	r0, .LCPI0_471
.LPC0_161:
	add	r0, pc, r0
	b	.LBB0_151
	.p2align	2
@ %bb.144:
.LCPI0_315:
	.long	.L.str.12-(.LPC0_5+8)
	.p2align	2
@ %bb.145:
.LCPI0_316:
	.long	.L.str.11-(.LPC0_4+8)
	.p2align	2
@ %bb.146:
.LCPI0_317:
	.long	.L.str.2-(.LPC0_6+8)
	.p2align	2
@ %bb.147:
.LCPI0_318:
	.long	.L.str.12-(.LPC0_8+8)
	.p2align	2
@ %bb.148:
.LCPI0_319:
	.long	.L.str.11-(.LPC0_7+8)
	.p2align	2
@ %bb.149:
.LCPI0_320:
	.long	.L.str.3-(.LPC0_9+8)
	.p2align	2
.LBB0_150:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_472
.LPC0_160:
	add	r0, pc, r0
.LBB0_151:
	ldr	r1, .LCPI0_473
.LPC0_162:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #688]
	ldr	r2, [sp, #696]
	sub	r0, r0, r4
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_474
.LPC0_163:
	add	r0, pc, r0
	bl	printf
	bl	fork
	cmp	r0, #0
	beq	.LBB0_445
@ %bb.152:
	mov	r4, r0
	mov	r1, #0
	mov	r0, #4
	add	r3, sp, #24
	strd	r0, r1, [sp]
	mov	r0, #280
	mov	r1, #1
	mov	r2, r4
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_160
@ %bb.153:
	mov	r2, r0
	ldr	r0, .LCPI0_475
.LPC0_165:
	add	r0, pc, r0
	b	.LBB0_161
	.p2align	2
@ %bb.154:
.LCPI0_321:
	.long	.L.str.12-(.LPC0_11+8)
	.p2align	2
@ %bb.155:
.LCPI0_322:
	.long	.L.str.11-(.LPC0_10+8)
	.p2align	2
@ %bb.156:
.LCPI0_323:
	.long	.L.str.4-(.LPC0_12+8)
	.p2align	2
@ %bb.157:
.LCPI0_324:
	.long	.L.str.12-(.LPC0_14+8)
	.p2align	2
@ %bb.158:
.LCPI0_325:
	.long	.L.str.11-(.LPC0_13+8)
	.p2align	2
@ %bb.159:
.LCPI0_326:
	.long	.L.str.5-(.LPC0_15+8)
	.p2align	2
.LBB0_160:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_476
.LPC0_164:
	add	r0, pc, r0
.LBB0_161:
	ldr	r1, .LCPI0_477
.LPC0_166:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #36]
	ldr	r3, [sp, #44]
	sub	r0, r0, r4
	str	r3, [sp]
	clz	r0, r0
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #32]
	lsr	r3, r0, #5
	ldr	r0, .LCPI0_478
.LPC0_167:
	add	r0, pc, r0
	bl	printf
	mov	r1, #0
	mov	r0, #4
	add	r3, sp, #24
	strd	r0, r1, [sp]
	mov	r0, #280
	mov	r2, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_169
@ %bb.162:
	mov	r2, r0
	ldr	r0, .LCPI0_479
.LPC0_169:
	add	r0, pc, r0
	b	.LBB0_170
	.p2align	2
@ %bb.163:
.LCPI0_327:
	.long	.L.str.12-(.LPC0_17+8)
	.p2align	2
@ %bb.164:
.LCPI0_328:
	.long	.L.str.11-(.LPC0_16+8)
	.p2align	2
@ %bb.165:
.LCPI0_329:
	.long	.L.str.6-(.LPC0_18+8)
	.p2align	2
@ %bb.166:
.LCPI0_330:
	.long	.L.str.12-(.LPC0_20+8)
	.p2align	2
@ %bb.167:
.LCPI0_331:
	.long	.L.str.11-(.LPC0_19+8)
	.p2align	2
@ %bb.168:
.LCPI0_332:
	.long	.L.str.7-(.LPC0_21+8)
	.p2align	2
.LBB0_169:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_480
.LPC0_168:
	add	r0, pc, r0
.LBB0_170:
	ldr	r1, .LCPI0_481
.LPC0_170:
	add	r1, pc, r1
	bl	printf
	ldr	r4, .LCPI0_482
	mov	r1, #448
.LPC0_171:
	add	r4, pc, r4
	mov	r0, r4
	bl	mkdir
	mov	r0, r4
	bl	chdir
	mov	r0, #0
	mvn	r1, #99
	str	r0, [sp]
	mov	r0, #324
	ldr	r2, .LCPI0_483
	movw	r3, #33152
.LPC0_172:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_176
@ %bb.171:
	mov	r2, r0
	ldr	r0, .LCPI0_484
.LPC0_174:
	add	r0, pc, r0
	b	.LBB0_177
	.p2align	2
@ %bb.172:
.LCPI0_333:
	.long	.L__const._ZL6peoplev.sets-(.LPC0_22+8)
	.p2align	2
@ %bb.173:
.LCPI0_334:
	.long	.L.str.12-(.LPC0_24+8)
	.p2align	2
@ %bb.174:
.LCPI0_335:
	.long	.L.str.11-(.LPC0_23+8)
	.p2align	2
@ %bb.175:
.LCPI0_336:
	.long	.L.str.8-(.LPC0_25+8)
	.p2align	2
.LBB0_176:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_485
.LPC0_173:
	add	r0, pc, r0
.LBB0_177:
	ldr	r1, .LCPI0_486
.LPC0_175:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mvn	r1, #99
	str	r0, [sp]
	mov	r0, #324
	ldr	r2, .LCPI0_487
	movw	r3, #33152
.LPC0_176:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_184
@ %bb.178:
	mov	r2, r0
	ldr	r0, .LCPI0_488
.LPC0_178:
	add	r0, pc, r0
	b	.LBB0_185
	.p2align	2
@ %bb.179:
.LCPI0_337:
	.long	.L.str.9-(.LPC0_26+8)
	.p2align	2
@ %bb.180:
.LCPI0_338:
	.long	.L.str.12-(.LPC0_28+8)
	.p2align	2
@ %bb.181:
.LCPI0_339:
	.long	.L.str.11-(.LPC0_27+8)
	.p2align	2
@ %bb.182:
.LCPI0_340:
	.long	.L.str.8-(.LPC0_29+8)
	.p2align	2
@ %bb.183:
.LCPI0_341:
	.long	.L.str.10-(.LPC0_30+8)
	.p2align	2
.LBB0_184:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_489
.LPC0_177:
	add	r0, pc, r0
.LBB0_185:
	ldr	r1, .LCPI0_490
.LPC0_179:
	add	r1, pc, r1
	bl	printf
	movw	r0, #259
	mvn	r1, #99
	str	r0, [sp]
	mov	r0, #324
	ldr	r2, .LCPI0_491
	mov	r3, #8576
.LPC0_180:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_190
@ %bb.186:
	mov	r2, r0
	ldr	r0, .LCPI0_492
.LPC0_182:
	add	r0, pc, r0
	b	.LBB0_191
	.p2align	2
@ %bb.187:
.LCPI0_342:
	.long	.L.str.12-(.LPC0_32+8)
	.p2align	2
@ %bb.188:
.LCPI0_343:
	.long	.L.str.11-(.LPC0_31+8)
	.p2align	2
@ %bb.189:
.LCPI0_344:
	.long	.L.str.13-(.LPC0_33+8)
	.p2align	2
.LBB0_190:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_493
.LPC0_181:
	add	r0, pc, r0
.LBB0_191:
	ldr	r1, .LCPI0_494
.LPC0_183:
	add	r1, pc, r1
	bl	printf
	bl	getuid
	mov	r3, r0
	mov	r1, #0
	mvn	r0, #0
	strd	r0, r1, [sp]
	movw	r0, #325
	ldr	r2, .LCPI0_495
	mvn	r1, #99
.LPC0_184:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_199
@ %bb.192:
	mov	r2, r0
	ldr	r0, .LCPI0_496
.LPC0_186:
	add	r0, pc, r0
	b	.LBB0_200
	.p2align	2
@ %bb.193:
.LCPI0_345:
	.long	.L.str.12-(.LPC0_35+8)
	.p2align	2
@ %bb.194:
.LCPI0_346:
	.long	.L.str.11-(.LPC0_34+8)
	.p2align	2
@ %bb.195:
.LCPI0_347:
	.long	.L.str.14-(.LPC0_36+8)
	.p2align	2
@ %bb.196:
.LCPI0_348:
	.long	.L.str.12-(.LPC0_38+8)
	.p2align	2
@ %bb.197:
.LCPI0_349:
	.long	.L.str.11-(.LPC0_37+8)
	.p2align	2
@ %bb.198:
.LCPI0_350:
	.long	.L.str.13-(.LPC0_39+8)
	.p2align	2
.LBB0_199:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_497
.LPC0_185:
	add	r0, pc, r0
.LBB0_200:
	ldr	r1, .LCPI0_498
.LPC0_187:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mvn	r1, #99
	str	r0, [sp]
	mov	r3, #0
	str	r0, [sp, #4]
	movw	r0, #325
	ldr	r2, .LCPI0_188
.LPC0_188:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_205
@ %bb.201:
	mov	r2, r0
	ldr	r0, .LCPI0_190
.LPC0_190:
	add	r0, pc, r0
	b	.LBB0_206
	.p2align	2
@ %bb.202:
.LCPI0_351:
	.long	.L.str.12-(.LPC0_41+8)
	.p2align	2
@ %bb.203:
.LCPI0_352:
	.long	.L.str.11-(.LPC0_40+8)
	.p2align	2
@ %bb.204:
.LCPI0_353:
	.long	.L.str.14-(.LPC0_42+8)
	.p2align	2
.LBB0_205:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_189
.LPC0_189:
	add	r0, pc, r0
.LBB0_206:
	ldr	r1, .LCPI0_191
.LPC0_191:
	add	r1, pc, r1
	bl	printf
	mov	r1, #0
	mvn	r0, #0
	strd	r0, r1, [sp]
	movw	r0, #325
	ldr	r2, .LCPI0_192
	mvn	r1, #99
	mvn	r3, #0
.LPC0_192:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_215
@ %bb.207:
	mov	r2, r0
	ldr	r0, .LCPI0_194
.LPC0_194:
	add	r0, pc, r0
	b	.LBB0_216
	.p2align	2
@ %bb.208:
.LCPI0_354:
	.long	.L.str.12-(.LPC0_44+8)
	.p2align	2
@ %bb.209:
.LCPI0_355:
	.long	.L.str.11-(.LPC0_43+8)
	.p2align	2
@ %bb.210:
.LCPI0_356:
	.long	.L.str.14-(.LPC0_45+8)
	.p2align	2
@ %bb.211:
.LCPI0_357:
	.long	.L.str.12-(.LPC0_47+8)
	.p2align	2
@ %bb.212:
.LCPI0_358:
	.long	.L.str.11-(.LPC0_46+8)
	.p2align	2
@ %bb.213:
.LCPI0_359:
	.long	.L.str.15-(.LPC0_48+8)
	.p2align	2
@ %bb.214:
.LCPI0_360:
	.long	.L.str.12-(.LPC0_50+8)
	.p2align	2
.LBB0_215:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_193
.LPC0_193:
	add	r0, pc, r0
.LBB0_216:
	ldr	r1, .LCPI0_195
.LPC0_195:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_196
	mov	r1, #2
.LPC0_196:
	add	r0, pc, r0
	bl	open
	ldr	r1, .LCPI0_197
	mov	r2, #10
	mov	r5, r0
.LPC0_197:
	add	r1, pc, r1
	bl	write
	mov	r1, #4
	mov	r0, #0
	strd	r0, r1, [sp]
	mov	r0, #225
	mov	r1, r5
	mov	r2, #0
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_224
@ %bb.217:
	mov	r2, r0
	ldr	r0, .LCPI0_199
.LPC0_199:
	add	r0, pc, r0
	b	.LBB0_225
	.p2align	2
@ %bb.218:
.LCPI0_361:
	.long	.L.str.11-(.LPC0_49+8)
	.p2align	2
@ %bb.219:
.LCPI0_362:
	.long	.L.str.16-(.LPC0_51+8)
	.p2align	2
@ %bb.220:
.LCPI0_363:
	.long	.L.str.17-(.LPC0_52+8)
	.p2align	2
@ %bb.221:
.LCPI0_364:
	.long	.L.str.12-(.LPC0_54+8)
	.p2align	2
@ %bb.222:
.LCPI0_365:
	.long	.L.str.11-(.LPC0_53+8)
	.p2align	2
@ %bb.223:
.LCPI0_366:
	.long	.L.str.18-(.LPC0_55+8)
	.p2align	2
.LBB0_224:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_198
.LPC0_198:
	add	r0, pc, r0
.LBB0_225:
	ldr	r1, .LCPI0_200
.LPC0_200:
	add	r1, pc, r1
	bl	printf
	mov	r1, #4
	mov	r0, #0
	strd	r0, r1, [sp]
	mov	r0, #225
	mov	r1, #99
	mov	r2, #0
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_231
@ %bb.226:
	mov	r2, r0
	ldr	r0, .LCPI0_202
.LPC0_202:
	add	r0, pc, r0
	b	.LBB0_232
	.p2align	2
@ %bb.227:
.LCPI0_367:
	.long	.L.str.12-(.LPC0_57+8)
	.p2align	2
@ %bb.228:
.LCPI0_368:
	.long	.L.str.11-(.LPC0_56+8)
	.p2align	2
@ %bb.229:
.LCPI0_369:
	.long	.L.str.19-(.LPC0_58+8)
	.p2align	2
@ %bb.230:
.LCPI0_370:
	.long	.L.str.12-(.LPC0_60+8)
	.p2align	2
.LBB0_231:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_201
.LPC0_201:
	add	r0, pc, r0
.LBB0_232:
	ldr	r1, .LCPI0_203
.LPC0_203:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #20
	stm	sp, {r0, r1}
	mov	r1, r5
	mov	r2, #0
	str	r0, [sp, #8]
	mov	r0, #352
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_240
@ %bb.233:
	mov	r2, r0
	ldr	r0, .LCPI0_205
.LPC0_205:
	add	r0, pc, r0
	b	.LBB0_241
	.p2align	2
@ %bb.234:
.LCPI0_371:
	.long	.L.str.11-(.LPC0_59+8)
	.p2align	2
@ %bb.235:
.LCPI0_372:
	.long	.L.str.18-(.LPC0_61+8)
	.p2align	2
@ %bb.236:
.LCPI0_373:
	.long	.L.str.12-(.LPC0_63+8)
	.p2align	2
@ %bb.237:
.LCPI0_374:
	.long	.L.str.11-(.LPC0_62+8)
	.p2align	2
@ %bb.238:
.LCPI0_375:
	.long	.L.str.18-(.LPC0_64+8)
	.p2align	2
@ %bb.239:
.LCPI0_376:
	.long	.L.str.12-(.LPC0_66+8)
	.p2align	2
.LBB0_240:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_204
.LPC0_204:
	add	r0, pc, r0
.LBB0_241:
	ldr	r1, .LCPI0_206
.LPC0_206:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #544
	mov	r0, r5
	bl	fstat
	ldr	r1, [sp, #588]
	ldr	r0, .LCPI0_207
.LPC0_207:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	mov	r1, #3
	stm	sp, {r0, r1}
	mov	r1, r5
	mov	r2, #3
	str	r0, [sp, #8]
	mov	r0, #352
	mov	r3, #2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_248
@ %bb.242:
	mov	r2, r0
	ldr	r0, .LCPI0_209
.LPC0_209:
	add	r0, pc, r0
	b	.LBB0_249
	.p2align	2
@ %bb.243:
.LCPI0_377:
	.long	.L.str.11-(.LPC0_65+8)
	.p2align	2
@ %bb.244:
.LCPI0_378:
	.long	.L.str.20-(.LPC0_67+8)
	.p2align	2
@ %bb.245:
.LCPI0_379:
	.long	.L.str.12-(.LPC0_69+8)
	.p2align	2
@ %bb.246:
.LCPI0_380:
	.long	.L.str.11-(.LPC0_68+8)
	.p2align	2
@ %bb.247:
.LCPI0_381:
	.long	.L.str.20-(.LPC0_70+8)
	.p2align	2
.LBB0_248:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_208
.LPC0_208:
	add	r0, pc, r0
.LBB0_249:
	ldr	r1, .LCPI0_210
.LPC0_210:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #50
	stm	sp, {r0, r1}
	mov	r1, r5
	mov	r2, #1
	str	r0, [sp, #8]
	mov	r0, #352
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_254
@ %bb.250:
	mov	r2, r0
	ldr	r0, .LCPI0_212
.LPC0_212:
	add	r0, pc, r0
	b	.LBB0_255
	.p2align	2
@ %bb.251:
.LCPI0_382:
	.long	.L.str.12-(.LPC0_72+8)
	.p2align	2
@ %bb.252:
.LCPI0_383:
	.long	.L.str.11-(.LPC0_71+8)
	.p2align	2
@ %bb.253:
.LCPI0_384:
	.long	.L.str.20-(.LPC0_73+8)
	.p2align	2
.LBB0_254:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_211
.LPC0_211:
	add	r0, pc, r0
.LBB0_255:
	ldr	r1, .LCPI0_213
.LPC0_213:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #5
	stm	sp, {r0, r1}
	mov	r1, r5
	mov	r2, #2
	str	r0, [sp, #8]
	mov	r0, #352
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_261
@ %bb.256:
	mov	r2, r0
	ldr	r0, .LCPI0_215
.LPC0_215:
	add	r0, pc, r0
	b	.LBB0_262
	.p2align	2
@ %bb.257:
.LCPI0_385:
	.long	.L.str.12-(.LPC0_75+8)
	.p2align	2
@ %bb.258:
.LCPI0_386:
	.long	.L.str.11-(.LPC0_74+8)
	.p2align	2
@ %bb.259:
.LCPI0_387:
	.long	.L.str.15-(.LPC0_76+8)
	.p2align	2
@ %bb.260:
.LCPI0_388:
	.long	.L.str.21-(.LPC0_77+8)
	.p2align	2
.LBB0_261:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_214
.LPC0_214:
	add	r0, pc, r0
.LBB0_262:
	ldr	r1, .LCPI0_216
.LPC0_216:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, r5
	str	r0, [sp]
	mov	r2, #0
	str	r0, [sp, #4]
	mov	r3, #0
	str	r0, [sp, #8]
	mov	r0, #352
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_267
@ %bb.263:
	mov	r2, r0
	ldr	r0, .LCPI0_218
.LPC0_218:
	add	r0, pc, r0
	b	.LBB0_268
	.p2align	2
@ %bb.264:
.LCPI0_389:
	.long	.L.str.12-(.LPC0_79+8)
	.p2align	2
@ %bb.265:
.LCPI0_390:
	.long	.L.str.11-(.LPC0_78+8)
	.p2align	2
@ %bb.266:
.LCPI0_391:
	.long	.L.str.22-(.LPC0_80+8)
	.p2align	2
.LBB0_267:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_217
.LPC0_217:
	add	r0, pc, r0
.LBB0_268:
	ldr	r1, .LCPI0_219
.LPC0_219:
	add	r1, pc, r1
	bl	printf
	mov	r0, #5
	mov	r1, #0
	str	r0, [sp, #700]
	mov	r0, #3
	str	r0, [sp, #692]
	mov	r0, #1
	add	r2, sp, #688
	strd	r0, r1, [sp]
	str	r1, [sp, #540]
	movw	r0, #361
	str	r1, [sp, #644]
	mov	r3, #2
	str	r1, [sp, #640]
	mov	r1, r5
	add	r4, sp, #540
	str	r6, [sp, #696]
	str	r4, [sp, #688]
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_276
@ %bb.269:
	mov	r2, r0
	ldr	r0, .LCPI0_221
.LPC0_221:
	add	r0, pc, r0
	b	.LBB0_277
	.p2align	2
@ %bb.270:
.LCPI0_392:
	.long	.L.str.12-(.LPC0_82+8)
	.p2align	2
@ %bb.271:
.LCPI0_393:
	.long	.L.str.11-(.LPC0_81+8)
	.p2align	2
@ %bb.272:
.LCPI0_394:
	.long	.L.str.22-(.LPC0_83+8)
	.p2align	2
@ %bb.273:
.LCPI0_395:
	.long	.L.str.12-(.LPC0_85+8)
	.p2align	2
@ %bb.274:
.LCPI0_396:
	.long	.L.str.11-(.LPC0_84+8)
	.p2align	2
@ %bb.275:
.LCPI0_397:
	.long	.L.str.23-(.LPC0_86+8)
	.p2align	2
.LBB0_276:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_220
.LPC0_220:
	add	r0, pc, r0
.LBB0_277:
	ldr	r1, .LCPI0_222
.LPC0_222:
	add	r1, pc, r1
	bl	printf
	orr	r0, r6, #1
	str	r0, [sp]
	ldrb	r1, [sp, #540]
	orr	r3, r4, #2
	ldrb	r2, [sp, #541]
	ldr	r0, .LCPI0_223
.LPC0_223:
	add	r0, pc, r0
	bl	printf
	mvn	r0, #0
	add	r2, sp, #688
	str	r0, [sp]
	mov	r1, r5
	str	r0, [sp, #4]
	movw	r0, #361
	mov	r3, #2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_283
@ %bb.278:
	mov	r2, r0
	ldr	r0, .LCPI0_225
.LPC0_225:
	add	r0, pc, r0
	b	.LBB0_284
	.p2align	2
@ %bb.279:
.LCPI0_398:
	.long	.L.str.12-(.LPC0_88+8)
	.p2align	2
@ %bb.280:
.LCPI0_399:
	.long	.L.str.11-(.LPC0_87+8)
	.p2align	2
@ %bb.281:
.LCPI0_400:
	.long	.L.str.24-(.LPC0_89+8)
	.p2align	2
@ %bb.282:
.LCPI0_401:
	.long	.L.str.25-(.LPC0_90+8)
	.p2align	2
.LBB0_283:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_224
.LPC0_224:
	add	r0, pc, r0
.LBB0_284:
	ldr	r1, .LCPI0_226
.LPC0_226:
	add	r1, pc, r1
	bl	printf
	mov	r0, r5
	mov	r1, #6
	mov	r2, #0
	mov	r4, #0
	bl	lseek
	mvn	r0, #0
	add	r2, sp, #688
	str	r0, [sp]
	mov	r1, r5
	stmib	sp, {r0, r4}
	mov	r0, #392
	mov	r3, #1
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_294
@ %bb.285:
	mov	r2, r0
	ldr	r0, .LCPI0_228
.LPC0_228:
	add	r0, pc, r0
	b	.LBB0_295
	.p2align	2
@ %bb.286:
.LCPI0_402:
	.long	.L.str.27-(.LPC0_91+8)
	.p2align	2
@ %bb.287:
.LCPI0_403:
	.long	.L.str.12-(.LPC0_93+8)
	.p2align	2
@ %bb.288:
.LCPI0_404:
	.long	.L.str.11-(.LPC0_92+8)
	.p2align	2
@ %bb.289:
.LCPI0_405:
	.long	.L.str.26-(.LPC0_94+8)
	.p2align	2
@ %bb.290:
.LCPI0_406:
	.long	.L.str.12-(.LPC0_96+8)
	.p2align	2
@ %bb.291:
.LCPI0_407:
	.long	.L.str.11-(.LPC0_95+8)
	.p2align	2
@ %bb.292:
.LCPI0_408:
	.long	.L.str.26-(.LPC0_97+8)
	.p2align	2
@ %bb.293:
.LCPI0_409:
	.long	.L.str.28-(.LPC0_98+8)
	.p2align	2
.LBB0_294:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_227
.LPC0_227:
	add	r0, pc, r0
.LBB0_295:
	ldr	r1, .LCPI0_229
.LPC0_229:
	add	r1, pc, r1
	bl	printf
	mov	r0, r5
	mov	r1, #0
	mov	r2, #1
	mov	r4, #0
	bl	lseek
	mov	r2, r0
	ldr	r0, .LCPI0_230
	add	r1, sp, #540
.LPC0_230:
	add	r0, pc, r0
	bl	printf
	mov	r0, #120
	add	r2, sp, #688
	strb	r0, [sp, #540]
	movw	r0, #393
	mov	r1, r5
	mov	r3, #1
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_300
@ %bb.296:
	mov	r2, r0
	ldr	r0, .LCPI0_232
.LPC0_232:
	add	r0, pc, r0
	b	.LBB0_301
	.p2align	2
@ %bb.297:
.LCPI0_410:
	.long	.L.str.12-(.LPC0_100+8)
	.p2align	2
@ %bb.298:
.LCPI0_411:
	.long	.L.str.11-(.LPC0_99+8)
	.p2align	2
@ %bb.299:
.LCPI0_412:
	.long	.L.str.26-(.LPC0_101+8)
	.p2align	2
.LBB0_300:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_231
.LPC0_231:
	add	r0, pc, r0
.LBB0_301:
	ldr	r1, .LCPI0_233
.LPC0_233:
	add	r1, pc, r1
	bl	printf
	mov	r0, r5
	mov	r1, #0
	mov	r2, #1
	bl	lseek
	mov	r1, r0
	ldr	r0, .LCPI0_234
.LPC0_234:
	add	r0, pc, r0
	bl	printf
	mov	r0, #8
	add	r3, sp, #736
	str	r0, [sp]
	mov	r0, #229
	ldr	r1, .LCPI0_235
	ldr	r2, .LCPI0_236
.LPC0_235:
	add	r1, pc, r1
.LPC0_236:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_307
@ %bb.302:
	mov	r2, r0
	ldr	r0, .LCPI0_238
.LPC0_238:
	add	r0, pc, r0
	b	.LBB0_308
	.p2align	2
@ %bb.303:
.LCPI0_413:
	.long	.L.str.12-(.LPC0_103+8)
	.p2align	2
@ %bb.304:
.LCPI0_414:
	.long	.L.str.11-(.LPC0_102+8)
	.p2align	2
@ %bb.305:
.LCPI0_415:
	.long	.L.str.26-(.LPC0_104+8)
	.p2align	2
@ %bb.306:
.LCPI0_416:
	.long	.L.str.29-(.LPC0_105+8)
	.p2align	2
.LBB0_307:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_237
.LPC0_237:
	add	r0, pc, r0
.LBB0_308:
	ldr	r1, .LCPI0_239
.LPC0_239:
	add	r1, pc, r1
	bl	printf
	add	r2, sp, #736
	mov	r0, #234
	mov	r1, r5
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_317
@ %bb.309:
	mov	r2, r0
	ldr	r0, .LCPI0_241
.LPC0_241:
	add	r0, pc, r0
	b	.LBB0_318
	.p2align	2
@ %bb.310:
.LCPI0_417:
	.long	.L.str.12-(.LPC0_107+8)
	.p2align	2
@ %bb.311:
.LCPI0_418:
	.long	.L.str.11-(.LPC0_106+8)
	.p2align	2
@ %bb.312:
.LCPI0_419:
	.long	.L.str.26-(.LPC0_108+8)
	.p2align	2
@ %bb.313:
.LCPI0_420:
	.long	.L.str.12-(.LPC0_110+8)
	.p2align	2
@ %bb.314:
.LCPI0_421:
	.long	.L.str.11-(.LPC0_109+8)
	.p2align	2
@ %bb.315:
.LCPI0_422:
	.long	.L.str.26-(.LPC0_111+8)
	.p2align	2
@ %bb.316:
.LCPI0_423:
	.long	.L.str.12-(.LPC0_113+8)
	.p2align	2
.LBB0_317:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_240
.LPC0_240:
	add	r0, pc, r0
.LBB0_318:
	ldr	r1, .LCPI0_242
.LPC0_242:
	add	r1, pc, r1
	bl	printf
	mov	r4, #0
	mov	r0, #24
	str	r0, [sp]
	add	r7, sp, #712
	str	r4, [sp, #732]
	movw	r0, #437
	str	r4, [sp, #728]
	mvn	r1, #99
	str	r4, [sp, #724]
	mov	r3, r7
	str	r4, [sp, #720]
	str	r4, [sp, #716]
	str	r4, [sp, #712]
	ldr	r6, .LCPI0_243
.LPC0_243:
	add	r6, pc, r6
	mov	r2, r6
	bl	syscall
	cmp	r0, r5
	ldr	r0, .LCPI0_244
	movwgt	r4, #1
.LPC0_244:
	add	r0, pc, r0
	mov	r1, r4
	bl	printf
	mov	r0, #8
	mvn	r1, #99
	str	r0, [sp]
	movw	r0, #437
	mov	r2, r6
	mov	r3, r7
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_325
@ %bb.319:
	mov	r2, r0
	ldr	r0, .LCPI0_246
.LPC0_246:
	add	r0, pc, r0
	b	.LBB0_326
	.p2align	2
@ %bb.320:
.LCPI0_424:
	.long	.L.str.11-(.LPC0_112+8)
	.p2align	2
@ %bb.321:
.LCPI0_425:
	.long	.L.str.26-(.LPC0_114+8)
	.p2align	2
@ %bb.322:
.LCPI0_426:
	.long	.L.str.12-(.LPC0_116+8)
	.p2align	2
@ %bb.323:
.LCPI0_427:
	.long	.L.str.11-(.LPC0_115+8)
	.p2align	2
@ %bb.324:
.LCPI0_428:
	.long	.L.str.26-(.LPC0_117+8)
	.p2align	2
.LBB0_325:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_245
.LPC0_245:
	add	r0, pc, r0
.LBB0_326:
	ldr	r1, .LCPI0_247
.LPC0_247:
	add	r1, pc, r1
	bl	printf
	mov	r0, r5
	bl	dup
	mov	r4, r0
	mov	r0, r5
	bl	dup
	mov	r2, r0
	mov	r0, #436
	mov	r1, r4
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_331
@ %bb.327:
	mov	r2, r0
	ldr	r0, .LCPI0_249
.LPC0_249:
	add	r0, pc, r0
	b	.LBB0_332
	.p2align	2
@ %bb.328:
.LCPI0_429:
	.long	.L.str.12-(.LPC0_119+8)
	.p2align	2
@ %bb.329:
.LCPI0_430:
	.long	.L.str.11-(.LPC0_118+8)
	.p2align	2
@ %bb.330:
.LCPI0_431:
	.long	.L.str.30-(.LPC0_120+8)
	.p2align	2
.LBB0_331:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_248
.LPC0_248:
	add	r0, pc, r0
.LBB0_332:
	ldr	r1, .LCPI0_250
.LPC0_250:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mov	r1, #1
	bl	fcntl
	cmn	r0, #1
	ble	.LBB0_334
@ %bb.333:
	mov	r2, r0
	ldr	r0, .LCPI0_252
.LPC0_252:
	add	r0, pc, r0
	b	.LBB0_335
.LBB0_334:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_251
.LPC0_251:
	add	r0, pc, r0
.LBB0_335:
	ldr	r1, .LCPI0_253
.LPC0_253:
	add	r1, pc, r1
	bl	printf
	mov	r0, #436
	mov	r1, #9
	mov	r2, #8
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_341
@ %bb.336:
	mov	r2, r0
	ldr	r0, .LCPI0_255
.LPC0_255:
	add	r0, pc, r0
	b	.LBB0_342
	.p2align	2
@ %bb.337:
.LCPI0_432:
	.long	.L.str.12-(.LPC0_122+8)
	.p2align	2
@ %bb.338:
.LCPI0_433:
	.long	.L.str.11-(.LPC0_121+8)
	.p2align	2
@ %bb.339:
.LCPI0_434:
	.long	.L.str.31-(.LPC0_123+8)
	.p2align	2
@ %bb.340:
.LCPI0_435:
	.long	.L.str.32-(.LPC0_124+8)
	.p2align	2
.LBB0_341:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_254
.LPC0_254:
	add	r0, pc, r0
.LBB0_342:
	ldr	r1, .LCPI0_256
.LPC0_256:
	add	r1, pc, r1
	bl	printf
	mov	r0, #256
	mvn	r1, #99
	str	r0, [sp]
	mov	r0, #452
	ldr	r2, .LCPI0_257
	mov	r3, #416
.LPC0_257:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_351
@ %bb.343:
	mov	r2, r0
	ldr	r0, .LCPI0_259
.LPC0_259:
	add	r0, pc, r0
	b	.LBB0_352
	.p2align	2
@ %bb.344:
.LCPI0_436:
	.long	.L.str.12-(.LPC0_126+8)
	.p2align	2
@ %bb.345:
.LCPI0_437:
	.long	.L.str.11-(.LPC0_125+8)
	.p2align	2
@ %bb.346:
.LCPI0_438:
	.long	.L.str.31-(.LPC0_127+8)
	.p2align	2
@ %bb.347:
.LCPI0_439:
	.long	.L.str.12-(.LPC0_129+8)
	.p2align	2
@ %bb.348:
.LCPI0_440:
	.long	.L.str.11-(.LPC0_128+8)
	.p2align	2
@ %bb.349:
.LCPI0_441:
	.long	.L.str.33-(.LPC0_130+8)
	.p2align	2
@ %bb.350:
.LCPI0_442:
	.long	.L.str.12-(.LPC0_132+8)
	.p2align	2
.LBB0_351:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_258
.LPC0_258:
	add	r0, pc, r0
.LBB0_352:
	ldr	r1, .LCPI0_260
.LPC0_260:
	add	r1, pc, r1
	bl	printf
	ldr	r4, .LCPI0_261
	add	r1, sp, #544
.LPC0_261:
	add	r4, pc, r4
	mov	r0, r4
	bl	stat
	ldr	r1, [sp, #560]
	ldr	r0, .LCPI0_262
.LPC0_262:
	add	r0, pc, r0
	bl	printf
	mov	r0, #7
	add	r2, sp, #664
	str	r0, [sp, #676]
	mov	r0, #200
	str	r0, [sp, #672]
	mov	r0, #5
	str	r0, [sp, #668]
	mov	r0, #100
	str	r0, [sp, #664]
	movw	r0, #269
	mov	r1, r4
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_357
@ %bb.353:
	mov	r2, r0
	ldr	r0, .LCPI0_264
.LPC0_264:
	add	r0, pc, r0
	b	.LBB0_358
	.p2align	2
@ %bb.354:
.LCPI0_443:
	.long	.L.str.11-(.LPC0_131+8)
	.p2align	2
@ %bb.355:
.LCPI0_444:
	.long	.L.str.34-(.LPC0_133+8)
	.p2align	2
@ %bb.356:
.LCPI0_445:
	.long	_ZL4notei-(.LPC0_134+8)
	.p2align	2
.LBB0_357:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_263
.LPC0_263:
	add	r0, pc, r0
.LBB0_358:
	ldr	r1, .LCPI0_265
.LPC0_265:
	add	r1, pc, r1
	bl	printf
	ldr	r4, .LCPI0_266
	add	r1, sp, #544
.LPC0_266:
	add	r4, pc, r4
	mov	r0, r4
	bl	stat
	ldr	r1, [sp, #600]
	ldr	r2, [sp, #608]
	ldr	r3, [sp, #612]
	ldr	r0, .LCPI0_267
.LPC0_267:
	add	r0, pc, r0
	bl	printf
	movw	r0, #326
	mvn	r1, #99
	mov	r2, r4
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_366
@ %bb.359:
	mov	r2, r0
	ldr	r0, .LCPI0_269
.LPC0_269:
	add	r0, pc, r0
	b	.LBB0_367
	.p2align	2
@ %bb.360:
.LCPI0_446:
	.long	.L.str.12-(.LPC0_136+8)
	.p2align	2
@ %bb.361:
.LCPI0_447:
	.long	.L.str.11-(.LPC0_135+8)
	.p2align	2
@ %bb.362:
.LCPI0_448:
	.long	.L.str.35-(.LPC0_137+8)
	.p2align	2
@ %bb.363:
.LCPI0_449:
	.long	.L.str.36-(.LPC0_138+8)
	.p2align	2
@ %bb.364:
.LCPI0_450:
	.long	_ZL4came-(.LPC0_139+8)
	.p2align	2
@ %bb.365:
.LCPI0_451:
	.long	.L.str.37-(.LPC0_140+8)
	.p2align	2
.LBB0_366:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_268
.LPC0_268:
	add	r0, pc, r0
.LBB0_367:
	ldr	r1, .LCPI0_270
.LPC0_270:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_271
	add	r1, sp, #544
.LPC0_271:
	add	r0, pc, r0
	bl	stat
	movw	r0, #16960
	ldr	r1, [sp, #608]
	movt	r0, #15
	cmp	r1, r0
	ldr	r0, .LCPI0_272
	mov	r1, #0
.LPC0_272:
	add	r0, pc, r0
	movwgt	r1, #1
	bl	printf
	ldr	r0, .LCPI0_273
	mov	r1, #16384
.LPC0_273:
	add	r0, pc, r0
	bl	open
	add	r6, sp, #24
	mov	r1, r0
	mov	r0, #141
	mov	r3, #512
	mov	r2, r6
	str	r1, [sp, #20]                   @ 4-byte Spill
	bl	syscall
	cmp	r0, #1
	mov	r8, #0
	mov	r7, #0
	blt	.LBB0_396
@ %bb.368:
	mov	r5, r0
	mov	r11, #0
	b	.LBB0_376
	.p2align	2
@ %bb.369:
.LCPI0_452:
	.long	.L.str.12-(.LPC0_142+8)
	.p2align	2
@ %bb.370:
.LCPI0_453:
	.long	.L.str.11-(.LPC0_141+8)
	.p2align	2
@ %bb.371:
.LCPI0_454:
	.long	.L.str.38-(.LPC0_143+8)
	.p2align	2
@ %bb.372:
.LCPI0_455:
	.long	_ZL4came-(.LPC0_144+8)
	.p2align	2
@ %bb.373:
.LCPI0_456:
	.long	.L.str.39-(.LPC0_145+8)
	.p2align	2
@ %bb.374:
.LCPI0_457:
	.long	_ZL4came-(.LPC0_146+8)
	.p2align	2
.LBB0_375:                              @   in Loop: Header=BB0_376 Depth=1
	add	r11, r11, r10
	ldrb	r0, [r4]
	add	r1, r11, r6
	add	r7, r7, r9
	cmp	r0, #46
	mov	r0, #8
	ldrb	r1, [r1, #-1]
	movweq	r0, #4
	cmp	r0, r1
	addeq	r8, r8, #1
	cmp	r11, r5
	bge	.LBB0_396
.LBB0_376:                              @ =>This Inner Loop Header: Depth=1
	add	r0, r6, r11
	add	r4, r0, #10
	ldrh	r10, [r0, #8]
	ldr	r1, .LCPI0_274
	mov	r0, r4
.LPC0_274:
	add	r1, pc, r1
	bl	strcmp
	mov	r9, #1
	cmp	r0, #0
	beq	.LBB0_375
@ %bb.377:                              @   in Loop: Header=BB0_376 Depth=1
	ldr	r1, .LCPI0_275
	mov	r0, r4
.LPC0_275:
	add	r1, pc, r1
	bl	strcmp
	cmp	r0, #0
	beq	.LBB0_375
@ %bb.378:                              @   in Loop: Header=BB0_376 Depth=1
	ldr	r1, .LCPI0_276
	mov	r0, r4
.LPC0_276:
	add	r1, pc, r1
	bl	strcmp
	clz	r0, r0
	lsr	r9, r0, #5
	b	.LBB0_375
	.p2align	2
@ %bb.379:
.LCPI0_458:
	.long	.L.str.12-(.LPC0_148+8)
	.p2align	2
@ %bb.380:
.LCPI0_459:
	.long	.L.str.11-(.LPC0_147+8)
	.p2align	2
@ %bb.381:
.LCPI0_460:
	.long	.L.str.40-(.LPC0_149+8)
	.p2align	2
@ %bb.382:
.LCPI0_461:
	.long	_ZL4came-(.LPC0_150+8)
	.p2align	2
@ %bb.383:
.LCPI0_462:
	.long	.L.str.41-(.LPC0_151+8)
	.p2align	2
@ %bb.384:
.LCPI0_463:
	.long	.L.str.12-(.LPC0_153+8)
	.p2align	2
@ %bb.385:
.LCPI0_464:
	.long	.L.str.11-(.LPC0_152+8)
	.p2align	2
@ %bb.386:
.LCPI0_465:
	.long	.L.str.40-(.LPC0_154+8)
	.p2align	2
@ %bb.387:
.LCPI0_466:
	.long	_ZZL8arrivalsvE4room-(.LPC0_155+8)
	.p2align	2
@ %bb.388:
.LCPI0_467:
	.long	.L.str.12-(.LPC0_157+8)
	.p2align	2
@ %bb.389:
.LCPI0_468:
	.long	.L.str.11-(.LPC0_156+8)
	.p2align	2
@ %bb.390:
.LCPI0_469:
	.long	.L.str.42-(.LPC0_158+8)
	.p2align	2
@ %bb.391:
.LCPI0_470:
	.long	.L.str.43-(.LPC0_159+8)
	.p2align	2
@ %bb.392:
.LCPI0_471:
	.long	.L.str.12-(.LPC0_161+8)
	.p2align	2
@ %bb.393:
.LCPI0_472:
	.long	.L.str.11-(.LPC0_160+8)
	.p2align	2
@ %bb.394:
.LCPI0_473:
	.long	.L.str.42-(.LPC0_162+8)
	.p2align	2
@ %bb.395:
.LCPI0_474:
	.long	.L.str.44-(.LPC0_163+8)
	.p2align	2
.LBB0_396:
	ldr	r0, .LCPI0_277
	mov	r1, r7
	mov	r2, r8
.LPC0_277:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	bl	close
	ldr	r0, .LCPI0_278
.LPC0_278:
	add	r0, pc, r0
	bl	unlink
	ldr	r0, .LCPI0_279
.LPC0_279:
	add	r0, pc, r0
	bl	rmdir
	add	r3, sp, #736
	mov	r0, #1
	mov	r1, #2
	mov	r2, #0
	mov	r9, #1
	bl	socketpair
	ldr	r0, .LCPI0_280
	add	r11, sp, #712
	mov	r10, #0
.LPC0_280:
	add	r0, pc, r0
	mov	r1, r11
	ldm	r0, {r2, r3, r4, r5, r6, r7}
	add	r0, sp, #24
	stm	r1, {r2, r3, r4, r5, r6, r7}
	mov	r1, #0
	mov	r2, #96
	str	r10, [sp, #708]
	str	r10, [sp, #704]
	str	r10, [sp, #700]
	str	r10, [sp, #696]
	str	r10, [sp, #692]
	str	r10, [sp, #688]
	bl	memset
	add	r0, sp, #544
	mov	r1, #0
	mov	r2, #96
	bl	memset
	mov	r0, r11
	bl	strlen
	add	r5, r11, #8
	str	r0, [sp, #668]
	mov	r4, #7
	add	r7, sp, #640
	mov	r0, r5
	add	r8, sp, #664
	add	r6, sp, #688
	str	r11, [sp, #664]
	str	r4, [sp, #644]
	str	r9, [sp, #556]
	str	r9, [sp, #36]
	str	r7, [sp, #552]
	str	r8, [sp, #32]
	str	r6, [sp, #640]
	bl	strlen
	str	r0, [sp, #676]
	add	r0, r6, #8
	str	r5, [sp, #672]
	add	r5, r11, #16
	str	r0, [sp, #20]                   @ 4-byte Spill
	str	r0, [sp, #648]
	add	r0, r8, #8
	str	r0, [sp, #64]
	add	r0, r7, #8
	str	r0, [sp, #584]
	mov	r0, r5
	str	r4, [sp, #652]
	str	r9, [sp, #588]
	str	r9, [sp, #68]
	bl	strlen
	str	r0, [sp, #684]
	add	r0, r6, #16
	str	r0, [sp, #656]
	add	r0, r8, #16
	ldr	r1, [sp, #736]
	add	r2, sp, #24
	str	r0, [sp, #96]
	add	r0, r7, #16
	str	r0, [sp, #616]
	movw	r0, #374
	mov	r3, #2
	str	r5, [sp, #680]
	str	r4, [sp, #660]
	str	r9, [sp, #620]
	str	r9, [sp, #100]
	str	r10, [sp]
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_401
@ %bb.397:
	mov	r2, r0
	ldr	r0, .LCPI0_282
.LPC0_282:
	add	r0, pc, r0
	b	.LBB0_402
	.p2align	2
@ %bb.398:
.LCPI0_475:
	.long	.L.str.12-(.LPC0_165+8)
	.p2align	2
@ %bb.399:
.LCPI0_476:
	.long	.L.str.11-(.LPC0_164+8)
	.p2align	2
@ %bb.400:
.LCPI0_477:
	.long	.L.str.45-(.LPC0_166+8)
	.p2align	2
.LBB0_401:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_281
.LPC0_281:
	add	r0, pc, r0
.LBB0_402:
	ldr	r1, .LCPI0_283
.LPC0_283:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #52]
	ldr	r2, [sp, #84]
	ldr	r0, .LCPI0_284
.LPC0_284:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #740]
	mov	r3, #0
	mov	r2, #65536
	movw	r0, #417
	strd	r2, r3, [sp]
	add	r2, sp, #544
	mov	r3, #3
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_406
@ %bb.403:
	mov	r2, r0
	ldr	r0, .LCPI0_286
.LPC0_286:
	add	r0, pc, r0
	b	.LBB0_407
	.p2align	2
@ %bb.404:
.LCPI0_478:
	.long	.L.str.46-(.LPC0_167+8)
	.p2align	2
@ %bb.405:
.LCPI0_479:
	.long	.L.str.12-(.LPC0_169+8)
	.p2align	2
.LBB0_406:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_285
.LPC0_285:
	add	r0, pc, r0
.LBB0_407:
	ldr	r1, .LCPI0_287
.LPC0_287:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	add	r2, sp, #688
	str	r0, [sp]
	ldr	r1, [sp, #572]
	ldr	r3, [sp, #604]
	ldr	r0, .LCPI0_288
.LPC0_288:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_289
	mov	r0, #74
	mov	r2, #1
.LPC0_289:
	add	r1, pc, r1
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_412
@ %bb.408:
	mov	r2, r0
	ldr	r0, .LCPI0_291
.LPC0_291:
	add	r0, pc, r0
	b	.LBB0_413
	.p2align	2
@ %bb.409:
.LCPI0_480:
	.long	.L.str.11-(.LPC0_168+8)
	.p2align	2
@ %bb.410:
.LCPI0_481:
	.long	.L.str.45-(.LPC0_170+8)
	.p2align	2
@ %bb.411:
.LCPI0_482:
	.long	.L.str.47-(.LPC0_171+8)
	.p2align	2
.LBB0_412:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_290
.LPC0_290:
	add	r0, pc, r0
.LBB0_413:
	ldr	r1, .LCPI0_292
.LPC0_292:
	add	r1, pc, r1
	bl	printf
	ldr	r1, .LCPI0_293
	mov	r0, #61
.LPC0_293:
	add	r1, pc, r1
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_420
@ %bb.414:
	mov	r2, r0
	ldr	r0, .LCPI0_295
.LPC0_295:
	add	r0, pc, r0
	b	.LBB0_421
	.p2align	2
@ %bb.415:
.LCPI0_483:
	.long	.L.str.49-(.LPC0_172+8)
	.p2align	2
@ %bb.416:
.LCPI0_484:
	.long	.L.str.12-(.LPC0_174+8)
	.p2align	2
@ %bb.417:
.LCPI0_485:
	.long	.L.str.11-(.LPC0_173+8)
	.p2align	2
@ %bb.418:
.LCPI0_486:
	.long	.L.str.48-(.LPC0_175+8)
	.p2align	2
@ %bb.419:
.LCPI0_487:
	.long	.L.str.49-(.LPC0_176+8)
	.p2align	2
.LBB0_420:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_294
.LPC0_294:
	add	r0, pc, r0
.LBB0_421:
	ldr	r1, .LCPI0_296
.LPC0_296:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #0
	str	r0, [sp]
	mov	r3, #0
	str	r0, [sp, #4]
	mov	r0, #21
	ldr	r2, .LCPI0_297
.LPC0_297:
	add	r2, pc, r2
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_426
@ %bb.422:
	mov	r2, r0
	ldr	r0, .LCPI0_299
.LPC0_299:
	add	r0, pc, r0
	b	.LBB0_427
	.p2align	2
@ %bb.423:
.LCPI0_488:
	.long	.L.str.12-(.LPC0_178+8)
	.p2align	2
@ %bb.424:
.LCPI0_489:
	.long	.L.str.11-(.LPC0_177+8)
	.p2align	2
@ %bb.425:
.LCPI0_490:
	.long	.L.str.48-(.LPC0_179+8)
	.p2align	2
.LBB0_426:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_298
.LPC0_298:
	add	r0, pc, r0
.LBB0_427:
	ldr	r1, .LCPI0_300
.LPC0_300:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #0
	str	r0, [sp]
	mov	r0, #88
	mov	r2, #0
	mov	r3, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_433
@ %bb.428:
	mov	r2, r0
	ldr	r0, .LCPI0_302
.LPC0_302:
	add	r0, pc, r0
	b	.LBB0_434
	.p2align	2
@ %bb.429:
.LCPI0_491:
	.long	.L.str.50-(.LPC0_180+8)
	.p2align	2
@ %bb.430:
.LCPI0_492:
	.long	.L.str.12-(.LPC0_182+8)
	.p2align	2
@ %bb.431:
.LCPI0_493:
	.long	.L.str.11-(.LPC0_181+8)
	.p2align	2
@ %bb.432:
.LCPI0_494:
	.long	.L.str.48-(.LPC0_183+8)
	.p2align	2
.LBB0_433:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_301
.LPC0_301:
	add	r0, pc, r0
.LBB0_434:
	ldr	r1, .LCPI0_303
.LPC0_303:
	add	r1, pc, r1
	bl	printf
	mov	r0, #51
	mov	r1, #0
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_438
@ %bb.435:
	mov	r2, r0
	ldr	r0, .LCPI0_305
.LPC0_305:
	add	r0, pc, r0
	b	.LBB0_439
	.p2align	2
@ %bb.436:
.LCPI0_495:
	.long	.L.str.49-(.LPC0_184+8)
	.p2align	2
@ %bb.437:
.LCPI0_496:
	.long	.L.str.12-(.LPC0_186+8)
	.p2align	2
.LBB0_438:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_304
.LPC0_304:
	add	r0, pc, r0
.LBB0_439:
	ldr	r1, .LCPI0_306
.LPC0_306:
	add	r1, pc, r1
	bl	printf
	ldr	r1, .LCPI0_307
	mov	r0, #115
.LPC0_307:
	add	r1, pc, r1
	bl	syscall
	cmn	r0, #1
	ble	.LBB0_443
@ %bb.440:
	mov	r2, r0
	ldr	r0, .LCPI0_309
.LPC0_309:
	add	r0, pc, r0
	b	.LBB0_444
	.p2align	2
@ %bb.441:
.LCPI0_497:
	.long	.L.str.11-(.LPC0_185+8)
	.p2align	2
@ %bb.442:
.LCPI0_498:
	.long	.L.str.51-(.LPC0_187+8)
	.p2align	2
.LBB0_443:
	bl	__errno_location
	ldr	r2, [r0]
	ldr	r0, .LCPI0_308
.LPC0_308:
	add	r0, pc, r0
.LBB0_444:
	ldr	r1, .LCPI0_310
.LPC0_310:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	add	sp, sp, #748
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_445:
	mov	r0, #7
	bl	_exit
	.p2align	2
@ %bb.446:
.LCPI0_188:
	.long	.L.str.49-(.LPC0_188+8)
.LCPI0_189:
	.long	.L.str.11-(.LPC0_189+8)
.LCPI0_190:
	.long	.L.str.12-(.LPC0_190+8)
.LCPI0_191:
	.long	.L.str.51-(.LPC0_191+8)
.LCPI0_192:
	.long	.L.str.52-(.LPC0_192+8)
.LCPI0_193:
	.long	.L.str.11-(.LPC0_193+8)
.LCPI0_194:
	.long	.L.str.12-(.LPC0_194+8)
.LCPI0_195:
	.long	.L.str.51-(.LPC0_195+8)
.LCPI0_196:
	.long	.L.str.49-(.LPC0_196+8)
.LCPI0_197:
	.long	.L.str.53-(.LPC0_197+8)
.LCPI0_198:
	.long	.L.str.11-(.LPC0_198+8)
.LCPI0_199:
	.long	.L.str.12-(.LPC0_199+8)
.LCPI0_200:
	.long	.L.str.54-(.LPC0_200+8)
.LCPI0_201:
	.long	.L.str.11-(.LPC0_201+8)
.LCPI0_202:
	.long	.L.str.12-(.LPC0_202+8)
.LCPI0_203:
	.long	.L.str.54-(.LPC0_203+8)
.LCPI0_204:
	.long	.L.str.11-(.LPC0_204+8)
.LCPI0_205:
	.long	.L.str.12-(.LPC0_205+8)
.LCPI0_206:
	.long	.L.str.55-(.LPC0_206+8)
.LCPI0_207:
	.long	.L.str.56-(.LPC0_207+8)
.LCPI0_208:
	.long	.L.str.11-(.LPC0_208+8)
.LCPI0_209:
	.long	.L.str.12-(.LPC0_209+8)
.LCPI0_210:
	.long	.L.str.55-(.LPC0_210+8)
.LCPI0_211:
	.long	.L.str.11-(.LPC0_211+8)
.LCPI0_212:
	.long	.L.str.12-(.LPC0_212+8)
.LCPI0_213:
	.long	.L.str.55-(.LPC0_213+8)
.LCPI0_214:
	.long	.L.str.11-(.LPC0_214+8)
.LCPI0_215:
	.long	.L.str.12-(.LPC0_215+8)
.LCPI0_216:
	.long	.L.str.55-(.LPC0_216+8)
.LCPI0_217:
	.long	.L.str.11-(.LPC0_217+8)
.LCPI0_218:
	.long	.L.str.12-(.LPC0_218+8)
.LCPI0_219:
	.long	.L.str.55-(.LPC0_219+8)
.LCPI0_220:
	.long	.L.str.11-(.LPC0_220+8)
.LCPI0_221:
	.long	.L.str.12-(.LPC0_221+8)
.LCPI0_222:
	.long	.L.str.57-(.LPC0_222+8)
.LCPI0_223:
	.long	.L.str.58-(.LPC0_223+8)
.LCPI0_224:
	.long	.L.str.11-(.LPC0_224+8)
.LCPI0_225:
	.long	.L.str.12-(.LPC0_225+8)
.LCPI0_226:
	.long	.L.str.57-(.LPC0_226+8)
.LCPI0_227:
	.long	.L.str.11-(.LPC0_227+8)
.LCPI0_228:
	.long	.L.str.12-(.LPC0_228+8)
.LCPI0_229:
	.long	.L.str.59-(.LPC0_229+8)
.LCPI0_230:
	.long	.L.str.60-(.LPC0_230+8)
.LCPI0_231:
	.long	.L.str.11-(.LPC0_231+8)
.LCPI0_232:
	.long	.L.str.12-(.LPC0_232+8)
.LCPI0_233:
	.long	.L.str.61-(.LPC0_233+8)
.LCPI0_234:
	.long	.L.str.62-(.LPC0_234+8)
.LCPI0_235:
	.long	.L.str.52-(.LPC0_235+8)
.LCPI0_236:
	.long	.L.str.64-(.LPC0_236+8)
.LCPI0_237:
	.long	.L.str.11-(.LPC0_237+8)
.LCPI0_238:
	.long	.L.str.12-(.LPC0_238+8)
.LCPI0_239:
	.long	.L.str.63-(.LPC0_239+8)
.LCPI0_240:
	.long	.L.str.11-(.LPC0_240+8)
.LCPI0_241:
	.long	.L.str.12-(.LPC0_241+8)
.LCPI0_242:
	.long	.L.str.65-(.LPC0_242+8)
.LCPI0_243:
	.long	.L.str.49-(.LPC0_243+8)
.LCPI0_244:
	.long	.L.str.66-(.LPC0_244+8)
.LCPI0_245:
	.long	.L.str.11-(.LPC0_245+8)
.LCPI0_246:
	.long	.L.str.12-(.LPC0_246+8)
.LCPI0_247:
	.long	.L.str.67-(.LPC0_247+8)
.LCPI0_248:
	.long	.L.str.11-(.LPC0_248+8)
.LCPI0_249:
	.long	.L.str.12-(.LPC0_249+8)
.LCPI0_250:
	.long	.L.str.68-(.LPC0_250+8)
.LCPI0_251:
	.long	.L.str.11-(.LPC0_251+8)
.LCPI0_252:
	.long	.L.str.12-(.LPC0_252+8)
.LCPI0_253:
	.long	.L.str.69-(.LPC0_253+8)
.LCPI0_254:
	.long	.L.str.11-(.LPC0_254+8)
.LCPI0_255:
	.long	.L.str.12-(.LPC0_255+8)
.LCPI0_256:
	.long	.L.str.68-(.LPC0_256+8)
.LCPI0_257:
	.long	.L.str.49-(.LPC0_257+8)
.LCPI0_258:
	.long	.L.str.11-(.LPC0_258+8)
.LCPI0_259:
	.long	.L.str.12-(.LPC0_259+8)
.LCPI0_260:
	.long	.L.str.70-(.LPC0_260+8)
.LCPI0_261:
	.long	.L.str.49-(.LPC0_261+8)
.LCPI0_262:
	.long	.L.str.71-(.LPC0_262+8)
.LCPI0_263:
	.long	.L.str.11-(.LPC0_263+8)
.LCPI0_264:
	.long	.L.str.12-(.LPC0_264+8)
.LCPI0_265:
	.long	.L.str.72-(.LPC0_265+8)
.LCPI0_266:
	.long	.L.str.49-(.LPC0_266+8)
.LCPI0_267:
	.long	.L.str.73-(.LPC0_267+8)
.LCPI0_268:
	.long	.L.str.11-(.LPC0_268+8)
.LCPI0_269:
	.long	.L.str.12-(.LPC0_269+8)
.LCPI0_270:
	.long	.L.str.74-(.LPC0_270+8)
.LCPI0_271:
	.long	.L.str.49-(.LPC0_271+8)
.LCPI0_272:
	.long	.L.str.75-(.LPC0_272+8)
.LCPI0_273:
	.long	.L.str.76-(.LPC0_273+8)
.LCPI0_274:
	.long	.L.str.76-(.LPC0_274+8)
.LCPI0_275:
	.long	.L.str.77-(.LPC0_275+8)
.LCPI0_276:
	.long	.L.str.49-(.LPC0_276+8)
.LCPI0_277:
	.long	.L.str.78-(.LPC0_277+8)
.LCPI0_278:
	.long	.L.str.49-(.LPC0_278+8)
.LCPI0_279:
	.long	.L.str.47-(.LPC0_279+8)
.LCPI0_280:
	.long	.L__const._ZL7lettersv.texts-(.LPC0_280+8)
.LCPI0_281:
	.long	.L.str.11-(.LPC0_281+8)
.LCPI0_282:
	.long	.L.str.12-(.LPC0_282+8)
.LCPI0_283:
	.long	.L.str.79-(.LPC0_283+8)
.LCPI0_284:
	.long	.L.str.80-(.LPC0_284+8)
.LCPI0_285:
	.long	.L.str.11-(.LPC0_285+8)
.LCPI0_286:
	.long	.L.str.12-(.LPC0_286+8)
.LCPI0_287:
	.long	.L.str.81-(.LPC0_287+8)
.LCPI0_288:
	.long	.L.str.82-(.LPC0_288+8)
.LCPI0_289:
	.long	.L.str.84-(.LPC0_289+8)
.LCPI0_290:
	.long	.L.str.11-(.LPC0_290+8)
.LCPI0_291:
	.long	.L.str.12-(.LPC0_291+8)
.LCPI0_292:
	.long	.L.str.83-(.LPC0_292+8)
.LCPI0_293:
	.long	.L.str.86-(.LPC0_293+8)
.LCPI0_294:
	.long	.L.str.11-(.LPC0_294+8)
.LCPI0_295:
	.long	.L.str.12-(.LPC0_295+8)
.LCPI0_296:
	.long	.L.str.85-(.LPC0_296+8)
.LCPI0_297:
	.long	.L.str.86-(.LPC0_297+8)
.LCPI0_298:
	.long	.L.str.11-(.LPC0_298+8)
.LCPI0_299:
	.long	.L.str.12-(.LPC0_299+8)
.LCPI0_300:
	.long	.L.str.87-(.LPC0_300+8)
.LCPI0_301:
	.long	.L.str.11-(.LPC0_301+8)
.LCPI0_302:
	.long	.L.str.12-(.LPC0_302+8)
.LCPI0_303:
	.long	.L.str.88-(.LPC0_303+8)
.LCPI0_304:
	.long	.L.str.11-(.LPC0_304+8)
.LCPI0_305:
	.long	.L.str.12-(.LPC0_305+8)
.LCPI0_306:
	.long	.L.str.89-(.LPC0_306+8)
.LCPI0_307:
	.long	.L.str.91-(.LPC0_307+8)
.LCPI0_308:
	.long	.L.str.11-(.LPC0_308+8)
.LCPI0_309:
	.long	.L.str.12-(.LPC0_309+8)
.LCPI0_310:
	.long	.L.str.90-(.LPC0_310+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4notei
	.type	_ZL4notei,%function
	.code	32                              @ @_ZL4notei
_ZL4notei:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI1_0
.LPC1_0:
	add	r1, pc, r1
	str	r0, [r1]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	_ZL4came-(.LPC1_0+8)
.Lfunc_end1:
	.size	_ZL4notei, .Lfunc_end1-_ZL4notei
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"getresuid"
	.size	.L.str, 10

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"ids %d %d %d\n"
	.size	.L.str.1, 14

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"setreuid"
	.size	.L.str.2, 9

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"setresgid"
	.size	.L.str.3, 10

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"setresuid"
	.size	.L.str.4, 10

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"setfsuid"
	.size	.L.str.5, 9

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"getgroups"
	.size	.L.str.6, 10

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"setgroups"
	.size	.L.str.7, 10

	.type	.L__const._ZL6peoplev.sets,%object @ @__const._ZL6peoplev.sets
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
.L__const._ZL6peoplev.sets:
	.long	9                               @ 0x9
	.long	9                               @ 0x9
	.long	9                               @ 0x9
	.long	9                               @ 0x9
	.long	9                               @ 0x9
	.long	9                               @ 0x9
	.size	.L__const._ZL6peoplev.sets, 24

	.type	.L.str.8,%object                @ @.str.8
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.8:
	.asciz	"capget"
	.size	.L.str.8, 7

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"caps %x %x\n"
	.size	.L.str.9, 12

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"version %x\n"
	.size	.L.str.10, 12

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%s: error %d\n"
	.size	.L.str.11, 14

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"%s: %ld\n"
	.size	.L.str.12, 9

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"getpriority"
	.size	.L.str.13, 12

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"setpriority"
	.size	.L.str.14, 12

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"sched_getscheduler"
	.size	.L.str.15, 19

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"sched_getparam"
	.size	.L.str.16, 15

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"priority %d\n"
	.size	.L.str.17, 13

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"sched_get_priority_max"
	.size	.L.str.18, 23

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"sched_get_priority_min"
	.size	.L.str.19, 23

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"sched_setscheduler"
	.size	.L.str.20, 19

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"affinity %d %d\n"
	.size	.L.str.21, 16

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"sched_setaffinity"
	.size	.L.str.22, 18

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"sched_getaffinity"
	.size	.L.str.23, 18

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"getcpu"
	.size	.L.str.24, 7

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"cpu %d\n"
	.size	.L.str.25, 8

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"prctl"
	.size	.L.str.26, 6

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"a name that is far too long"
	.size	.L.str.27, 28

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"name %s\n"
	.size	.L.str.28, 9

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"parent's signal %d\n"
	.size	.L.str.29, 20

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"personality"
	.size	.L.str.30, 12

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"mincore"
	.size	.L.str.31, 8

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"pages %d %d\n"
	.size	.L.str.32, 13

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"mlock2"
	.size	.L.str.33, 7

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"munlockall"
	.size	.L.str.34, 11

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"rt_sigpending"
	.size	.L.str.35, 14

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"waiting %llx\n"
	.size	.L.str.36, 14

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"waiting %llx, came %d\n"
	.size	.L.str.37, 23

	.type	_ZL4came,%object                @ @_ZL4came
	.local	_ZL4came
	.comm	_ZL4came,4,4
	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"rt_sigsuspend"
	.size	.L.str.38, 14

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"came %d\n"
	.size	.L.str.39, 9

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"rt_sigtimedwait"
	.size	.L.str.40, 16

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"signal %d from us %d, came %d\n"
	.size	.L.str.41, 31

	.type	_ZZL8arrivalsvE4room,%object    @ @_ZZL8arrivalsvE4room
	.local	_ZZL8arrivalsvE4room
	.comm	_ZZL8arrivalsvE4room,65536,1
	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"sigaltstack"
	.size	.L.str.42, 12

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"flags %d\n"
	.size	.L.str.43, 10

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"same %d %zu\n"
	.size	.L.str.44, 13

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"waitid"
	.size	.L.str.45, 7

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"child %d %d %d %d\n"
	.size	.L.str.46, 19

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"/tmp/lasm_more"
	.size	.L.str.47, 15

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"mknodat"
	.size	.L.str.48, 8

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"plain"
	.size	.L.str.49, 6

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"device"
	.size	.L.str.50, 7

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"fchownat"
	.size	.L.str.51, 9

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"gone"
	.size	.L.str.52, 5

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"0123456789"
	.size	.L.str.53, 11

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"readahead"
	.size	.L.str.54, 10

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"fallocate"
	.size	.L.str.55, 10

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"size %ld\n"
	.size	.L.str.56, 10

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"preadv"
	.size	.L.str.57, 7

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"%d %d %.3s %.5s\n"
	.size	.L.str.58, 17

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"preadv2"
	.size	.L.str.59, 8

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"%.3s at %ld\n"
	.size	.L.str.60, 13

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"pwritev2"
	.size	.L.str.61, 9

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"at %ld\n"
	.size	.L.str.62, 8

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"getxattr"
	.size	.L.str.63, 9

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"user.a"
	.size	.L.str.64, 7

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"flistxattr"
	.size	.L.str.65, 11

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"openat2 %d\n"
	.size	.L.str.66, 12

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"openat2"
	.size	.L.str.67, 8

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"close_range"
	.size	.L.str.68, 12

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"fcntl"
	.size	.L.str.69, 6

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"fchmodat2"
	.size	.L.str.70, 10

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"mode %o\n"
	.size	.L.str.71, 9

	.type	.L__const._ZL5filesv.words,%object @ @__const._ZL5filesv.words
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	3, 0x0
.L__const._ZL5filesv.words:
	.long	100                             @ 0x64
	.long	5                               @ 0x5
	.long	200                             @ 0xc8
	.long	7                               @ 0x7
	.size	.L__const._ZL5filesv.words, 16

	.type	.L.str.72,%object               @ @.str.72
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.72:
	.asciz	"utimes"
	.size	.L.str.72, 7

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"times %ld %ld %ld\n"
	.size	.L.str.73, 19

	.type	.L.str.74,%object               @ @.str.74
.L.str.74:
	.asciz	"futimesat"
	.size	.L.str.74, 10

	.type	.L.str.75,%object               @ @.str.75
.L.str.75:
	.asciz	"now %d\n"
	.size	.L.str.75, 8

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	"."
	.size	.L.str.76, 2

	.type	.L.str.77,%object               @ @.str.77
.L.str.77:
	.asciz	".."
	.size	.L.str.77, 3

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"getdents %d %d\n"
	.size	.L.str.78, 16

	.type	.L__const._ZL7lettersv.texts,%object @ @__const._ZL7lettersv.texts
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
.L__const._ZL7lettersv.texts:
	.asciz	"one\000\000\000\000"
	.asciz	"three\000\000"
	.zero	8
	.size	.L__const._ZL7lettersv.texts, 24

	.type	.L.str.79,%object               @ @.str.79
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.79:
	.asciz	"sendmmsg"
	.size	.L.str.79, 9

	.type	.L.str.80,%object               @ @.str.80
.L.str.80:
	.asciz	"sent %u %u\n"
	.size	.L.str.80, 12

	.type	.L.str.81,%object               @ @.str.81
.L.str.81:
	.asciz	"recvmmsg"
	.size	.L.str.81, 9

	.type	.L.str.82,%object               @ @.str.82
.L.str.82:
	.asciz	"got %u %s %u %s\n"
	.size	.L.str.82, 17

	.type	.L.str.83,%object               @ @.str.83
.L.str.83:
	.asciz	"sethostname"
	.size	.L.str.83, 12

	.type	.L.str.84,%object               @ @.str.84
.L.str.84:
	.asciz	"x"
	.size	.L.str.84, 2

	.type	.L.str.85,%object               @ @.str.85
.L.str.85:
	.asciz	"chroot"
	.size	.L.str.85, 7

	.type	.L.str.86,%object               @ @.str.86
.L.str.86:
	.asciz	"/"
	.size	.L.str.86, 2

	.type	.L.str.87,%object               @ @.str.87
.L.str.87:
	.asciz	"mount"
	.size	.L.str.87, 6

	.type	.L.str.88,%object               @ @.str.88
.L.str.88:
	.asciz	"reboot"
	.size	.L.str.88, 7

	.type	.L.str.89,%object               @ @.str.89
.L.str.89:
	.asciz	"acct"
	.size	.L.str.89, 5

	.type	.L.str.90,%object               @ @.str.90
.L.str.90:
	.asciz	"swapoff"
	.size	.L.str.90, 8

	.type	.L.str.91,%object               @ @.str.91
.L.str.91:
	.asciz	"/x"
	.size	.L.str.91, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL4notei
	.addrsig_sym _ZL4came
	.addrsig_sym _ZZL8arrivalsvE4room
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
