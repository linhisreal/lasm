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
	.file	"folders.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#296
	sub	sp, sp, #296
	ldr	r0, .LCPI0_271
	movw	r1, #511
.LPC0_0:
	add	r0, pc, r0
	bl	mkdir
	mov	r5, r0
	ldr	r0, .LCPI0_272
	ldr	r1, .LCPI0_273
	mov	r2, r5
.LPC0_1:
	add	r0, pc, r0
.LPC0_2:
	add	r1, pc, r1
	bl	printf
	ldr	r4, .LCPI0_274
	cmn	r5, #1
.LPC0_3:
	add	r4, pc, r4
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_90
	b	.LBB0_89
	.p2align	2
@ %bb.1:
.LCPI0_271:
	.long	.L.str.1-(.LPC0_0+8)
	.p2align	2
@ %bb.2:
.LCPI0_272:
	.long	.L.str.51-(.LPC0_1+8)
	.p2align	2
@ %bb.3:
.LCPI0_273:
	.long	.L.str-(.LPC0_2+8)
	.p2align	2
@ %bb.4:
.LCPI0_274:
	.long	.L.str.54-(.LPC0_3+8)
	.p2align	2
@ %bb.5:
.LCPI0_275:
	.long	.L.str.53-(.LPC0_4+8)
	.p2align	2
@ %bb.6:
.LCPI0_276:
	.long	.L.str.52-(.LPC0_5+8)
	.p2align	2
@ %bb.7:
.LCPI0_277:
	.long	.L.str.1-(.LPC0_6+8)
	.p2align	2
@ %bb.8:
.LCPI0_278:
	.long	.L.str.51-(.LPC0_7+8)
	.p2align	2
@ %bb.9:
.LCPI0_279:
	.long	.L.str.2-(.LPC0_8+8)
	.p2align	2
@ %bb.10:
.LCPI0_280:
	.long	.L.str.53-(.LPC0_9+8)
	.p2align	2
@ %bb.11:
.LCPI0_281:
	.long	.L.str.52-(.LPC0_10+8)
	.p2align	2
@ %bb.12:
.LCPI0_282:
	.long	.L.str.4-(.LPC0_11+8)
	.p2align	2
@ %bb.13:
.LCPI0_283:
	.long	.L.str.51-(.LPC0_12+8)
	.p2align	2
@ %bb.14:
.LCPI0_284:
	.long	.L.str.3-(.LPC0_13+8)
	.p2align	2
@ %bb.15:
.LCPI0_285:
	.long	.L.str.53-(.LPC0_14+8)
	.p2align	2
@ %bb.16:
.LCPI0_286:
	.long	.L.str.52-(.LPC0_15+8)
	.p2align	2
@ %bb.17:
.LCPI0_287:
	.long	.L.str.6-(.LPC0_16+8)
	.p2align	2
@ %bb.18:
.LCPI0_288:
	.long	.L.str.51-(.LPC0_17+8)
	.p2align	2
@ %bb.19:
.LCPI0_289:
	.long	.L.str.5-(.LPC0_18+8)
	.p2align	2
@ %bb.20:
.LCPI0_290:
	.long	.L.str.53-(.LPC0_19+8)
	.p2align	2
@ %bb.21:
.LCPI0_291:
	.long	.L.str.52-(.LPC0_20+8)
	.p2align	2
@ %bb.22:
.LCPI0_292:
	.long	.L.str.7-(.LPC0_21+8)
	.p2align	2
@ %bb.23:
.LCPI0_293:
	.long	.L.str.55-(.LPC0_22+8)
	.p2align	2
@ %bb.24:
.LCPI0_294:
	.long	.L.str.9-(.LPC0_23+8)
	.p2align	2
@ %bb.25:
.LCPI0_295:
	.long	.L.str.10-(.LPC0_24+8)
	.p2align	2
@ %bb.26:
.LCPI0_296:
	.long	.L.str.12-(.LPC0_25+8)
	.p2align	2
@ %bb.27:
.LCPI0_297:
	.long	.L.str.51-(.LPC0_26+8)
	.p2align	2
@ %bb.28:
.LCPI0_298:
	.long	.L.str.11-(.LPC0_27+8)
	.p2align	2
@ %bb.29:
.LCPI0_299:
	.long	.L.str.53-(.LPC0_28+8)
	.p2align	2
@ %bb.30:
.LCPI0_300:
	.long	.L.str.52-(.LPC0_29+8)
	.p2align	2
@ %bb.31:
.LCPI0_301:
	.long	.L.str.1-(.LPC0_30+8)
	.p2align	2
@ %bb.32:
.LCPI0_302:
	.long	late-(.LPC0_31+8)
	.p2align	2
@ %bb.33:
.LCPI0_303:
.Ltmp0:
	.long	alphasort(GOT_PREL)-((.LPC0_32+8)-.Ltmp0)
	.p2align	2
@ %bb.34:
.LCPI0_304:
	.long	.L.str.61-(.LPC0_33+8)
	.p2align	2
@ %bb.35:
.LCPI0_305:
	.long	.L.str.59-(.LPC0_34+8)
	.p2align	2
@ %bb.36:
.LCPI0_306:
	.long	.L.str.54-(.LPC0_35+8)
	.p2align	2
@ %bb.37:
.LCPI0_307:
	.long	.L.str.58-(.LPC0_36+8)
	.p2align	2
@ %bb.38:
.LCPI0_308:
	.long	.L.str.1-(.LPC0_37+8)
	.p2align	2
@ %bb.39:
.LCPI0_309:
	.long	.L.str.6-(.LPC0_38+8)
	.p2align	2
@ %bb.40:
.LCPI0_310:
	.long	.L.str.9-(.LPC0_39+8)
	.p2align	2
@ %bb.41:
.LCPI0_311:
	.long	.L.str.13-(.LPC0_40+8)
	.p2align	2
@ %bb.42:
.LCPI0_312:
	.long	.L.str.14-(.LPC0_41+8)
	.p2align	2
@ %bb.43:
.LCPI0_313:
	.long	.L.str.15-(.LPC0_42+8)
	.p2align	2
@ %bb.44:
.LCPI0_314:
	.long	.L.str.51-(.LPC0_43+8)
	.p2align	2
@ %bb.45:
.LCPI0_315:
	.long	.L.str.16-(.LPC0_44+8)
	.p2align	2
@ %bb.46:
.LCPI0_316:
	.long	.L.str.54-(.LPC0_45+8)
	.p2align	2
@ %bb.47:
.LCPI0_317:
	.long	.L.str.53-(.LPC0_46+8)
	.p2align	2
@ %bb.48:
.LCPI0_318:
	.long	.L.str.52-(.LPC0_47+8)
	.p2align	2
@ %bb.49:
.LCPI0_319:
	.long	.L.str.7-(.LPC0_48+8)
	.p2align	2
@ %bb.50:
.LCPI0_320:
	.long	.L.str.51-(.LPC0_49+8)
	.p2align	2
@ %bb.51:
.LCPI0_321:
	.long	.L.str.17-(.LPC0_50+8)
	.p2align	2
@ %bb.52:
.LCPI0_322:
	.long	.L.str.53-(.LPC0_51+8)
	.p2align	2
@ %bb.53:
.LCPI0_323:
	.long	.L.str.52-(.LPC0_52+8)
	.p2align	2
@ %bb.54:
.LCPI0_324:
	.long	.L.str.6-(.LPC0_53+8)
	.p2align	2
@ %bb.55:
.LCPI0_325:
	.long	.L.str.51-(.LPC0_54+8)
	.p2align	2
@ %bb.56:
.LCPI0_326:
	.long	.L.str.18-(.LPC0_55+8)
	.p2align	2
@ %bb.57:
.LCPI0_327:
	.long	.L.str.20-(.LPC0_56+8)
	.p2align	2
@ %bb.58:
.LCPI0_328:
	.long	.L.str.19-(.LPC0_57+8)
	.p2align	2
@ %bb.59:
.LCPI0_329:
	.long	.L.str.53-(.LPC0_58+8)
	.p2align	2
@ %bb.60:
.LCPI0_330:
	.long	.L.str.52-(.LPC0_59+8)
	.p2align	2
@ %bb.61:
.LCPI0_331:
	.long	.L.str.1-(.LPC0_60+8)
	.p2align	2
@ %bb.62:
.LCPI0_332:
	.long	.L.str.51-(.LPC0_61+8)
	.p2align	2
@ %bb.63:
.LCPI0_333:
	.long	.L.str.21-(.LPC0_62+8)
	.p2align	2
@ %bb.64:
.LCPI0_334:
	.long	.L.str.53-(.LPC0_63+8)
	.p2align	2
@ %bb.65:
.LCPI0_335:
	.long	.L.str.52-(.LPC0_64+8)
	.p2align	2
@ %bb.66:
.LCPI0_336:
	.long	.L.str.1-(.LPC0_65+8)
	.p2align	2
@ %bb.67:
.LCPI0_337:
	.long	.L.str.51-(.LPC0_66+8)
	.p2align	2
@ %bb.68:
.LCPI0_338:
	.long	.L.str.22-(.LPC0_67+8)
	.p2align	2
@ %bb.69:
.LCPI0_339:
	.long	.L.str.53-(.LPC0_68+8)
	.p2align	2
@ %bb.70:
.LCPI0_340:
	.long	.L.str.52-(.LPC0_69+8)
	.p2align	2
@ %bb.71:
.LCPI0_341:
	.long	.L.str.23-(.LPC0_70+8)
	.p2align	2
@ %bb.72:
.LCPI0_342:
	.long	.L.str.51-(.LPC0_71+8)
	.p2align	2
@ %bb.73:
.LCPI0_343:
	.long	.L.str.24-(.LPC0_72+8)
	.p2align	2
@ %bb.74:
.LCPI0_344:
	.long	.L.str.53-(.LPC0_73+8)
	.p2align	2
@ %bb.75:
.LCPI0_345:
	.long	.L.str.52-(.LPC0_74+8)
	.p2align	2
@ %bb.76:
.LCPI0_346:
	.long	.L.str.26-(.LPC0_75+8)
	.p2align	2
@ %bb.77:
.LCPI0_347:
	.long	.L.str.51-(.LPC0_76+8)
	.p2align	2
@ %bb.78:
.LCPI0_348:
	.long	.L.str.25-(.LPC0_77+8)
	.p2align	2
@ %bb.79:
.LCPI0_349:
	.long	.L.str.53-(.LPC0_78+8)
	.p2align	2
@ %bb.80:
.LCPI0_350:
	.long	.L.str.52-(.LPC0_79+8)
	.p2align	2
@ %bb.81:
.LCPI0_351:
	.long	.L.str.26-(.LPC0_80+8)
	.p2align	2
@ %bb.82:
.LCPI0_352:
	.long	.L.str.51-(.LPC0_81+8)
	.p2align	2
@ %bb.83:
.LCPI0_353:
	.long	.L.str.27-(.LPC0_82+8)
	.p2align	2
@ %bb.84:
.LCPI0_354:
	.long	.L.str.53-(.LPC0_83+8)
	.p2align	2
@ %bb.85:
.LCPI0_355:
	.long	.L.str.52-(.LPC0_84+8)
	.p2align	2
@ %bb.86:
.LCPI0_356:
	.long	.L.str.23-(.LPC0_85+8)
	.p2align	2
@ %bb.87:
.LCPI0_357:
	.long	.L.str.51-(.LPC0_86+8)
	.p2align	2
@ %bb.88:
.LCPI0_358:
	.long	.L.str.28-(.LPC0_87+8)
	.p2align	2
.LBB0_89:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_275
	mov	r2, r0
.LPC0_4:
	add	r1, pc, r1
.LBB0_90:
	ldr	r0, .LCPI0_276
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_277
	movw	r1, #511
.LPC0_6:
	add	r0, pc, r0
	bl	mkdir
	mov	r5, r0
	ldr	r0, .LCPI0_278
	ldr	r1, .LCPI0_279
	mov	r2, r5
.LPC0_7:
	add	r0, pc, r0
.LPC0_8:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_92
@ %bb.91:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_280
	mov	r2, r0
.LPC0_9:
	add	r1, pc, r1
.LBB0_92:
	ldr	r0, .LCPI0_281
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_282
	movw	r1, #511
.LPC0_11:
	add	r0, pc, r0
	bl	mkdir
	mov	r5, r0
	ldr	r0, .LCPI0_283
	ldr	r1, .LCPI0_284
	mov	r2, r5
.LPC0_12:
	add	r0, pc, r0
.LPC0_13:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_94
@ %bb.93:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_285
	mov	r2, r0
.LPC0_14:
	add	r1, pc, r1
.LBB0_94:
	ldr	r0, .LCPI0_286
.LPC0_15:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_287
	mov	r1, #488
.LPC0_16:
	add	r0, pc, r0
	bl	mkdir
	mov	r5, r0
	ldr	r0, .LCPI0_288
	ldr	r1, .LCPI0_289
	mov	r2, r5
.LPC0_17:
	add	r0, pc, r0
.LPC0_18:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_96
@ %bb.95:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_290
	mov	r2, r0
.LPC0_19:
	add	r1, pc, r1
.LBB0_96:
	ldr	r0, .LCPI0_291
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_292
	ldr	r5, .LCPI0_293
.LPC0_21:
	add	r0, pc, r0
.LPC0_22:
	add	r5, pc, r5
	mov	r1, r5
	bl	fopen
	mov	r6, r0
	mov	r0, #49
	mov	r1, r6
	bl	fputc
	mov	r0, r6
	bl	fclose
	ldr	r0, .LCPI0_294
	mov	r1, r5
.LPC0_23:
	add	r0, pc, r0
	bl	fopen
	mov	r5, r0
	ldr	r0, .LCPI0_295
	mov	r1, #2
	mov	r2, #1
.LPC0_24:
	add	r0, pc, r0
	mov	r3, r5
	bl	fwrite
	mov	r0, r5
	bl	fclose
	ldr	r0, .LCPI0_296
	movw	r1, #511
.LPC0_25:
	add	r0, pc, r0
	bl	mkdir
	mov	r5, r0
	ldr	r0, .LCPI0_297
	ldr	r1, .LCPI0_298
	mov	r2, r5
.LPC0_26:
	add	r0, pc, r0
.LPC0_27:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r2, r4
	bgt	.LBB0_98
@ %bb.97:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r4, .LCPI0_299
	mov	r2, r0
.LPC0_28:
	add	r4, pc, r4
.LBB0_98:
	ldr	r0, .LCPI0_300
	mov	r1, r4
.LPC0_29:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI0_301
.LPC0_30:
	add	r5, pc, r5
	mov	r0, r5
	bl	list
	ldr	r2, .LCPI0_302
	mov	r1, sp
	ldr	r3, .LCPI0_303
	mov	r0, r5
.LPC0_31:
	add	r2, pc, r2
.LPC0_32:
	ldr	r3, [pc, r3]
	bl	scandir
	mov	r4, r0
	ldr	r0, .LCPI0_304
	mov	r1, r5
	mov	r2, r4
.LPC0_33:
	add	r0, pc, r0
	bl	printf
	cmp	r4, #1
	blt	.LBB0_101
@ %bb.99:
	ldr	r8, .LCPI0_305
	mov	r6, #0
	ldr	r7, .LCPI0_306
	ldr	r5, .LCPI0_307
.LPC0_34:
	add	r8, pc, r8
.LPC0_35:
	add	r7, pc, r7
.LPC0_36:
	add	r5, pc, r5
.LBB0_100:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	mov	r2, r7
	ldr	r0, [r0, r6, lsl #2]
	ldrb	r1, [r0, #10]
	cmp	r1, #4
	add	r1, r0, #11
	moveq	r2, r8
	mov	r0, r5
	bl	printf
	ldr	r0, [sp]
	ldr	r0, [r0, r6, lsl #2]
	bl	free
	add	r6, r6, #1
	cmp	r4, r6
	bne	.LBB0_100
.LBB0_101:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp]
	bl	free
	ldr	r4, .LCPI0_308
.LPC0_37:
	add	r4, pc, r4
	mov	r0, r4
	bl	show
	ldr	r0, .LCPI0_309
.LPC0_38:
	add	r0, pc, r0
	bl	show
	ldr	r0, .LCPI0_310
.LPC0_39:
	add	r0, pc, r0
	bl	show
	ldr	r0, .LCPI0_311
.LPC0_40:
	add	r0, pc, r0
	bl	show
	ldr	r0, .LCPI0_312
.LPC0_41:
	add	r0, pc, r0
	bl	show
	ldr	r0, .LCPI0_313
.LPC0_42:
	add	r0, pc, r0
	bl	show
	mov	r0, r4
	bl	rmdir
	mov	r5, r0
	ldr	r0, .LCPI0_314
	ldr	r1, .LCPI0_315
	mov	r2, r5
.LPC0_43:
	add	r0, pc, r0
.LPC0_44:
	add	r1, pc, r1
	bl	printf
	ldr	r4, .LCPI0_316
	cmn	r5, #1
.LPC0_45:
	add	r4, pc, r4
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_103
@ %bb.102:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_317
	mov	r2, r0
.LPC0_46:
	add	r1, pc, r1
.LBB0_103:
	ldr	r0, .LCPI0_318
.LPC0_47:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_319
.LPC0_48:
	add	r0, pc, r0
	bl	rmdir
	mov	r5, r0
	ldr	r0, .LCPI0_320
	ldr	r1, .LCPI0_321
	mov	r2, r5
.LPC0_49:
	add	r0, pc, r0
.LPC0_50:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_105
@ %bb.104:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_322
	mov	r2, r0
.LPC0_51:
	add	r1, pc, r1
.LBB0_105:
	ldr	r5, .LCPI0_323
.LPC0_52:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	ldr	r0, .LCPI0_324
.LPC0_53:
	add	r0, pc, r0
	bl	unlink
	ldr	r6, .LCPI0_325
	lsr	r2, r0, #31
	ldr	r1, .LCPI0_326
.LPC0_54:
	add	r6, pc, r6
.LPC0_55:
	add	r1, pc, r1
	mov	r0, r6
	bl	printf
	mov	r0, r5
	mov	r1, r4
	mov	r2, r4
	bl	printf
	ldr	r0, .LCPI0_327
.LPC0_56:
	add	r0, pc, r0
	bl	rmdir
	ldr	r1, .LCPI0_328
	mov	r5, r0
	mov	r0, r6
	mov	r2, r5
.LPC0_57:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_107
@ %bb.106:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_329
	mov	r2, r0
.LPC0_58:
	add	r1, pc, r1
.LBB0_107:
	ldr	r0, .LCPI0_330
.LPC0_59:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_331
	mov	r1, #0
.LPC0_60:
	add	r0, pc, r0
	bl	open
	add	r1, sp, #256
	mov	r2, #1
	mov	r5, r0
	bl	read
	mov	r6, r0
	ldr	r0, .LCPI0_332
	ldr	r1, .LCPI0_333
	mov	r2, r6
.LPC0_61:
	add	r0, pc, r0
.LPC0_62:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_109
@ %bb.108:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_334
	mov	r2, r0
.LPC0_63:
	add	r1, pc, r1
.LBB0_109:
	ldr	r0, .LCPI0_335
.LPC0_64:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_336
	mov	r1, #1
.LPC0_65:
	add	r0, pc, r0
	bl	open
	mov	r6, r0
	ldr	r0, .LCPI0_337
	ldr	r1, .LCPI0_338
	mov	r2, r6
.LPC0_66:
	add	r0, pc, r0
.LPC0_67:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_111
@ %bb.110:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_339
	mov	r2, r0
.LPC0_68:
	add	r1, pc, r1
.LBB0_111:
	ldr	r0, .LCPI0_340
.LPC0_69:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_341
	mov	r0, r5
	mov	r2, #0
.LPC0_70:
	add	r1, pc, r1
	bl	openat
	add	r1, sp, #256
	mov	r2, #1
	mov	r6, r0
	bl	read
	mov	r7, r0
	ldr	r0, .LCPI0_342
	ldr	r1, .LCPI0_343
	mov	r2, r7
.LPC0_71:
	add	r0, pc, r0
.LPC0_72:
	add	r1, pc, r1
	bl	printf
	cmn	r7, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_113
@ %bb.112:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_344
	mov	r2, r0
.LPC0_73:
	add	r1, pc, r1
.LBB0_113:
	ldr	r0, .LCPI0_345
.LPC0_74:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_346
	mov	r0, r5
	movw	r2, #511
.LPC0_75:
	add	r1, pc, r1
	bl	mkdirat
	mov	r7, r0
	ldr	r0, .LCPI0_347
	ldr	r1, .LCPI0_348
	mov	r2, r7
.LPC0_76:
	add	r0, pc, r0
.LPC0_77:
	add	r1, pc, r1
	bl	printf
	cmn	r7, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_115
@ %bb.114:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_349
	mov	r2, r0
.LPC0_78:
	add	r1, pc, r1
.LBB0_115:
	ldr	r0, .LCPI0_350
.LPC0_79:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_351
	mov	r0, r5
	mov	r2, #512
.LPC0_80:
	add	r1, pc, r1
	bl	unlinkat
	mov	r7, r0
	ldr	r0, .LCPI0_352
	ldr	r1, .LCPI0_353
	mov	r2, r7
.LPC0_81:
	add	r0, pc, r0
.LPC0_82:
	add	r1, pc, r1
	bl	printf
	cmn	r7, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_117
@ %bb.116:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_354
	mov	r2, r0
.LPC0_83:
	add	r1, pc, r1
.LBB0_117:
	ldr	r0, .LCPI0_355
.LPC0_84:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_356
	mov	r0, r6
	mov	r2, #0
.LPC0_85:
	add	r1, pc, r1
	bl	openat
	mov	r7, r0
	ldr	r0, .LCPI0_357
	ldr	r1, .LCPI0_358
	mov	r2, r7
.LPC0_86:
	add	r0, pc, r0
.LPC0_87:
	add	r1, pc, r1
	bl	printf
	cmn	r7, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_119
@ %bb.118:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_88
	mov	r2, r0
.LPC0_88:
	add	r1, pc, r1
.LBB0_119:
	ldr	r0, .LCPI0_89
.LPC0_89:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_90
	mov	r0, #99
	mov	r2, #0
.LPC0_90:
	add	r1, pc, r1
	bl	openat
	mov	r7, r0
	ldr	r0, .LCPI0_91
	ldr	r1, .LCPI0_92
	mov	r2, r7
.LPC0_91:
	add	r0, pc, r0
.LPC0_92:
	add	r1, pc, r1
	bl	printf
	cmn	r7, #1
	mov	r2, r4
	bgt	.LBB0_121
@ %bb.120:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r4, .LCPI0_93
	mov	r2, r0
.LPC0_93:
	add	r4, pc, r4
.LBB0_121:
	ldr	r0, .LCPI0_94
	mov	r1, r4
.LPC0_94:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	close
	mov	r0, r5
	bl	close
	ldr	r0, .LCPI0_95
.LPC0_95:
	add	r0, pc, r0
	bl	opendir
	mov	r5, r0
	mvn	r4, #1
.LBB0_122:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	readdir64
	add	r4, r4, #1
	cmp	r0, #0
	bne	.LBB0_122
@ %bb.123:
	mov	r0, r5
	bl	rewinddir
.LBB0_124:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	readdir64
	add	r4, r4, #1
	cmp	r0, #0
	bne	.LBB0_124
@ %bb.125:
	ldr	r6, .LCPI0_96
	mov	r2, r4
	ldr	r1, .LCPI0_97
.LPC0_96:
	add	r6, pc, r6
.LPC0_97:
	add	r1, pc, r1
	mov	r0, r6
	bl	printf
	ldr	r0, .LCPI0_98
	ldr	r4, .LCPI0_99
.LPC0_98:
	add	r0, pc, r0
.LPC0_99:
	add	r4, pc, r4
	mov	r1, r4
	mov	r2, r4
	bl	printf
	mov	r0, r5
	bl	closedir
	ldr	r1, .LCPI0_100
	mov	r5, r0
	mov	r0, r6
	mov	r2, r5
.LPC0_100:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_127
@ %bb.126:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_101
	mov	r2, r0
.LPC0_101:
	add	r1, pc, r1
.LBB0_127:
	ldr	r0, .LCPI0_102
.LPC0_102:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_103
.LPC0_103:
	add	r0, pc, r0
	bl	opendir
	mov	r5, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_104
	mov	r2, #0
	ldr	r1, .LCPI0_105
	mvneq	r2, #0
.LPC0_104:
	add	r0, pc, r0
.LPC0_105:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #0
	mov	r1, r4
	mov	r2, r4
	bne	.LBB0_129
@ %bb.128:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_106
	mov	r2, r0
.LPC0_106:
	add	r1, pc, r1
.LBB0_129:
	ldr	r0, .LCPI0_107
.LPC0_107:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	mov	r1, #0
	mov	r6, #0
	bl	getcwd
	mov	r5, r0
	ldr	r0, .LCPI0_108
.LPC0_108:
	add	r0, pc, r0
	bl	chdir
	mov	r7, r0
	ldr	r0, .LCPI0_109
	ldr	r1, .LCPI0_110
	mov	r2, r7
.LPC0_109:
	add	r0, pc, r0
.LPC0_110:
	add	r1, pc, r1
	bl	printf
	cmn	r7, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_131
@ %bb.130:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_111
	mov	r2, r0
.LPC0_111:
	add	r1, pc, r1
.LBB0_131:
	ldr	r0, .LCPI0_112
.LPC0_112:
	add	r0, pc, r0
	bl	printf
	mov	r7, sp
	mov	r1, #256
	mov	r0, r7
	bl	getcwd
	ldr	r1, .LCPI0_113
	mov	r0, r7
.LPC0_113:
	add	r1, pc, r1
	bl	strstr
	bl	puts
	mov	r0, r7
	mov	r1, #3
	bl	getcwd
	cmp	r0, #0
	mov	r7, r0
	ldr	r0, .LCPI0_114
	mvneq	r6, #0
	ldr	r1, .LCPI0_115
	mov	r2, r6
.LPC0_114:
	add	r0, pc, r0
.LPC0_115:
	add	r1, pc, r1
	bl	printf
	cmp	r7, #0
	mov	r1, r4
	mov	r2, r4
	bne	.LBB0_133
@ %bb.132:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_116
	mov	r2, r0
.LPC0_116:
	add	r1, pc, r1
.LBB0_133:
	ldr	r0, .LCPI0_117
.LPC0_117:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_118
	ldr	r1, .LCPI0_119
.LPC0_118:
	add	r0, pc, r0
.LPC0_119:
	add	r1, pc, r1
	bl	fopen
	mov	r6, r0
	ldr	r0, .LCPI0_120
	mov	r1, #3
	mov	r2, #1
.LPC0_120:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	bl	fclose
	ldr	r0, .LCPI0_121
.LPC0_121:
	add	r0, pc, r0
	bl	show
	ldr	r0, .LCPI0_122
.LPC0_122:
	add	r0, pc, r0
	bl	chdir
	mov	r6, r0
	ldr	r0, .LCPI0_123
	ldr	r1, .LCPI0_124
	mov	r2, r6
.LPC0_123:
	add	r0, pc, r0
.LPC0_124:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_135
@ %bb.134:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_125
	mov	r2, r0
.LPC0_125:
	add	r1, pc, r1
.LBB0_135:
	ldr	r0, .LCPI0_126
.LPC0_126:
	add	r0, pc, r0
	bl	printf
	ldr	r6, .LCPI0_127
.LPC0_127:
	add	r6, pc, r6
	mov	r0, r6
	bl	chdir
	mov	r7, r0
	ldr	r0, .LCPI0_128
	mov	r1, r6
	mov	r2, r7
.LPC0_128:
	add	r0, pc, r0
	bl	printf
	cmn	r7, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_137
@ %bb.136:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_129
	mov	r2, r0
.LPC0_129:
	add	r1, pc, r1
.LBB0_137:
	ldr	r0, .LCPI0_130
.LPC0_130:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_131
.LPC0_131:
	add	r0, pc, r0
	bl	list
	ldr	r0, .LCPI0_132
	ldr	r1, .LCPI0_133
.LPC0_132:
	add	r0, pc, r0
.LPC0_133:
	add	r1, pc, r1
	bl	rename
	mov	r6, r0
	ldr	r0, .LCPI0_134
	ldr	r1, .LCPI0_135
	mov	r2, r6
.LPC0_134:
	add	r0, pc, r0
.LPC0_135:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_139
@ %bb.138:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_136
	mov	r2, r0
.LPC0_136:
	add	r1, pc, r1
.LBB0_139:
	ldr	r0, .LCPI0_137
.LPC0_137:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_138
	ldr	r1, .LCPI0_139
.LPC0_138:
	add	r0, pc, r0
.LPC0_139:
	add	r1, pc, r1
	bl	rename
	mov	r6, r0
	ldr	r0, .LCPI0_140
	ldr	r1, .LCPI0_141
	mov	r2, r6
.LPC0_140:
	add	r0, pc, r0
.LPC0_141:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_141
@ %bb.140:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_142
	mov	r2, r0
.LPC0_142:
	add	r1, pc, r1
.LBB0_141:
	ldr	r0, .LCPI0_143
.LPC0_143:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_144
	ldr	r1, .LCPI0_145
.LPC0_144:
	add	r0, pc, r0
.LPC0_145:
	add	r1, pc, r1
	bl	rename
	mov	r6, r0
	ldr	r0, .LCPI0_146
	ldr	r1, .LCPI0_147
	mov	r2, r6
.LPC0_146:
	add	r0, pc, r0
.LPC0_147:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_143
@ %bb.142:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_148
	mov	r2, r0
.LPC0_148:
	add	r1, pc, r1
.LBB0_143:
	ldr	r0, .LCPI0_149
.LPC0_149:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_150
	ldr	r1, .LCPI0_151
.LPC0_150:
	add	r0, pc, r0
.LPC0_151:
	add	r1, pc, r1
	bl	rename
	mov	r6, r0
	ldr	r0, .LCPI0_152
	ldr	r1, .LCPI0_153
	mov	r2, r6
.LPC0_152:
	add	r0, pc, r0
.LPC0_153:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_145
@ %bb.144:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_154
	mov	r2, r0
.LPC0_154:
	add	r1, pc, r1
.LBB0_145:
	ldr	r0, .LCPI0_155
.LPC0_155:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_156
.LPC0_156:
	add	r0, pc, r0
	bl	list
	ldr	r0, .LCPI0_157
.LPC0_157:
	add	r0, pc, r0
	bl	list
	ldr	r0, .LCPI0_158
.LPC0_158:
	add	r0, pc, r0
	bl	remove
	mov	r6, r0
	ldr	r0, .LCPI0_159
	ldr	r1, .LCPI0_160
	mov	r2, r6
.LPC0_159:
	add	r0, pc, r0
.LPC0_160:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_147
@ %bb.146:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_161
	mov	r2, r0
.LPC0_161:
	add	r1, pc, r1
.LBB0_147:
	ldr	r0, .LCPI0_162
.LPC0_162:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_163
.LPC0_163:
	add	r0, pc, r0
	bl	remove
	mov	r6, r0
	ldr	r0, .LCPI0_164
	ldr	r1, .LCPI0_165
	mov	r2, r6
.LPC0_164:
	add	r0, pc, r0
.LPC0_165:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_149
@ %bb.148:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_166
	mov	r2, r0
.LPC0_166:
	add	r1, pc, r1
.LBB0_149:
	ldr	r0, .LCPI0_167
.LPC0_167:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	bl	free
	ldr	r5, .LCPI0_168
	ldr	r1, .LCPI0_169
.LPC0_168:
	add	r5, pc, r5
.LPC0_169:
	add	r1, pc, r1
	mov	r0, r5
	bl	fopen
	mov	r6, r0
	ldr	r0, .LCPI0_170
	mov	r1, #4
	mov	r2, #1
.LPC0_170:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	bl	fclose
	mov	r0, r5
	mov	r1, #292
	bl	chmod
	mov	r5, r0
	ldr	r0, .LCPI0_171
	ldr	r1, .LCPI0_172
	mov	r2, r5
.LPC0_171:
	add	r0, pc, r0
.LPC0_172:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_151
@ %bb.150:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_173
	mov	r2, r0
.LPC0_173:
	add	r1, pc, r1
.LBB0_151:
	ldr	r0, .LCPI0_174
.LPC0_174:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_175
	mov	r1, #1
.LPC0_175:
	add	r0, pc, r0
	bl	open
	mov	r5, r0
	ldr	r0, .LCPI0_176
	ldr	r1, .LCPI0_177
	mov	r2, r5
.LPC0_176:
	add	r0, pc, r0
.LPC0_177:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_153
@ %bb.152:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_178
	mov	r2, r0
.LPC0_178:
	add	r1, pc, r1
.LBB0_153:
	ldr	r5, .LCPI0_179
.LPC0_179:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	ldr	r6, .LCPI0_180
	mov	r1, #0
.LPC0_180:
	add	r6, pc, r6
	mov	r0, r6
	bl	open
	ldr	r7, .LCPI0_181
	lsr	r2, r0, #31
	ldr	r1, .LCPI0_182
.LPC0_181:
	add	r7, pc, r7
.LPC0_182:
	add	r1, pc, r1
	mov	r0, r7
	bl	printf
	mov	r0, r5
	mov	r1, r4
	mov	r2, r4
	bl	printf
	mov	r0, r6
	mov	r1, #4
	bl	access
	ldr	r1, .LCPI0_183
	mov	r5, r0
	mov	r0, r7
	mov	r2, r5
.LPC0_183:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_155
@ %bb.154:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_184
	mov	r2, r0
.LPC0_184:
	add	r1, pc, r1
.LBB0_155:
	ldr	r0, .LCPI0_185
.LPC0_185:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_186
	mov	r1, #2
.LPC0_186:
	add	r0, pc, r0
	bl	access
	mov	r5, r0
	ldr	r0, .LCPI0_187
	ldr	r1, .LCPI0_188
	mov	r2, r5
.LPC0_187:
	add	r0, pc, r0
.LPC0_188:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_157
@ %bb.156:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_189
	mov	r2, r0
.LPC0_189:
	add	r1, pc, r1
.LBB0_157:
	ldr	r0, .LCPI0_190
.LPC0_190:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI0_191
	mov	r1, #0
.LPC0_191:
	add	r5, pc, r5
	mov	r0, r5
	bl	access
	mov	r6, r0
	ldr	r0, .LCPI0_192
	ldr	r1, .LCPI0_193
	mov	r2, r6
.LPC0_192:
	add	r0, pc, r0
.LPC0_193:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_159
@ %bb.158:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_194
	mov	r2, r0
.LPC0_194:
	add	r1, pc, r1
.LBB0_159:
	ldr	r0, .LCPI0_195
.LPC0_195:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_196
	mov	r1, #320
.LPC0_196:
	add	r0, pc, r0
	bl	chmod
	mov	r6, r0
	ldr	r0, .LCPI0_197
	ldr	r1, .LCPI0_198
	mov	r2, r6
.LPC0_197:
	add	r0, pc, r0
.LPC0_198:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_161
@ %bb.160:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_199
	mov	r2, r0
.LPC0_199:
	add	r1, pc, r1
.LBB0_161:
	ldr	r0, .LCPI0_200
.LPC0_200:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_201
	mov	r1, #65
	mov	r2, #384
.LPC0_201:
	add	r0, pc, r0
	bl	open
	mov	r6, r0
	ldr	r0, .LCPI0_202
	ldr	r1, .LCPI0_203
	mov	r2, r6
.LPC0_202:
	add	r0, pc, r0
.LPC0_203:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_163
@ %bb.162:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_204
	mov	r2, r0
.LPC0_204:
	add	r1, pc, r1
.LBB0_163:
	ldr	r0, .LCPI0_205
.LPC0_205:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_206
.LPC0_206:
	add	r0, pc, r0
	bl	unlink
	mov	r6, r0
	ldr	r0, .LCPI0_207
	ldr	r1, .LCPI0_208
	mov	r2, r6
.LPC0_207:
	add	r0, pc, r0
.LPC0_208:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_165
@ %bb.164:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_209
	mov	r2, r0
.LPC0_209:
	add	r1, pc, r1
.LBB0_165:
	ldr	r0, .LCPI0_210
.LPC0_210:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_211
	mov	r1, #384
.LPC0_211:
	add	r0, pc, r0
	bl	chmod
	ldr	r0, .LCPI0_212
	mov	r1, #0
.LPC0_212:
	add	r0, pc, r0
	bl	open
	mov	r6, r0
	ldr	r0, .LCPI0_213
	ldr	r1, .LCPI0_214
	mov	r2, r6
.LPC0_213:
	add	r0, pc, r0
.LPC0_214:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_167
@ %bb.166:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_215
	mov	r2, r0
.LPC0_215:
	add	r1, pc, r1
.LBB0_167:
	ldr	r0, .LCPI0_216
.LPC0_216:
	add	r0, pc, r0
	bl	printf
	ldr	r6, .LCPI0_217
	mov	r1, #448
.LPC0_217:
	add	r6, pc, r6
	mov	r0, r6
	bl	chmod
	mov	r0, #63
	bl	umask
	mov	r1, r0
	ldr	r0, .LCPI0_218
.LPC0_218:
	add	r0, pc, r0
	bl	printf
	ldr	r7, .LCPI0_219
	mov	r1, #65
	movw	r2, #438
.LPC0_219:
	add	r7, pc, r7
	mov	r0, r7
	bl	open
	bl	close
	mov	r0, #18
	bl	umask
	mov	r1, r0
	ldr	r0, .LCPI0_220
.LPC0_220:
	add	r0, pc, r0
	bl	printf
	mov	r0, r7
	bl	show
	mov	r0, r7
	bl	unlink
	ldr	r0, .LCPI0_221
.LPC0_221:
	add	r0, pc, r0
	bl	unlink
	ldr	r0, .LCPI0_222
.LPC0_222:
	add	r0, pc, r0
	bl	unlink
	ldr	r0, .LCPI0_223
.LPC0_223:
	add	r0, pc, r0
	bl	unlink
	mov	r0, r6
	bl	rmdir
	mov	r6, r0
	ldr	r0, .LCPI0_224
	ldr	r1, .LCPI0_225
	mov	r2, r6
.LPC0_224:
	add	r0, pc, r0
.LPC0_225:
	add	r1, pc, r1
	bl	printf
	cmn	r6, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_169
@ %bb.168:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_226
	mov	r2, r0
.LPC0_226:
	add	r1, pc, r1
.LBB0_169:
	ldr	r0, .LCPI0_227
.LPC0_227:
	add	r0, pc, r0
	bl	printf
	movw	r0, #22616
	movw	r1, #22628
	movt	r0, #88
	movt	r1, #22616
	str	r0, [sp, #292]
	orr	r2, r1, #16
	str	r0, [sp, #284]
	str	r0, [sp, #275]
	movw	r0, #22644
	movt	r0, #22616
	str	r2, [sp, #288]
	str	r0, [sp, #272]
	mov	r0, #0
	str	r1, [sp, #280]
	str	r0, [sp, #268]
	str	r0, [sp, #264]
	str	r0, [sp, #260]
	str	r0, [sp, #256]
	bl	tmpfile
	mov	r6, r0
	ldr	r0, .LCPI0_228
	mov	r1, #7
	mov	r2, #1
.LPC0_228:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	bl	rewind
	add	r7, sp, #256
	mov	r1, #16
	mov	r2, r6
	mov	r0, r7
	bl	fgets
	mov	r0, r6
	bl	ftell
	mov	r2, r0
	ldr	r0, .LCPI0_229
	mov	r1, r7
.LPC0_229:
	add	r0, pc, r0
	bl	printf
	mov	r0, #99
	mov	r1, r6
	bl	ungetc
	mov	r0, #98
	mov	r1, r6
	bl	ungetc
	mov	r0, #97
	mov	r1, r6
	bl	ungetc
	mov	r0, r6
	bl	ftell
	mov	r1, r0
	ldr	r0, .LCPI0_230
.LPC0_230:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	fgetc
	mov	r1, r0
	ldr	r0, .LCPI0_231
.LPC0_231:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	fgetc
	bl	putchar
	mov	r0, r6
	bl	fgetc
	bl	putchar
	mov	r0, r6
	bl	fgetc
	mov	r1, r0
	ldr	r0, .LCPI0_232
.LPC0_232:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	fclose
	add	r7, sp, #288
	mov	r0, r7
	bl	mkstemp
	ldr	r1, .LCPI0_233
	mov	r6, r0
	mov	r0, r7
	mov	r2, #8
.LPC0_233:
	add	r1, pc, r1
	bl	bcmp
	cmp	r0, #0
	moveq	r5, r7
	mov	r0, r5
	bl	show
	mov	r1, sp
	mov	r0, r6
	bl	fstat
	ldr	r1, [sp, #16]
	ldr	r2, [sp, #44]
	ldr	r0, .LCPI0_234
.LPC0_234:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_235
	mov	r0, r6
	mov	r2, #10
.LPC0_235:
	add	r1, pc, r1
	bl	write
	mov	r0, r6
	mov	r1, #4
	bl	ftruncate
	mov	r5, r0
	ldr	r0, .LCPI0_236
	ldr	r1, .LCPI0_237
	mov	r2, r5
.LPC0_236:
	add	r0, pc, r0
.LPC0_237:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_171
@ %bb.170:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_238
	mov	r2, r0
.LPC0_238:
	add	r1, pc, r1
.LBB0_171:
	ldr	r0, .LCPI0_239
.LPC0_239:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	mov	r1, #6
	bl	ftruncate
	mov	r5, r0
	ldr	r0, .LCPI0_240
	ldr	r1, .LCPI0_241
	mov	r2, r5
.LPC0_240:
	add	r0, pc, r0
.LPC0_241:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_173
@ %bb.172:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_242
	mov	r2, r0
.LPC0_242:
	add	r1, pc, r1
.LBB0_173:
	ldr	r0, .LCPI0_243
.LPC0_243:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	dup
	ldr	r1, .LCPI0_244
	mov	r2, #1
	mov	r5, r0
.LPC0_244:
	add	r1, pc, r1
	bl	write
	mov	r1, sp
	mov	r0, r6
	bl	fstat
	ldr	r1, [sp, #44]
	ldr	r0, .LCPI0_245
.LPC0_245:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	mov	r1, #20
	bl	dup2
	mov	r1, r0
	ldr	r0, .LCPI0_246
.LPC0_246:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	close
	mov	r0, r5
	bl	close
	mov	r0, #20
	mov	r1, #2
	bl	ftruncate
	mov	r5, r0
	ldr	r0, .LCPI0_247
	ldr	r1, .LCPI0_248
	mov	r2, r5
.LPC0_247:
	add	r0, pc, r0
.LPC0_248:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_175
@ %bb.174:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_249
	mov	r2, r0
.LPC0_249:
	add	r1, pc, r1
.LBB0_175:
	ldr	r0, .LCPI0_250
.LPC0_250:
	add	r0, pc, r0
	bl	printf
	mov	r0, #20
	bl	close
	mov	r0, #20
	mov	r1, #2
	bl	ftruncate
	mov	r5, r0
	ldr	r0, .LCPI0_251
	ldr	r1, .LCPI0_252
	mov	r2, r5
.LPC0_251:
	add	r0, pc, r0
.LPC0_252:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_177
@ %bb.176:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_253
	mov	r2, r0
.LPC0_253:
	add	r1, pc, r1
.LBB0_177:
	ldr	r0, .LCPI0_254
.LPC0_254:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #288
	mov	r1, #1
	bl	truncate
	mov	r5, r0
	ldr	r0, .LCPI0_255
	ldr	r1, .LCPI0_256
	mov	r2, r5
.LPC0_255:
	add	r0, pc, r0
.LPC0_256:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_179
@ %bb.178:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_257
	mov	r2, r0
.LPC0_257:
	add	r1, pc, r1
.LBB0_179:
	ldr	r0, .LCPI0_258
.LPC0_258:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #288
	bl	unlink
	add	r0, sp, #280
	bl	mkdtemp
	mov	r5, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_259
	mov	r2, #0
	ldr	r1, .LCPI0_260
	mvneq	r2, #0
.LPC0_259:
	add	r0, pc, r0
.LPC0_260:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #0
	mov	r1, r4
	mov	r2, r4
	bne	.LBB0_181
@ %bb.180:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_261
	mov	r2, r0
.LPC0_261:
	add	r1, pc, r1
.LBB0_181:
	ldr	r0, .LCPI0_262
.LPC0_262:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #280
	bl	rmdir
	mov	r5, r0
	ldr	r0, .LCPI0_263
	ldr	r1, .LCPI0_264
	mov	r2, r5
.LPC0_263:
	add	r0, pc, r0
.LPC0_264:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r1, r4
	mov	r2, r4
	bgt	.LBB0_183
@ %bb.182:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r1, .LCPI0_265
	mov	r2, r0
.LPC0_265:
	add	r1, pc, r1
.LBB0_183:
	ldr	r0, .LCPI0_266
.LPC0_266:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #272
	bl	mkstemp
	mov	r5, r0
	ldr	r0, .LCPI0_267
	ldr	r1, .LCPI0_268
	mov	r2, r5
.LPC0_267:
	add	r0, pc, r0
.LPC0_268:
	add	r1, pc, r1
	bl	printf
	cmn	r5, #1
	mov	r2, r4
	bgt	.LBB0_185
@ %bb.184:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r4, .LCPI0_269
	mov	r2, r0
.LPC0_269:
	add	r4, pc, r4
.LBB0_185:
	ldr	r0, .LCPI0_270
	mov	r1, r4
.LPC0_270:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #296
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.186:
.LCPI0_88:
	.long	.L.str.53-(.LPC0_88+8)
.LCPI0_89:
	.long	.L.str.52-(.LPC0_89+8)
.LCPI0_90:
	.long	.L.str.23-(.LPC0_90+8)
.LCPI0_91:
	.long	.L.str.51-(.LPC0_91+8)
.LCPI0_92:
	.long	.L.str.29-(.LPC0_92+8)
.LCPI0_93:
	.long	.L.str.53-(.LPC0_93+8)
.LCPI0_94:
	.long	.L.str.52-(.LPC0_94+8)
.LCPI0_95:
	.long	.L.str.1-(.LPC0_95+8)
.LCPI0_96:
	.long	.L.str.51-(.LPC0_96+8)
.LCPI0_97:
	.long	.L.str.30-(.LPC0_97+8)
.LCPI0_98:
	.long	.L.str.52-(.LPC0_98+8)
.LCPI0_99:
	.long	.L.str.54-(.LPC0_99+8)
.LCPI0_100:
	.long	.L.str.31-(.LPC0_100+8)
.LCPI0_101:
	.long	.L.str.53-(.LPC0_101+8)
.LCPI0_102:
	.long	.L.str.52-(.LPC0_102+8)
.LCPI0_103:
	.long	.L.str.7-(.LPC0_103+8)
.LCPI0_104:
	.long	.L.str.51-(.LPC0_104+8)
.LCPI0_105:
	.long	.L.str.32-(.LPC0_105+8)
.LCPI0_106:
	.long	.L.str.53-(.LPC0_106+8)
.LCPI0_107:
	.long	.L.str.52-(.LPC0_107+8)
.LCPI0_108:
	.long	.L.str.6-(.LPC0_108+8)
.LCPI0_109:
	.long	.L.str.51-(.LPC0_109+8)
.LCPI0_110:
	.long	.L.str.33-(.LPC0_110+8)
.LCPI0_111:
	.long	.L.str.53-(.LPC0_111+8)
.LCPI0_112:
	.long	.L.str.52-(.LPC0_112+8)
.LCPI0_113:
	.long	.L.str.35-(.LPC0_113+8)
.LCPI0_114:
	.long	.L.str.51-(.LPC0_114+8)
.LCPI0_115:
	.long	.L.str.36-(.LPC0_115+8)
.LCPI0_116:
	.long	.L.str.53-(.LPC0_116+8)
.LCPI0_117:
	.long	.L.str.52-(.LPC0_117+8)
.LCPI0_118:
	.long	.L.str.37-(.LPC0_118+8)
.LCPI0_119:
	.long	.L.str.55-(.LPC0_119+8)
.LCPI0_120:
	.long	.L.str.38-(.LPC0_120+8)
.LCPI0_121:
	.long	.L.str.39-(.LPC0_121+8)
.LCPI0_122:
	.long	.L.str.41-(.LPC0_122+8)
.LCPI0_123:
	.long	.L.str.51-(.LPC0_123+8)
.LCPI0_124:
	.long	.L.str.40-(.LPC0_124+8)
.LCPI0_125:
	.long	.L.str.53-(.LPC0_125+8)
.LCPI0_126:
	.long	.L.str.52-(.LPC0_126+8)
.LCPI0_127:
	.long	.L.str.42-(.LPC0_127+8)
.LCPI0_128:
	.long	.L.str.51-(.LPC0_128+8)
.LCPI0_129:
	.long	.L.str.53-(.LPC0_129+8)
.LCPI0_130:
	.long	.L.str.52-(.LPC0_130+8)
.LCPI0_131:
	.long	.L.str.6-(.LPC0_131+8)
.LCPI0_132:
	.long	.L.str.1-(.LPC0_132+8)
.LCPI0_133:
	.long	.L.str.44-(.LPC0_133+8)
.LCPI0_134:
	.long	.L.str.51-(.LPC0_134+8)
.LCPI0_135:
	.long	.L.str.43-(.LPC0_135+8)
.LCPI0_136:
	.long	.L.str.53-(.LPC0_136+8)
.LCPI0_137:
	.long	.L.str.52-(.LPC0_137+8)
.LCPI0_138:
	.long	.L.str.7-(.LPC0_138+8)
.LCPI0_139:
	.long	.L.str.6-(.LPC0_139+8)
.LCPI0_140:
	.long	.L.str.51-(.LPC0_140+8)
.LCPI0_141:
	.long	.L.str.45-(.LPC0_141+8)
.LCPI0_142:
	.long	.L.str.53-(.LPC0_142+8)
.LCPI0_143:
	.long	.L.str.52-(.LPC0_143+8)
.LCPI0_144:
	.long	.L.str.6-(.LPC0_144+8)
.LCPI0_145:
	.long	.L.str.7-(.LPC0_145+8)
.LCPI0_146:
	.long	.L.str.51-(.LPC0_146+8)
.LCPI0_147:
	.long	.L.str.46-(.LPC0_147+8)
.LCPI0_148:
	.long	.L.str.53-(.LPC0_148+8)
.LCPI0_149:
	.long	.L.str.52-(.LPC0_149+8)
.LCPI0_150:
	.long	.L.str.6-(.LPC0_150+8)
.LCPI0_151:
	.long	.L.str.48-(.LPC0_151+8)
.LCPI0_152:
	.long	.L.str.51-(.LPC0_152+8)
.LCPI0_153:
	.long	.L.str.47-(.LPC0_153+8)
.LCPI0_154:
	.long	.L.str.53-(.LPC0_154+8)
.LCPI0_155:
	.long	.L.str.52-(.LPC0_155+8)
.LCPI0_156:
	.long	.L.str.1-(.LPC0_156+8)
.LCPI0_157:
	.long	.L.str.48-(.LPC0_157+8)
.LCPI0_158:
	.long	.L.str.50-(.LPC0_158+8)
.LCPI0_159:
	.long	.L.str.51-(.LPC0_159+8)
.LCPI0_160:
	.long	.L.str.49-(.LPC0_160+8)
.LCPI0_161:
	.long	.L.str.53-(.LPC0_161+8)
.LCPI0_162:
	.long	.L.str.52-(.LPC0_162+8)
.LCPI0_163:
	.long	.L.str.48-(.LPC0_163+8)
.LCPI0_164:
	.long	.L.str.51-(.LPC0_164+8)
.LCPI0_165:
	.long	.L.str.49-(.LPC0_165+8)
.LCPI0_166:
	.long	.L.str.53-(.LPC0_166+8)
.LCPI0_167:
	.long	.L.str.52-(.LPC0_167+8)
.LCPI0_168:
	.long	.L.str.63-(.LPC0_168+8)
.LCPI0_169:
	.long	.L.str.55-(.LPC0_169+8)
.LCPI0_170:
	.long	.L.str.64-(.LPC0_170+8)
.LCPI0_171:
	.long	.L.str.51-(.LPC0_171+8)
.LCPI0_172:
	.long	.L.str.65-(.LPC0_172+8)
.LCPI0_173:
	.long	.L.str.53-(.LPC0_173+8)
.LCPI0_174:
	.long	.L.str.52-(.LPC0_174+8)
.LCPI0_175:
	.long	.L.str.63-(.LPC0_175+8)
.LCPI0_176:
	.long	.L.str.51-(.LPC0_176+8)
.LCPI0_177:
	.long	.L.str.66-(.LPC0_177+8)
.LCPI0_178:
	.long	.L.str.53-(.LPC0_178+8)
.LCPI0_179:
	.long	.L.str.52-(.LPC0_179+8)
.LCPI0_180:
	.long	.L.str.63-(.LPC0_180+8)
.LCPI0_181:
	.long	.L.str.51-(.LPC0_181+8)
.LCPI0_182:
	.long	.L.str.67-(.LPC0_182+8)
.LCPI0_183:
	.long	.L.str.68-(.LPC0_183+8)
.LCPI0_184:
	.long	.L.str.53-(.LPC0_184+8)
.LCPI0_185:
	.long	.L.str.52-(.LPC0_185+8)
.LCPI0_186:
	.long	.L.str.63-(.LPC0_186+8)
.LCPI0_187:
	.long	.L.str.51-(.LPC0_187+8)
.LCPI0_188:
	.long	.L.str.68-(.LPC0_188+8)
.LCPI0_189:
	.long	.L.str.53-(.LPC0_189+8)
.LCPI0_190:
	.long	.L.str.52-(.LPC0_190+8)
.LCPI0_191:
	.long	.L.str.69-(.LPC0_191+8)
.LCPI0_192:
	.long	.L.str.51-(.LPC0_192+8)
.LCPI0_193:
	.long	.L.str.68-(.LPC0_193+8)
.LCPI0_194:
	.long	.L.str.53-(.LPC0_194+8)
.LCPI0_195:
	.long	.L.str.52-(.LPC0_195+8)
.LCPI0_196:
	.long	.L.str.1-(.LPC0_196+8)
.LCPI0_197:
	.long	.L.str.51-(.LPC0_197+8)
.LCPI0_198:
	.long	.L.str.70-(.LPC0_198+8)
.LCPI0_199:
	.long	.L.str.53-(.LPC0_199+8)
.LCPI0_200:
	.long	.L.str.52-(.LPC0_200+8)
.LCPI0_201:
	.long	.L.str.72-(.LPC0_201+8)
.LCPI0_202:
	.long	.L.str.51-(.LPC0_202+8)
.LCPI0_203:
	.long	.L.str.71-(.LPC0_203+8)
.LCPI0_204:
	.long	.L.str.53-(.LPC0_204+8)
.LCPI0_205:
	.long	.L.str.52-(.LPC0_205+8)
.LCPI0_206:
	.long	.L.str.9-(.LPC0_206+8)
.LCPI0_207:
	.long	.L.str.51-(.LPC0_207+8)
.LCPI0_208:
	.long	.L.str.73-(.LPC0_208+8)
.LCPI0_209:
	.long	.L.str.53-(.LPC0_209+8)
.LCPI0_210:
	.long	.L.str.52-(.LPC0_210+8)
.LCPI0_211:
	.long	.L.str.1-(.LPC0_211+8)
.LCPI0_212:
	.long	.L.str.9-(.LPC0_212+8)
.LCPI0_213:
	.long	.L.str.51-(.LPC0_213+8)
.LCPI0_214:
	.long	.L.str.5-(.LPC0_214+8)
.LCPI0_215:
	.long	.L.str.53-(.LPC0_215+8)
.LCPI0_216:
	.long	.L.str.52-(.LPC0_216+8)
.LCPI0_217:
	.long	.L.str.1-(.LPC0_217+8)
.LCPI0_218:
	.long	.L.str.74-(.LPC0_218+8)
.LCPI0_219:
	.long	.L.str.75-(.LPC0_219+8)
.LCPI0_220:
	.long	.L.str.76-(.LPC0_220+8)
.LCPI0_221:
	.long	.L.str.63-(.LPC0_221+8)
.LCPI0_222:
	.long	.L.str.7-(.LPC0_222+8)
.LCPI0_223:
	.long	.L.str.9-(.LPC0_223+8)
.LCPI0_224:
	.long	.L.str.51-(.LPC0_224+8)
.LCPI0_225:
	.long	.L.str.77-(.LPC0_225+8)
.LCPI0_226:
	.long	.L.str.53-(.LPC0_226+8)
.LCPI0_227:
	.long	.L.str.52-(.LPC0_227+8)
.LCPI0_228:
	.long	.L.str.78-(.LPC0_228+8)
.LCPI0_229:
	.long	.L.str.79-(.LPC0_229+8)
.LCPI0_230:
	.long	.L.str.81-(.LPC0_230+8)
.LCPI0_231:
	.long	.L.str.82-(.LPC0_231+8)
.LCPI0_232:
	.long	.L.str.84-(.LPC0_232+8)
.LCPI0_233:
	.long	.L.str.85-(.LPC0_233+8)
.LCPI0_234:
	.long	.L.str.86-(.LPC0_234+8)
.LCPI0_235:
	.long	.L.str.87-(.LPC0_235+8)
.LCPI0_236:
	.long	.L.str.51-(.LPC0_236+8)
.LCPI0_237:
	.long	.L.str.88-(.LPC0_237+8)
.LCPI0_238:
	.long	.L.str.53-(.LPC0_238+8)
.LCPI0_239:
	.long	.L.str.52-(.LPC0_239+8)
.LCPI0_240:
	.long	.L.str.51-(.LPC0_240+8)
.LCPI0_241:
	.long	.L.str.89-(.LPC0_241+8)
.LCPI0_242:
	.long	.L.str.53-(.LPC0_242+8)
.LCPI0_243:
	.long	.L.str.52-(.LPC0_243+8)
.LCPI0_244:
	.long	.L.str.90-(.LPC0_244+8)
.LCPI0_245:
	.long	.L.str.91-(.LPC0_245+8)
.LCPI0_246:
	.long	.L.str.84-(.LPC0_246+8)
.LCPI0_247:
	.long	.L.str.51-(.LPC0_247+8)
.LCPI0_248:
	.long	.L.str.92-(.LPC0_248+8)
.LCPI0_249:
	.long	.L.str.53-(.LPC0_249+8)
.LCPI0_250:
	.long	.L.str.52-(.LPC0_250+8)
.LCPI0_251:
	.long	.L.str.51-(.LPC0_251+8)
.LCPI0_252:
	.long	.L.str.93-(.LPC0_252+8)
.LCPI0_253:
	.long	.L.str.53-(.LPC0_253+8)
.LCPI0_254:
	.long	.L.str.52-(.LPC0_254+8)
.LCPI0_255:
	.long	.L.str.51-(.LPC0_255+8)
.LCPI0_256:
	.long	.L.str.94-(.LPC0_256+8)
.LCPI0_257:
	.long	.L.str.53-(.LPC0_257+8)
.LCPI0_258:
	.long	.L.str.52-(.LPC0_258+8)
.LCPI0_259:
	.long	.L.str.51-(.LPC0_259+8)
.LCPI0_260:
	.long	.L.str.95-(.LPC0_260+8)
.LCPI0_261:
	.long	.L.str.53-(.LPC0_261+8)
.LCPI0_262:
	.long	.L.str.52-(.LPC0_262+8)
.LCPI0_263:
	.long	.L.str.51-(.LPC0_263+8)
.LCPI0_264:
	.long	.L.str.77-(.LPC0_264+8)
.LCPI0_265:
	.long	.L.str.53-(.LPC0_265+8)
.LCPI0_266:
	.long	.L.str.52-(.LPC0_266+8)
.LCPI0_267:
	.long	.L.str.51-(.LPC0_267+8)
.LCPI0_268:
	.long	.L.str.96-(.LPC0_268+8)
.LCPI0_269:
	.long	.L.str.53-(.LPC0_269+8)
.LCPI0_270:
	.long	.L.str.52-(.LPC0_270+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function list
	.type	list,%function
	.code	32                              @ @list
list:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r2, .LCPI1_0
	add	r1, sp, #4
	ldr	r3, .LCPI1_1
	mov	r5, r0
.LPC1_0:
	add	r2, pc, r2
.LPC1_1:
	ldr	r3, [pc, r3]
	bl	scandir64
	mov	r4, r0
	ldr	r0, .LCPI1_2
	mov	r1, r5
	mov	r2, r4
.LPC1_2:
	add	r0, pc, r0
	bl	printf
	cmp	r4, #1
	blt	.LBB1_3
@ %bb.1:
	ldr	r8, .LCPI1_3
	mov	r6, #0
	ldr	r7, .LCPI1_4
	ldr	r5, .LCPI1_5
.LPC1_3:
	add	r8, pc, r8
.LPC1_4:
	add	r7, pc, r7
.LPC1_5:
	add	r5, pc, r5
.LBB1_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	mov	r2, r7
	ldr	r0, [r0, r6, lsl #2]
	ldrb	r1, [r0, #18]
	cmp	r1, #4
	add	r1, r0, #19
	moveq	r2, r8
	mov	r0, r5
	bl	printf
	ldr	r0, [sp, #4]
	ldr	r0, [r0, r6, lsl #2]
	bl	free
	add	r6, r6, #1
	cmp	r4, r6
	bne	.LBB1_2
.LBB1_3:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #4]
	bl	free
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
	.p2align	2
@ %bb.4:
.LCPI1_0:
	.long	plain-(.LPC1_0+8)
.LCPI1_1:
.Ltmp1:
	.long	alphasort64(GOT_PREL)-((.LPC1_1+8)-.Ltmp1)
.LCPI1_2:
	.long	.L.str.57-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.59-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.54-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.58-(.LPC1_5+8)
.Lfunc_end1:
	.size	list, .Lfunc_end1-list
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function show
	.type	show,%function
	.code	32                              @ @show
show:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#96
	sub	sp, sp, #96
	add	r1, sp, #8
	mov	r4, r0
	bl	stat
	cmn	r0, #1
	ble	.LBB2_2
@ %bb.1:
	ldr	r2, [sp, #24]
	ldr	r0, [sp, #52]
	ldr	r3, [sp, #28]
	lsl	r1, r2, #16
	and	r0, r0, r1, asr #31
	str	r0, [sp]
	ldr	r0, .LCPI2_0
	mov	r1, r4
.LPC2_0:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #96
	pop	{r4, pc}
.LBB2_2:
	mov	r2, r0
	ldr	r0, .LCPI2_1
	mov	r1, r4
.LPC2_1:
	add	r0, pc, r0
	bl	printf
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI2_2
	ldr	r1, .LCPI2_3
.LPC2_2:
	add	r0, pc, r0
.LPC2_3:
	add	r1, pc, r1
	add	sp, sp, #96
	pop	{r4, lr}
	b	printf
	.p2align	2
@ %bb.3:
.LCPI2_0:
	.long	.L.str.62-(.LPC2_0+8)
.LCPI2_1:
	.long	.L.str.51-(.LPC2_1+8)
.LCPI2_2:
	.long	.L.str.52-(.LPC2_2+8)
.LCPI2_3:
	.long	.L.str.53-(.LPC2_3+8)
.Lfunc_end2:
	.size	show, .Lfunc_end2-show
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function plain
	.type	plain,%function
	.code	32                              @ @plain
plain:
	.fnstart
@ %bb.0:
	ldrb	r0, [r0, #19]
	subs	r0, r0, #46
	movwne	r0, #1
	bx	lr
.Lfunc_end3:
	.size	plain, .Lfunc_end3-plain
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function late
	.type	late,%function
	.code	32                              @ @late
late:
	.fnstart
@ %bb.0:
	ldrb	r1, [r0, #11]
	mov	r0, #0
	cmp	r1, #97
	movwhi	r0, #1
	bx	lr
.Lfunc_end4:
	.size	late, .Lfunc_end4-late
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"mkdir"
	.size	.L.str, 6

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"a"
	.size	.L.str.1, 2

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"again"
	.size	.L.str.2, 6

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"no parent"
	.size	.L.str.3, 10

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"x/y"
	.size	.L.str.4, 4

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"inside"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"a/b"
	.size	.L.str.6, 4

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"a/one"
	.size	.L.str.7, 6

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"a/two"
	.size	.L.str.9, 6

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"22"
	.size	.L.str.10, 3

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"in a file"
	.size	.L.str.11, 10

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"a/one/c"
	.size	.L.str.12, 8

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"a/./b/../one"
	.size	.L.str.13, 13

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"a/three"
	.size	.L.str.14, 8

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"a/one/"
	.size	.L.str.15, 7

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"not empty"
	.size	.L.str.16, 10

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"a file"
	.size	.L.str.17, 7

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"a folder"
	.size	.L.str.18, 9

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"dot"
	.size	.L.str.19, 4

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"a/."
	.size	.L.str.20, 4

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"read a folder"
	.size	.L.str.21, 14

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"write to one"
	.size	.L.str.22, 13

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"one"
	.size	.L.str.23, 4

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"openat"
	.size	.L.str.24, 7

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"mkdirat"
	.size	.L.str.25, 8

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"c"
	.size	.L.str.26, 2

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"unlinkat"
	.size	.L.str.27, 9

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"at a file"
	.size	.L.str.28, 10

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"no such"
	.size	.L.str.29, 8

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"entries"
	.size	.L.str.30, 8

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"closedir"
	.size	.L.str.31, 9

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"opendir"
	.size	.L.str.32, 8

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"chdir"
	.size	.L.str.33, 6

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"/a/b"
	.size	.L.str.35, 5

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"short"
	.size	.L.str.36, 6

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"three"
	.size	.L.str.37, 6

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"333"
	.size	.L.str.38, 4

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"../b/three"
	.size	.L.str.39, 11

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"up"
	.size	.L.str.40, 3

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"../.."
	.size	.L.str.41, 6

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"nowhere"
	.size	.L.str.42, 8

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"into itself"
	.size	.L.str.43, 12

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"a/b/a"
	.size	.L.str.44, 6

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"file to folder"
	.size	.L.str.45, 15

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"folder to file"
	.size	.L.str.46, 15

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"move"
	.size	.L.str.47, 5

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"moved"
	.size	.L.str.48, 6

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"remove"
	.size	.L.str.49, 7

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"moved/three"
	.size	.L.str.50, 12

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"%s %ld"
	.size	.L.str.51, 7

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"%s%s\n"
	.size	.L.str.52, 6

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	" "
	.size	.L.str.53, 2

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.zero	1
	.size	.L.str.54, 1

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"w"
	.size	.L.str.55, 2

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"%s has %d:"
	.size	.L.str.57, 11

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	" %s%s"
	.size	.L.str.58, 6

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"/"
	.size	.L.str.59, 2

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"%s has %d late:"
	.size	.L.str.61, 16

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"%s %o %d %ld\n"
	.size	.L.str.62, 14

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"locked"
	.size	.L.str.63, 7

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"text"
	.size	.L.str.64, 5

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"chmod"
	.size	.L.str.65, 6

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"write"
	.size	.L.str.66, 6

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"read"
	.size	.L.str.67, 5

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"access"
	.size	.L.str.68, 7

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"missing"
	.size	.L.str.69, 8

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"shut"
	.size	.L.str.70, 5

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"create"
	.size	.L.str.71, 7

	.type	.L.str.72,%object               @ @.str.72
.L.str.72:
	.asciz	"a/new"
	.size	.L.str.72, 6

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"unlink"
	.size	.L.str.73, 7

	.type	.L.str.74,%object               @ @.str.74
.L.str.74:
	.asciz	"%o"
	.size	.L.str.74, 3

	.type	.L.str.75,%object               @ @.str.75
.L.str.75:
	.asciz	"mine"
	.size	.L.str.75, 5

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	" %o\n"
	.size	.L.str.76, 5

	.type	.L.str.77,%object               @ @.str.77
.L.str.77:
	.asciz	"rmdir"
	.size	.L.str.77, 6

	.type	.L__const.temporary.bad,%object @ @__const.temporary.bad
.L__const.temporary.bad:
	.asciz	"tXXXXX"
	.size	.L__const.temporary.bad, 7

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"scratch"
	.size	.L.str.78, 8

	.type	.L.str.79,%object               @ @.str.79
.L.str.79:
	.asciz	"%s %ld\n"
	.size	.L.str.79, 8

	.type	.L.str.81,%object               @ @.str.81
.L.str.81:
	.asciz	"%ld"
	.size	.L.str.81, 4

	.type	.L.str.82,%object               @ @.str.82
.L.str.82:
	.asciz	" %c"
	.size	.L.str.82, 4

	.type	.L.str.84,%object               @ @.str.84
.L.str.84:
	.asciz	" %d\n"
	.size	.L.str.84, 5

	.type	.L.str.85,%object               @ @.str.85
.L.str.85:
	.asciz	"tXXXXXX"
	.size	.L.str.85, 8

	.type	.L.str.86,%object               @ @.str.86
.L.str.86:
	.asciz	"%o %d\n"
	.size	.L.str.86, 7

	.type	.L.str.87,%object               @ @.str.87
.L.str.87:
	.asciz	"0123456789"
	.size	.L.str.87, 11

	.type	.L.str.88,%object               @ @.str.88
.L.str.88:
	.asciz	"shorter"
	.size	.L.str.88, 8

	.type	.L.str.89,%object               @ @.str.89
.L.str.89:
	.asciz	"longer"
	.size	.L.str.89, 7

	.type	.L.str.90,%object               @ @.str.90
.L.str.90:
	.asciz	"z"
	.size	.L.str.90, 2

	.type	.L.str.91,%object               @ @.str.91
.L.str.91:
	.asciz	"%d"
	.size	.L.str.91, 3

	.type	.L.str.92,%object               @ @.str.92
.L.str.92:
	.asciz	"still open"
	.size	.L.str.92, 11

	.type	.L.str.93,%object               @ @.str.93
.L.str.93:
	.asciz	"closed"
	.size	.L.str.93, 7

	.type	.L.str.94,%object               @ @.str.94
.L.str.94:
	.asciz	"by name"
	.size	.L.str.94, 8

	.type	.L.str.95,%object               @ @.str.95
.L.str.95:
	.asciz	"folder"
	.size	.L.str.95, 7

	.type	.L.str.96,%object               @ @.str.96
.L.str.96:
	.asciz	"bad name"
	.size	.L.str.96, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym plain
	.addrsig_sym alphasort64
	.addrsig_sym late
	.addrsig_sym alphasort
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
