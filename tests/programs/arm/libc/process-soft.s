# exit: 21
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
	.file	"process.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#244
	sub	sp, sp, #244
	.pad	#1024
	sub	sp, sp, #1024
	cmp	r0, #2
	blt	.LBB0_2
@ %bb.1:
	mov	r5, r0
	mov	r4, r1
	ldr	r0, [r1, #4]
	ldr	r1, .LCPI0_295
.LPC0_0:
	add	r1, pc, r1
	bl	strcmp
	cmp	r0, #0
	beq	.LBB0_194
.LBB0_2:
	ldr	r9, .LCPI0_296
	add	r0, sp, #988
	mov	r7, #0
.LPC0_20:
	ldr	r9, [pc, r9]
	str	r0, [r9]
	ldr	r0, .LCPI0_297
.LPC0_21:
	add	r0, pc, r0
	ldmib	r0, {r1, r2}
	ldr	r0, [r0, #12]
	str	r2, [sp, #1000]
	mov	r2, #1
	str	r0, [sp, #1004]
	str	r1, [sp, #996]
	ldr	r0, .LCPI0_298
.LPC0_22:
	ldr	r0, [pc, r0]
	str	r0, [sp, #992]
	str	r7, [sp, #988]
	str	r7, [sp, #984]
	ldr	r0, .LCPI0_299
.LPC0_23:
	add	r0, pc, r0
	str	r0, [sp, #980]
	ldr	r0, .LCPI0_300
.LPC0_24:
	add	r0, pc, r0
	str	r0, [sp, #976]
	ldr	r0, .LCPI0_301
	ldr	r1, .LCPI0_302
.LPC0_25:
	add	r0, pc, r0
.LPC0_26:
	add	r1, pc, r1
	bl	setenv
	ldr	r4, .LCPI0_303
	movw	r1, #493
.LPC0_27:
	add	r4, pc, r4
	mov	r0, r4
	bl	mkdir
	ldr	r5, .LCPI0_304
	mov	r1, r4
.LPC0_28:
	add	r5, pc, r5
	mov	r0, r5
	bl	fopen
	mov	r6, r0
	ldr	r0, .LCPI0_305
	mov	r1, #21
	mov	r2, #1
.LPC0_29:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	bl	fclose
	mov	r0, r5
	movw	r1, #493
	bl	chmod
	ldr	r5, .LCPI0_306
	mov	r1, r4
.LPC0_30:
	add	r5, pc, r5
	mov	r0, r5
	bl	fopen
	mov	r6, r0
	ldr	r0, .LCPI0_307
	mov	r1, #46
	mov	r2, #1
.LPC0_31:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	bl	fclose
	mov	r0, r5
	movw	r1, #493
	bl	chmod
	ldr	r5, .LCPI0_308
	mov	r1, r4
.LPC0_32:
	add	r5, pc, r5
	mov	r0, r5
	bl	fopen
	mov	r6, r0
	ldr	r0, .LCPI0_309
	mov	r1, #2
	mov	r2, #1
.LPC0_33:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	bl	fclose
	mov	r0, r5
	mov	r1, #420
	bl	chmod
	ldr	r5, .LCPI0_310
	mov	r1, r4
.LPC0_34:
	add	r5, pc, r5
	mov	r0, r5
	bl	fopen
	mov	r6, r0
	ldr	r0, .LCPI0_311
	mov	r1, #11
	mov	r2, #1
.LPC0_35:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	bl	fclose
	mov	r0, r5
	movw	r1, #493
	bl	chmod
	ldr	r5, .LCPI0_312
	mov	r1, r4
.LPC0_36:
	add	r5, pc, r5
	mov	r0, r5
	bl	fopen
	mov	r4, r0
	ldr	r0, .LCPI0_313
	mov	r1, #20
	mov	r2, #1
.LPC0_37:
	add	r0, pc, r0
	mov	r3, r4
	bl	fwrite
	mov	r0, r4
	bl	fclose
	mov	r0, r5
	movw	r1, #493
	bl	chmod
	mov	r0, #0
	str	r7, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_209
@ %bb.3:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_5
@ %bb.4:
	ldr	r0, .LCPI0_314
.LPC0_42:
	add	r0, pc, r0
	b	.LBB0_6
.LBB0_5:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_315
.LPC0_41:
	add	r0, pc, r0
.LBB0_6:
	ldr	r1, .LCPI0_316
.LPC0_43:
	add	r1, pc, r1
	bl	printf
	ldr	r8, .LCPI0_317
.LPC0_44:
	ldr	r8, [pc, r8]
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_213
@ %bb.7:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_9
@ %bb.8:
	ldr	r0, .LCPI0_318
.LPC0_49:
	add	r0, pc, r0
	b	.LBB0_10
.LBB0_9:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_319
.LPC0_48:
	add	r0, pc, r0
.LBB0_10:
	ldr	r1, .LCPI0_320
.LPC0_50:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_217
@ %bb.11:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_13
@ %bb.12:
	ldr	r0, .LCPI0_321
.LPC0_55:
	add	r0, pc, r0
	b	.LBB0_14
.LBB0_13:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_322
.LPC0_54:
	add	r0, pc, r0
.LBB0_14:
	ldr	r1, .LCPI0_323
.LPC0_56:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r4, #0
	mov	r0, #0
	str	r4, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_221
@ %bb.15:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_17
@ %bb.16:
	ldr	r0, .LCPI0_324
.LPC0_66:
	add	r0, pc, r0
	b	.LBB0_18
.LBB0_17:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_325
.LPC0_65:
	add	r0, pc, r0
.LBB0_18:
	ldr	r1, .LCPI0_326
.LPC0_67:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r4, #0
	mov	r0, #0
	str	r4, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_227
@ %bb.19:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_21
@ %bb.20:
	ldr	r0, .LCPI0_327
.LPC0_75:
	add	r0, pc, r0
	b	.LBB0_22
.LBB0_21:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_328
.LPC0_74:
	add	r0, pc, r0
.LBB0_22:
	ldr	r1, .LCPI0_329
.LPC0_76:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r4, #0
	mov	r0, #0
	str	r4, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_231
@ %bb.23:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_25
@ %bb.24:
	ldr	r0, .LCPI0_330
.LPC0_84:
	add	r0, pc, r0
	b	.LBB0_26
.LBB0_25:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_331
.LPC0_83:
	add	r0, pc, r0
.LBB0_26:
	ldr	r1, .LCPI0_332
.LPC0_85:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r4, #0
	mov	r0, #0
	str	r4, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_233
@ %bb.27:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_29
@ %bb.28:
	ldr	r0, .LCPI0_333
.LPC0_92:
	add	r0, pc, r0
	b	.LBB0_30
.LBB0_29:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_334
.LPC0_91:
	add	r0, pc, r0
.LBB0_30:
	ldr	r1, .LCPI0_335
.LPC0_93:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_240
@ %bb.31:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_33
@ %bb.32:
	ldr	r0, .LCPI0_336
.LPC0_98:
	add	r0, pc, r0
	b	.LBB0_34
.LBB0_33:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_337
.LPC0_97:
	add	r0, pc, r0
.LBB0_34:
	ldr	r1, .LCPI0_338
.LPC0_99:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_247
@ %bb.35:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_37
@ %bb.36:
	ldr	r0, .LCPI0_339
.LPC0_106:
	add	r0, pc, r0
	b	.LBB0_38
.LBB0_37:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_340
.LPC0_105:
	add	r0, pc, r0
.LBB0_38:
	ldr	r1, .LCPI0_341
.LPC0_107:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_252
@ %bb.39:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_41
@ %bb.40:
	ldr	r0, .LCPI0_342
.LPC0_114:
	add	r0, pc, r0
	b	.LBB0_42
.LBB0_41:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_343
.LPC0_113:
	add	r0, pc, r0
.LBB0_42:
	ldr	r1, .LCPI0_344
.LPC0_115:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_258
@ %bb.43:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_45
@ %bb.44:
	ldr	r0, .LCPI0_345
.LPC0_122:
	add	r0, pc, r0
	b	.LBB0_46
.LBB0_45:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_346
.LPC0_121:
	add	r0, pc, r0
.LBB0_46:
	ldr	r1, .LCPI0_347
.LPC0_123:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r4, #0
	mov	r0, #0
	str	r4, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_262
@ %bb.47:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_49
@ %bb.48:
	ldr	r0, .LCPI0_348
.LPC0_131:
	add	r0, pc, r0
	b	.LBB0_50
.LBB0_49:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_349
.LPC0_130:
	add	r0, pc, r0
.LBB0_50:
	ldr	r1, .LCPI0_350
.LPC0_132:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_266
@ %bb.51:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_53
@ %bb.52:
	ldr	r0, .LCPI0_351
.LPC0_138:
	add	r0, pc, r0
	b	.LBB0_54
.LBB0_53:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_352
.LPC0_137:
	add	r0, pc, r0
.LBB0_54:
	ldr	r1, .LCPI0_353
.LPC0_139:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_270
@ %bb.55:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_57
@ %bb.56:
	ldr	r0, .LCPI0_354
.LPC0_145:
	add	r0, pc, r0
	b	.LBB0_58
.LBB0_57:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_355
.LPC0_144:
	add	r0, pc, r0
.LBB0_58:
	ldr	r1, .LCPI0_356
.LPC0_146:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_277
@ %bb.59:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_61
@ %bb.60:
	ldr	r0, .LCPI0_357
.LPC0_152:
	add	r0, pc, r0
	b	.LBB0_62
.LBB0_61:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_358
.LPC0_151:
	add	r0, pc, r0
.LBB0_62:
	ldr	r1, .LCPI0_359
.LPC0_153:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_281
@ %bb.63:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_65
@ %bb.64:
	ldr	r0, .LCPI0_360
.LPC0_159:
	add	r0, pc, r0
	b	.LBB0_66
.LBB0_65:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_361
.LPC0_158:
	add	r0, pc, r0
.LBB0_66:
	ldr	r1, .LCPI0_362
.LPC0_160:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_284
@ %bb.67:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_69
@ %bb.68:
	ldr	r0, .LCPI0_363
.LPC0_165:
	add	r0, pc, r0
	b	.LBB0_70
.LBB0_69:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_364
.LPC0_164:
	add	r0, pc, r0
.LBB0_70:
	ldr	r1, .LCPI0_365
.LPC0_166:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_366
	mov	r2, #1
	ldr	r1, .LCPI0_367
.LPC0_167:
	add	r0, pc, r0
.LPC0_168:
	add	r1, pc, r1
	bl	setenv
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_290
@ %bb.71:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_73
@ %bb.72:
	ldr	r0, .LCPI0_368
.LPC0_175:
	add	r0, pc, r0
	b	.LBB0_74
.LBB0_73:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_369
.LPC0_174:
	add	r0, pc, r0
.LBB0_74:
	ldr	r1, .LCPI0_370
.LPC0_176:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	str	r0, [sp, #208]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_294
@ %bb.75:
	add	r1, sp, #208
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #208]
	ands	r2, r0, #127
	beq	.LBB0_77
@ %bb.76:
	ldr	r0, .LCPI0_371
.LPC0_183:
	add	r0, pc, r0
	b	.LBB0_78
.LBB0_77:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_372
.LPC0_182:
	add	r0, pc, r0
.LBB0_78:
	ldr	r1, .LCPI0_373
.LPC0_184:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_374
	mov	r2, #1
	ldr	r1, .LCPI0_375
.LPC0_185:
	add	r0, pc, r0
.LPC0_186:
	add	r1, pc, r1
	bl	setenv
	ldr	r0, .LCPI0_376
.LPC0_187:
	add	r0, pc, r0
	bl	system
	ands	r2, r0, #127
	beq	.LBB0_80
@ %bb.79:
	ldr	r0, .LCPI0_377
.LPC0_189:
	add	r0, pc, r0
	b	.LBB0_81
.LBB0_80:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_378
.LPC0_188:
	add	r0, pc, r0
.LBB0_81:
	ldr	r1, .LCPI0_379
.LPC0_190:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_380
.LPC0_191:
	add	r0, pc, r0
	bl	system
	ands	r2, r0, #127
	beq	.LBB0_83
@ %bb.82:
	ldr	r0, .LCPI0_381
.LPC0_193:
	add	r0, pc, r0
	b	.LBB0_84
.LBB0_83:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_382
.LPC0_192:
	add	r0, pc, r0
.LBB0_84:
	ldr	r1, .LCPI0_383
.LPC0_194:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_384
.LPC0_195:
	add	r0, pc, r0
	bl	system
	ands	r2, r0, #127
	beq	.LBB0_86
@ %bb.85:
	ldr	r0, .LCPI0_385
.LPC0_197:
	add	r0, pc, r0
	b	.LBB0_87
.LBB0_86:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_386
.LPC0_196:
	add	r0, pc, r0
.LBB0_87:
	ldr	r1, .LCPI0_387
.LPC0_198:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #0
	bl	system
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_388
	movwne	r1, #1
.LPC0_199:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_389
.LPC0_200:
	add	r0, pc, r0
	bl	system
	ands	r2, r0, #127
	beq	.LBB0_89
@ %bb.88:
	ldr	r0, .LCPI0_390
.LPC0_202:
	add	r0, pc, r0
	b	.LBB0_90
.LBB0_89:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_391
.LPC0_201:
	add	r0, pc, r0
.LBB0_90:
	ldr	r1, .LCPI0_392
.LPC0_203:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_393
	ldr	r1, .LCPI0_394
.LPC0_204:
	add	r0, pc, r0
.LPC0_205:
	add	r1, pc, r1
	bl	popen
	mov	r4, r0
	add	r0, sp, #1012
	mov	r1, #256
	mov	r2, r4
	bl	fgets
	cmp	r0, #0
	beq	.LBB0_93
@ %bb.91:
	ldr	r5, .LCPI0_395
	add	r6, sp, #1012
.LPC0_206:
	add	r5, pc, r5
.LBB0_92:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	bl	printf
	mov	r0, r6
	mov	r1, #256
	mov	r2, r4
	bl	fgets
	cmp	r0, #0
	bne	.LBB0_92
.LBB0_93:
	mov	r0, r4
	bl	pclose
	ands	r2, r0, #127
	beq	.LBB0_95
@ %bb.94:
	ldr	r0, .LCPI0_396
.LPC0_208:
	add	r0, pc, r0
	b	.LBB0_96
.LBB0_95:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_397
.LPC0_207:
	add	r0, pc, r0
.LBB0_96:
	ldr	r1, .LCPI0_398
.LPC0_209:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_399
	ldr	r1, .LCPI0_400
.LPC0_210:
	add	r0, pc, r0
.LPC0_211:
	add	r1, pc, r1
	bl	popen
	mov	r4, r0
	ldr	r0, .LCPI0_401
	mov	r1, #6
	mov	r2, #1
.LPC0_212:
	add	r0, pc, r0
	mov	r3, r4
	bl	fwrite
	mov	r0, r4
	bl	fflush
	mov	r0, r4
	bl	pclose
	ands	r2, r0, #127
	beq	.LBB0_98
@ %bb.97:
	ldr	r0, .LCPI0_402
.LPC0_214:
	add	r0, pc, r0
	b	.LBB0_99
.LBB0_98:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_403
.LPC0_213:
	add	r0, pc, r0
.LBB0_99:
	ldr	r1, .LCPI0_404
.LPC0_215:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r4, .LCPI0_405
	ldr	r1, .LCPI0_406
.LPC0_216:
	add	r4, pc, r4
.LPC0_217:
	add	r1, pc, r1
	mov	r0, r4
	bl	popen
	ldr	r1, .LCPI0_407
	mov	r5, r0
	mov	r0, r4
.LPC0_218:
	add	r1, pc, r1
	bl	popen
	mov	r4, r0
	ldr	r0, .LCPI0_408
	mov	r1, #6
	mov	r2, #1
.LPC0_219:
	add	r0, pc, r0
	mov	r3, r5
	bl	fwrite
	mov	r0, r5
	bl	pclose
	ands	r2, r0, #127
	beq	.LBB0_101
@ %bb.100:
	ldr	r0, .LCPI0_409
.LPC0_221:
	add	r0, pc, r0
	b	.LBB0_102
.LBB0_101:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_410
.LPC0_220:
	add	r0, pc, r0
.LBB0_102:
	ldr	r1, .LCPI0_411
.LPC0_222:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_412
	mov	r1, #7
	mov	r2, #1
	mov	r3, r4
.LPC0_223:
	add	r0, pc, r0
	bl	fwrite
	mov	r0, r4
	bl	pclose
	ands	r2, r0, #127
	beq	.LBB0_104
@ %bb.103:
	ldr	r0, .LCPI0_413
.LPC0_225:
	add	r0, pc, r0
	b	.LBB0_105
.LBB0_104:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_414
.LPC0_224:
	add	r0, pc, r0
.LBB0_105:
	ldr	r1, .LCPI0_415
.LPC0_226:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	bl	__errno_location
	mov	r6, #0
	str	r6, [r0]
	ldr	r4, .LCPI0_416
	ldr	r1, .LCPI0_417
.LPC0_227:
	add	r4, pc, r4
.LPC0_228:
	add	r1, pc, r1
	mov	r0, r4
	bl	popen
	mov	r5, r0
	cmp	r0, #0
	movwne	r5, #1
	bl	__errno_location
	ldr	r2, [r0]
	mov	r1, r5
	ldr	r0, .LCPI0_418
.LPC0_229:
	add	r0, pc, r0
	bl	printf
	bl	__errno_location
	str	r6, [r0]
	mov	r0, r4
	ldr	r1, .LCPI0_419
.LPC0_230:
	add	r1, pc, r1
	bl	popen
	mov	r5, r0
	cmp	r0, #0
	movwne	r5, #1
	bl	__errno_location
	ldr	r2, [r0]
	mov	r1, r5
	ldr	r0, .LCPI0_420
.LPC0_231:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_421
	ldr	r1, .LCPI0_422
.LPC0_232:
	add	r0, pc, r0
.LPC0_233:
	add	r1, pc, r1
	bl	popen
	add	r6, sp, #1012
	mov	r5, r0
	mov	r1, #9
	mov	r2, r5
	mov	r0, r6
	bl	fgets
	ldr	r0, .LCPI0_423
	mov	r1, r6
.LPC0_234:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	bl	pclose
	ands	r2, r0, #127
	beq	.LBB0_107
@ %bb.106:
	ldr	r0, .LCPI0_424
.LPC0_236:
	add	r0, pc, r0
	b	.LBB0_108
.LBB0_107:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_425
.LPC0_235:
	add	r0, pc, r0
.LBB0_108:
	ldr	r1, .LCPI0_426
.LPC0_237:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	add	r5, sp, #720
	mov	r0, #5
	str	r0, [sp, #204]
	mov	r0, r5
	bl	posix_spawn_file_actions_init
	mov	r0, #420
	mov	r1, #1
	str	r0, [sp]
	mov	r0, r5
	ldr	r2, .LCPI0_427
	movw	r3, #577
.LPC0_238:
	add	r2, pc, r2
	bl	posix_spawn_file_actions_addopen
	mov	r0, r5
	mov	r1, #1
	mov	r2, #2
	bl	posix_spawn_file_actions_adddup2
	ldr	r0, .LCPI0_428
	mov	r3, #0
.LPC0_239:
	add	r0, pc, r0
	ldmib	r0, {r1, r2}
	ldr	r0, [r0, #12]
	str	r2, [sp, #64]
	mov	r2, r5
	str	r0, [sp, #68]
	str	r1, [sp, #60]
	ldr	r0, .LCPI0_429
.LPC0_240:
	ldr	r0, [pc, r0]
	ldr	r1, [r9]
	str	r0, [sp, #56]
	add	r0, sp, #56
	strd	r0, r1, [sp]
	add	r0, sp, #204
	ldr	r1, .LCPI0_430
.LPC0_241:
	add	r1, pc, r1
	bl	posix_spawn
	mov	r5, r0
	ldr	r0, [sp, #204]
	add	r1, sp, #200
	mov	r2, #0
	bl	waitpid
	ldr	r0, .LCPI0_431
	mov	r1, r5
.LPC0_242:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #200]
	ands	r2, r0, #127
	beq	.LBB0_110
@ %bb.109:
	ldr	r0, .LCPI0_432
.LPC0_244:
	add	r0, pc, r0
	b	.LBB0_111
.LBB0_110:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_433
.LPC0_243:
	add	r0, pc, r0
.LBB0_111:
	ldr	r1, .LCPI0_434
.LPC0_245:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_435
.LPC0_246:
	add	r0, pc, r0
	bl	system
	add	r5, sp, #720
	mov	r0, r5
	bl	posix_spawn_file_actions_destroy
	mov	r0, r5
	bl	posix_spawn_file_actions_init
	ldr	r1, .LCPI0_436
	mov	r0, r5
.LPC0_247:
	add	r1, pc, r1
	bl	posix_spawn_file_actions_addchdir_np
	ldr	r0, .LCPI0_437
	add	r10, sp, #40
	mov	r2, r5
	mov	r3, #0
.LPC0_248:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #4]
	str	r0, [sp, #44]
	str	r1, [sp, #48]
	ldr	r0, .LCPI0_438
.LPC0_249:
	ldr	r0, [pc, r0]
	ldr	r11, [r9]
	str	r0, [sp, #40]
	add	r0, sp, #204
	strd	r10, r11, [sp]
	ldr	r1, .LCPI0_439
.LPC0_250:
	add	r1, pc, r1
	bl	posix_spawnp
	mov	r5, r0
	ldr	r0, [sp, #204]
	add	r1, sp, #200
	mov	r2, #0
	bl	waitpid
	ldr	r0, .LCPI0_440
	mov	r1, r5
.LPC0_251:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #200]
	ands	r2, r0, #127
	beq	.LBB0_122
@ %bb.112:
	ldr	r0, .LCPI0_441
.LPC0_253:
	add	r0, pc, r0
	b	.LBB0_123
	.p2align	2
@ %bb.113:
.LCPI0_295:
	.long	.L.str-(.LPC0_0+8)
	.p2align	2
@ %bb.114:
.LCPI0_296:
.Ltmp0:
	.long	environ(GOT_PREL)-((.LPC0_20+8)-.Ltmp0)
	.p2align	2
@ %bb.115:
.LCPI0_297:
	.long	.L__const.main.words-(.LPC0_21+8)
	.p2align	2
@ %bb.116:
.LCPI0_298:
	.long	.L__const.main.words-(.LPC0_22+8)
	.p2align	2
@ %bb.117:
.LCPI0_299:
	.long	.L.str.5-(.LPC0_23+8)
	.p2align	2
@ %bb.118:
.LCPI0_300:
	.long	.L.str.2-(.LPC0_24+8)
	.p2align	2
@ %bb.119:
.LCPI0_301:
	.long	.L.str.6-(.LPC0_25+8)
	.p2align	2
@ %bb.120:
.LCPI0_302:
	.long	.L.str.7-(.LPC0_26+8)
	.p2align	2
@ %bb.121:
.LCPI0_303:
	.long	.L.str.8-(.LPC0_27+8)
	.p2align	2
.LBB0_122:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_252
.LPC0_252:
	add	r0, pc, r0
.LBB0_123:
	ldr	r1, .LCPI0_254
.LPC0_254:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r11, #0
	add	r6, sp, #720
	str	r11, [sp]
	mov	r1, #0
	ldr	r2, .LCPI0_255
	mov	r0, r6
	mov	r3, #0
.LPC0_255:
	add	r2, pc, r2
	bl	posix_spawn_file_actions_addopen
	mov	r0, #5
	ldr	r1, [r9]
	str	r10, [sp]
	add	r5, sp, #204
	str	r0, [sp, #204]
	mov	r2, r6
	str	r1, [sp, #4]
	mov	r0, r5
	ldr	r1, .LCPI0_256
	mov	r3, #0
.LPC0_256:
	add	r1, pc, r1
	bl	posix_spawnp
	mov	r1, r0
	ldr	r0, .LCPI0_257
.LPC0_257:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #204]
	ldr	r0, .LCPI0_258
.LPC0_258:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	posix_spawn_file_actions_destroy
	add	r10, sp, #992
	strd	r10, r11, [sp]
	ldr	r1, .LCPI0_259
	mov	r0, r5
	mov	r2, #0
	mov	r3, #0
.LPC0_259:
	add	r1, pc, r1
	bl	posix_spawn
	strd	r10, r11, [sp]
	mov	r6, r0
	ldr	r1, .LCPI0_260
	mov	r0, r5
	mov	r2, #0
	mov	r3, #0
.LPC0_260:
	add	r1, pc, r1
	bl	posix_spawnp
	mov	r2, r0
	ldr	r0, .LCPI0_261
	mov	r1, r6
.LPC0_261:
	add	r0, pc, r0
	bl	printf
	strd	r10, r11, [sp]
	mov	r0, r5
	ldr	r1, .LCPI0_262
	mov	r2, #0
	mov	r3, #0
.LPC0_262:
	add	r1, pc, r1
	bl	posix_spawnp
	mov	r1, r0
	ldr	r0, .LCPI0_263
.LPC0_263:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	add	r6, sp, #208
	mov	r0, r6
	bl	posix_spawnattr_init
	add	r7, sp, #72
	mov	r0, r7
	bl	sigemptyset
	mov	r0, r7
	mov	r1, #10
	bl	sigaddset
	mov	r0, r6
	mov	r1, r7
	bl	posix_spawnattr_setsigmask
	mov	r0, r6
	mov	r1, #8
	bl	posix_spawnattr_setflags
	mov	r0, #10
	mov	r1, #1
	bl	signal
	add	r11, sp, #976
	mov	r0, r5
	mov	r2, #0
	mov	r3, r6
	strd	r10, r11, [sp]
	ldr	r1, .LCPI0_264
.LPC0_264:
	add	r1, pc, r1
	bl	posix_spawn
	ldr	r0, [sp, #204]
	add	r1, sp, #200
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #200]
	ands	r2, r0, #127
	beq	.LBB0_129
@ %bb.124:
	ldr	r0, .LCPI0_266
.LPC0_266:
	add	r0, pc, r0
	b	.LBB0_130
	.p2align	2
@ %bb.125:
.LCPI0_304:
	.long	.L.str.9-(.LPC0_28+8)
	.p2align	2
@ %bb.126:
.LCPI0_305:
	.long	.L.str.10-(.LPC0_29+8)
	.p2align	2
@ %bb.127:
.LCPI0_306:
	.long	.L.str.11-(.LPC0_30+8)
	.p2align	2
@ %bb.128:
.LCPI0_307:
	.long	.L.str.12-(.LPC0_31+8)
	.p2align	2
.LBB0_129:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_265
.LPC0_265:
	add	r0, pc, r0
.LBB0_130:
	ldr	r1, .LCPI0_267
.LPC0_267:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	add	r5, sp, #208
	add	r1, sp, #72
	mov	r0, r5
	bl	posix_spawnattr_setsigdefault
	mov	r0, r5
	mov	r1, #12
	bl	posix_spawnattr_setflags
	strd	r10, r11, [sp]
	add	r0, sp, #204
	ldr	r1, .LCPI0_268
	mov	r2, #0
	mov	r3, r5
.LPC0_268:
	add	r1, pc, r1
	bl	posix_spawn
	ldr	r0, [sp, #204]
	add	r1, sp, #200
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #200]
	ands	r2, r0, #127
	beq	.LBB0_137
@ %bb.131:
	ldr	r0, .LCPI0_270
.LPC0_270:
	add	r0, pc, r0
	b	.LBB0_138
	.p2align	2
@ %bb.132:
.LCPI0_308:
	.long	.L.str.13-(.LPC0_32+8)
	.p2align	2
@ %bb.133:
.LCPI0_309:
	.long	.L.str.14-(.LPC0_33+8)
	.p2align	2
@ %bb.134:
.LCPI0_310:
	.long	.L.str.15-(.LPC0_34+8)
	.p2align	2
@ %bb.135:
.LCPI0_311:
	.long	.L.str.16-(.LPC0_35+8)
	.p2align	2
@ %bb.136:
.LCPI0_312:
	.long	.L.str.17-(.LPC0_36+8)
	.p2align	2
.LBB0_137:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_269
.LPC0_269:
	add	r0, pc, r0
.LBB0_138:
	ldr	r1, .LCPI0_271
.LPC0_271:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	add	r5, sp, #72
	mov	r0, r5
	bl	sigemptyset
	mov	r0, r5
	mov	r1, #12
	bl	sigaddset
	mov	r0, #0
	mov	r1, r5
	mov	r2, #0
	mov	r6, #0
	bl	sigprocmask
	mov	r0, #0
	str	r6, [sp, #16]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_209
@ %bb.139:
	add	r1, sp, #16
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #16]
	ands	r2, r0, #127
	beq	.LBB0_146
@ %bb.140:
	ldr	r0, .LCPI0_273
.LPC0_273:
	add	r0, pc, r0
	b	.LBB0_147
	.p2align	2
@ %bb.141:
.LCPI0_313:
	.long	.L.str.18-(.LPC0_37+8)
	.p2align	2
@ %bb.142:
.LCPI0_314:
	.long	.L.str.119-(.LPC0_42+8)
	.p2align	2
@ %bb.143:
.LCPI0_315:
	.long	.L.str.118-(.LPC0_41+8)
	.p2align	2
@ %bb.144:
.LCPI0_316:
	.long	.L.str.20-(.LPC0_43+8)
	.p2align	2
@ %bb.145:
.LCPI0_317:
.Ltmp1:
	.long	stdout(GOT_PREL)-((.LPC0_44+8)-.Ltmp1)
	.p2align	2
.LBB0_146:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_272
.LPC0_272:
	add	r0, pc, r0
.LBB0_147:
	ldr	r1, .LCPI0_274
.LPC0_274:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	add	r1, sp, #72
	mov	r0, #1
	mov	r2, #0
	mov	r5, #0
	bl	sigprocmask
	mov	r0, #10
	mov	r1, #0
	bl	signal
	ldr	r0, .LCPI0_275
	mov	r1, #0
.LPC0_275:
	add	r0, pc, r0
	bl	open
	mov	r1, #9
	bl	dup2
	mov	r0, #0
	str	r5, [sp, #16]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_209
@ %bb.148:
	add	r1, sp, #16
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #16]
	ands	r2, r0, #127
	beq	.LBB0_156
@ %bb.149:
	ldr	r0, .LCPI0_277
.LPC0_277:
	add	r0, pc, r0
	b	.LBB0_157
	.p2align	2
@ %bb.150:
.LCPI0_318:
	.long	.L.str.119-(.LPC0_49+8)
	.p2align	2
@ %bb.151:
.LCPI0_319:
	.long	.L.str.118-(.LPC0_48+8)
	.p2align	2
@ %bb.152:
.LCPI0_320:
	.long	.L.str.21-(.LPC0_50+8)
	.p2align	2
@ %bb.153:
.LCPI0_321:
	.long	.L.str.119-(.LPC0_55+8)
	.p2align	2
@ %bb.154:
.LCPI0_322:
	.long	.L.str.118-(.LPC0_54+8)
	.p2align	2
@ %bb.155:
.LCPI0_323:
	.long	.L.str.22-(.LPC0_56+8)
	.p2align	2
.LBB0_156:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_276
.LPC0_276:
	add	r0, pc, r0
.LBB0_157:
	ldr	r1, .LCPI0_278
.LPC0_278:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	mov	r0, #9
	mov	r1, #2
	mov	r2, #1
	bl	fcntl
	mov	r0, #9
	mov	r1, #1
	bl	fcntl
	mov	r1, r0
	ldr	r0, .LCPI0_279
.LPC0_279:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	str	r0, [sp, #16]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_209
@ %bb.158:
	add	r1, sp, #16
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #16]
	ands	r2, r0, #127
	beq	.LBB0_166
@ %bb.159:
	ldr	r0, .LCPI0_281
.LPC0_281:
	add	r0, pc, r0
	b	.LBB0_167
	.p2align	2
@ %bb.160:
.LCPI0_324:
	.long	.L.str.119-(.LPC0_66+8)
	.p2align	2
@ %bb.161:
.LCPI0_325:
	.long	.L.str.118-(.LPC0_65+8)
	.p2align	2
@ %bb.162:
.LCPI0_326:
	.long	.L.str.26-(.LPC0_67+8)
	.p2align	2
@ %bb.163:
.LCPI0_327:
	.long	.L.str.119-(.LPC0_75+8)
	.p2align	2
@ %bb.164:
.LCPI0_328:
	.long	.L.str.118-(.LPC0_74+8)
	.p2align	2
@ %bb.165:
.LCPI0_329:
	.long	.L.str.28-(.LPC0_76+8)
	.p2align	2
.LBB0_166:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_280
.LPC0_280:
	add	r0, pc, r0
.LBB0_167:
	ldr	r1, .LCPI0_282
.LPC0_282:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_283
.LPC0_283:
	add	r0, pc, r0
	ldmib	r0, {r1, r2}
	ldr	r0, [r0, #12]
	str	r0, [sp, #28]
	str	r2, [sp, #24]
	str	r1, [sp, #20]
	ldr	r0, .LCPI0_284
.LPC0_284:
	ldr	r0, [pc, r0]
	str	r0, [sp, #16]
	add	r0, sp, #32
	bl	pipe
	bl	fork
	mov	r1, r0
	str	r0, [sp, #204]
	ldr	r0, [sp, #36]
	cmp	r1, #0
	beq	.LBB0_299
@ %bb.168:
	bl	close
	ldr	r0, [sp, #32]
	add	r1, sp, #1012
	mov	r2, #5
	bl	read
	ldr	r0, [sp, #32]
	bl	close
	ldr	r0, [sp, #204]
	add	r1, sp, #200
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #200]
	ands	r2, r0, #127
	beq	.LBB0_173
@ %bb.169:
	ldr	r0, .LCPI0_286
.LPC0_286:
	add	r0, pc, r0
	b	.LBB0_174
	.p2align	2
@ %bb.170:
.LCPI0_330:
	.long	.L.str.119-(.LPC0_84+8)
	.p2align	2
@ %bb.171:
.LCPI0_331:
	.long	.L.str.118-(.LPC0_83+8)
	.p2align	2
@ %bb.172:
.LCPI0_332:
	.long	.L.str.33-(.LPC0_85+8)
	.p2align	2
.LBB0_173:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_285
.LPC0_285:
	add	r0, pc, r0
.LBB0_174:
	ldr	r1, .LCPI0_287
.LPC0_287:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_288
.LPC0_288:
	add	r0, pc, r0
	bl	puts
	ldr	r0, [r8]
	bl	fflush
	ldr	r0, .LCPI0_289
	mov	r6, #0
	str	r4, [sp]
.LPC0_289:
	add	r0, pc, r0
	stmib	sp, {r0, r6}
	ldr	r0, .LCPI0_290
	ldr	r1, .LCPI0_291
	ldr	r2, .LCPI0_292
.LPC0_290:
	add	r0, pc, r0
	ldr	r3, .LCPI0_293
.LPC0_291:
	add	r1, pc, r1
.LPC0_292:
	add	r2, pc, r2
.LPC0_293:
	add	r3, pc, r3
	bl	execl
.LBB0_175:
	mov	r0, r6
	add	sp, sp, #244
	add	sp, sp, #1024
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.176:
.LCPI0_333:
	.long	.L.str.119-(.LPC0_92+8)
	.p2align	2
@ %bb.177:
.LCPI0_334:
	.long	.L.str.118-(.LPC0_91+8)
	.p2align	2
@ %bb.178:
.LCPI0_335:
	.long	.L.str.36-(.LPC0_93+8)
	.p2align	2
@ %bb.179:
.LCPI0_336:
	.long	.L.str.119-(.LPC0_98+8)
	.p2align	2
@ %bb.180:
.LCPI0_337:
	.long	.L.str.118-(.LPC0_97+8)
	.p2align	2
@ %bb.181:
.LCPI0_338:
	.long	.L.str.38-(.LPC0_99+8)
	.p2align	2
@ %bb.182:
.LCPI0_339:
	.long	.L.str.119-(.LPC0_106+8)
	.p2align	2
@ %bb.183:
.LCPI0_340:
	.long	.L.str.118-(.LPC0_105+8)
	.p2align	2
@ %bb.184:
.LCPI0_341:
	.long	.L.str.41-(.LPC0_107+8)
	.p2align	2
@ %bb.185:
.LCPI0_342:
	.long	.L.str.119-(.LPC0_114+8)
	.p2align	2
@ %bb.186:
.LCPI0_343:
	.long	.L.str.118-(.LPC0_113+8)
	.p2align	2
@ %bb.187:
.LCPI0_344:
	.long	.L.str.42-(.LPC0_115+8)
	.p2align	2
@ %bb.188:
.LCPI0_345:
	.long	.L.str.119-(.LPC0_122+8)
	.p2align	2
@ %bb.189:
.LCPI0_346:
	.long	.L.str.118-(.LPC0_121+8)
	.p2align	2
@ %bb.190:
.LCPI0_347:
	.long	.L.str.43-(.LPC0_123+8)
	.p2align	2
@ %bb.191:
.LCPI0_348:
	.long	.L.str.119-(.LPC0_131+8)
	.p2align	2
@ %bb.192:
.LCPI0_349:
	.long	.L.str.118-(.LPC0_130+8)
	.p2align	2
@ %bb.193:
.LCPI0_350:
	.long	.L.str.45-(.LPC0_132+8)
	.p2align	2
.LBB0_194:
	add	r6, sp, #208
	mov	r1, #0
	mov	r2, #128
	mov	r0, r6
	bl	memset
	mov	r0, #0
	mov	r1, #0
	mov	r2, r6
	bl	sigprocmask
	ldr	r0, .LCPI0_1
	mov	r1, r5
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	ldr	r6, .LCPI0_2
	mov	r7, #1
.LPC0_2:
	add	r6, pc, r6
.LBB0_195:                              @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r4, r7, lsl #2]
	mov	r0, r6
	bl	printf
	add	r7, r7, #1
	cmp	r5, r7
	bne	.LBB0_195
@ %bb.196:
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	getenv
	mov	r8, r0
	ldr	r0, .LCPI0_4
	mov	r7, #0
.LPC0_4:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
.LBB0_197:                              @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r0, r7, lsl #2]
	add	r7, r7, #1
	cmp	r1, #0
	bne	.LBB0_197
@ %bb.198:
	add	r9, sp, #208
	mov	r1, #10
	mov	r0, r9
	bl	sigismember
	mov	r6, r0
	mov	r0, r9
	mov	r1, #12
	bl	sigismember
	ldr	r9, .LCPI0_5
	cmp	r0, #0
	ldr	r3, .LCPI0_6
	sub	r2, r7, #1
.LPC0_5:
	add	r9, pc, r9
.LPC0_6:
	add	r3, pc, r3
	mov	r0, r3
	moveq	r0, r9
	cmp	r6, #0
	str	r0, [sp]
	moveq	r3, r9
	ldr	r1, .LCPI0_7
	cmp	r8, #0
	ldr	r0, .LCPI0_8
.LPC0_7:
	add	r1, pc, r1
.LPC0_8:
	add	r0, pc, r0
	movne	r1, r8
	bl	printf
	mov	r0, #10
	mov	r1, #0
	mov	r6, #0
	bl	signal
	mov	r8, r0
	bl	getpid
	ldr	r1, .LCPI0_9
	cmp	r0, #1
	ldr	r7, .LCPI0_10
	mov	r0, #9
.LPC0_9:
	add	r1, pc, r1
.LPC0_10:
	add	r7, pc, r7
	movgt	r7, r1
	mov	r1, #1
	bl	fcntl
	ldr	r2, .LCPI0_11
	cmp	r8, #1
	ldr	r1, .LCPI0_12
.LPC0_11:
	add	r2, pc, r2
	ldr	r3, .LCPI0_13
.LPC0_12:
	add	r1, pc, r1
	moveq	r1, r2
	cmp	r0, #0
	ldr	r0, .LCPI0_14
.LPC0_13:
	add	r3, pc, r3
	movpl	r3, r9
	mov	r2, r7
.LPC0_14:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_15
.LPC0_15:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	cmp	r5, #2
	beq	.LBB0_175
@ %bb.199:
	ldr	r5, [r4, #8]
	ldr	r1, .LCPI0_16
.LPC0_16:
	add	r1, pc, r1
	mov	r0, r5
	bl	strcmp
	cmp	r0, #0
	bne	.LBB0_201
@ %bb.200:
	mov	r0, #11
	bl	raise
	ldr	r5, [r4, #8]
.LBB0_201:
	ldr	r1, .LCPI0_17
	mov	r0, r5
.LPC0_17:
	add	r1, pc, r1
	bl	strcmp
	cmp	r0, #0
	beq	.LBB0_206
@ %bb.202:
	ldr	r1, .LCPI0_19
	mov	r0, r5
.LPC0_19:
	add	r1, pc, r1
	bl	strcmp
	mov	r6, #0
	cmp	r0, #0
	movweq	r6, #7
	b	.LBB0_175
	.p2align	2
@ %bb.203:
.LCPI0_351:
	.long	.L.str.119-(.LPC0_138+8)
	.p2align	2
@ %bb.204:
.LCPI0_352:
	.long	.L.str.118-(.LPC0_137+8)
	.p2align	2
@ %bb.205:
.LCPI0_353:
	.long	.L.str.46-(.LPC0_139+8)
	.p2align	2
.LBB0_206:
	ldr	r4, .LCPI0_18
.LPC0_18:
	add	r4, pc, r4
.LBB0_207:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, #1
	mov	r1, r4
	mov	r2, #5
	bl	write
	cmp	r0, #0
	bpl	.LBB0_207
@ %bb.208:
	mov	r6, #77
	b	.LBB0_175
.LBB0_209:
	ldr	r0, .LCPI0_38
	add	r1, sp, #992
.LPC0_38:
	add	r0, pc, r0
	bl	execv
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_39
	ldr	r1, .LCPI0_40
.LPC0_39:
	add	r0, pc, r0
.LPC0_40:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.210:
.LCPI0_354:
	.long	.L.str.119-(.LPC0_145+8)
	.p2align	2
@ %bb.211:
.LCPI0_355:
	.long	.L.str.118-(.LPC0_144+8)
	.p2align	2
@ %bb.212:
.LCPI0_356:
	.long	.L.str.47-(.LPC0_146+8)
	.p2align	2
.LBB0_213:
	ldr	r0, .LCPI0_45
	add	r1, sp, #992
	add	r2, sp, #976
.LPC0_45:
	add	r0, pc, r0
	bl	execve
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_46
	ldr	r1, .LCPI0_47
.LPC0_46:
	add	r0, pc, r0
.LPC0_47:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.214:
.LCPI0_357:
	.long	.L.str.119-(.LPC0_152+8)
	.p2align	2
@ %bb.215:
.LCPI0_358:
	.long	.L.str.118-(.LPC0_151+8)
	.p2align	2
@ %bb.216:
.LCPI0_359:
	.long	.L.str.48-(.LPC0_153+8)
	.p2align	2
.LBB0_217:
	ldr	r0, .LCPI0_51
	add	r1, sp, #992
	mov	r2, #0
.LPC0_51:
	add	r0, pc, r0
	bl	execve
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_52
	ldr	r1, .LCPI0_53
.LPC0_52:
	add	r0, pc, r0
.LPC0_53:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.218:
.LCPI0_360:
	.long	.L.str.119-(.LPC0_159+8)
	.p2align	2
@ %bb.219:
.LCPI0_361:
	.long	.L.str.118-(.LPC0_158+8)
	.p2align	2
@ %bb.220:
.LCPI0_362:
	.long	.L.str.50-(.LPC0_160+8)
	.p2align	2
.LBB0_221:
	ldr	r0, .LCPI0_57
	ldr	r1, .LCPI0_58
.LPC0_57:
	add	r0, pc, r0
.LPC0_58:
	add	r1, pc, r1
	str	r1, [sp]
	stmib	sp, {r0, r4}
	ldr	r0, .LCPI0_59
	ldr	r1, .LCPI0_60
	ldr	r2, .LCPI0_61
.LPC0_59:
	add	r0, pc, r0
	ldr	r3, .LCPI0_62
.LPC0_60:
	add	r1, pc, r1
.LPC0_61:
	add	r2, pc, r2
.LPC0_62:
	add	r3, pc, r3
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_63
	ldr	r1, .LCPI0_64
.LPC0_63:
	add	r0, pc, r0
.LPC0_64:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.222:
.LCPI0_363:
	.long	.L.str.119-(.LPC0_165+8)
	.p2align	2
@ %bb.223:
.LCPI0_364:
	.long	.L.str.118-(.LPC0_164+8)
	.p2align	2
@ %bb.224:
.LCPI0_365:
	.long	.L.str.51-(.LPC0_166+8)
	.p2align	2
@ %bb.225:
.LCPI0_366:
	.long	.L.str.6-(.LPC0_167+8)
	.p2align	2
@ %bb.226:
.LCPI0_367:
	.long	.L.str.52-(.LPC0_168+8)
	.p2align	2
.LBB0_227:
	add	r5, sp, #976
	strd	r4, r5, [sp]
	ldr	r0, .LCPI0_68
	ldr	r1, .LCPI0_69
	ldr	r2, .LCPI0_70
.LPC0_68:
	add	r0, pc, r0
	ldr	r3, .LCPI0_71
.LPC0_69:
	add	r1, pc, r1
.LPC0_70:
	add	r2, pc, r2
.LPC0_71:
	add	r3, pc, r3
	bl	execle
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_72
	ldr	r1, .LCPI0_73
.LPC0_72:
	add	r0, pc, r0
.LPC0_73:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.228:
.LCPI0_368:
	.long	.L.str.119-(.LPC0_175+8)
	.p2align	2
@ %bb.229:
.LCPI0_369:
	.long	.L.str.118-(.LPC0_174+8)
	.p2align	2
@ %bb.230:
.LCPI0_370:
	.long	.L.str.54-(.LPC0_176+8)
	.p2align	2
.LBB0_231:
	str	r4, [sp]
	ldr	r0, .LCPI0_77
	ldr	r1, .LCPI0_78
	ldr	r2, .LCPI0_79
.LPC0_77:
	add	r0, pc, r0
	ldr	r3, .LCPI0_80
.LPC0_78:
	add	r1, pc, r1
.LPC0_79:
	add	r2, pc, r2
.LPC0_80:
	add	r3, pc, r3
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_81
	ldr	r1, .LCPI0_82
.LPC0_81:
	add	r0, pc, r0
.LPC0_82:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.232:
.LCPI0_371:
	.long	.L.str.119-(.LPC0_183+8)
	.p2align	2
.LBB0_233:
	str	r4, [sp]
	ldr	r0, .LCPI0_86
	ldr	r2, .LCPI0_87
	ldr	r3, .LCPI0_88
.LPC0_86:
	add	r0, pc, r0
.LPC0_87:
	add	r2, pc, r2
.LPC0_88:
	add	r3, pc, r3
	mov	r1, r0
	bl	execlp
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_89
	ldr	r1, .LCPI0_90
.LPC0_89:
	add	r0, pc, r0
.LPC0_90:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.234:
.LCPI0_372:
	.long	.L.str.118-(.LPC0_182+8)
	.p2align	2
@ %bb.235:
.LCPI0_373:
	.long	.L.str.56-(.LPC0_184+8)
	.p2align	2
@ %bb.236:
.LCPI0_374:
	.long	.L.str.6-(.LPC0_185+8)
	.p2align	2
@ %bb.237:
.LCPI0_375:
	.long	.L.str.7-(.LPC0_186+8)
	.p2align	2
@ %bb.238:
.LCPI0_376:
	.long	.L.str.58-(.LPC0_187+8)
	.p2align	2
@ %bb.239:
.LCPI0_377:
	.long	.L.str.119-(.LPC0_189+8)
	.p2align	2
.LBB0_240:
	ldr	r0, .LCPI0_94
	mov	r2, #0
.LPC0_94:
	add	r0, pc, r0
	mov	r1, r0
	bl	execlp
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_95
	ldr	r1, .LCPI0_96
.LPC0_95:
	add	r0, pc, r0
.LPC0_96:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.241:
.LCPI0_378:
	.long	.L.str.118-(.LPC0_188+8)
	.p2align	2
@ %bb.242:
.LCPI0_379:
	.long	.L.str.57-(.LPC0_190+8)
	.p2align	2
@ %bb.243:
.LCPI0_380:
	.long	.L.str.59-(.LPC0_191+8)
	.p2align	2
@ %bb.244:
.LCPI0_381:
	.long	.L.str.119-(.LPC0_193+8)
	.p2align	2
@ %bb.245:
.LCPI0_382:
	.long	.L.str.118-(.LPC0_192+8)
	.p2align	2
@ %bb.246:
.LCPI0_383:
	.long	.L.str.57-(.LPC0_194+8)
	.p2align	2
.LBB0_247:
	ldr	r0, .LCPI0_100
	mov	r3, #0
	ldr	r1, .LCPI0_101
	ldr	r2, .LCPI0_102
.LPC0_100:
	add	r0, pc, r0
.LPC0_101:
	add	r1, pc, r1
.LPC0_102:
	add	r2, pc, r2
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_103
	ldr	r1, .LCPI0_104
.LPC0_103:
	add	r0, pc, r0
.LPC0_104:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.248:
.LCPI0_384:
	.long	.L.str.60-(.LPC0_195+8)
	.p2align	2
@ %bb.249:
.LCPI0_385:
	.long	.L.str.119-(.LPC0_197+8)
	.p2align	2
@ %bb.250:
.LCPI0_386:
	.long	.L.str.118-(.LPC0_196+8)
	.p2align	2
@ %bb.251:
.LCPI0_387:
	.long	.L.str.57-(.LPC0_198+8)
	.p2align	2
.LBB0_252:
	ldr	r0, .LCPI0_108
	mov	r3, #0
	ldr	r1, .LCPI0_109
	ldr	r2, .LCPI0_110
.LPC0_108:
	add	r0, pc, r0
.LPC0_109:
	add	r1, pc, r1
.LPC0_110:
	add	r2, pc, r2
	bl	execlp
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_111
	ldr	r1, .LCPI0_112
.LPC0_111:
	add	r0, pc, r0
.LPC0_112:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.253:
.LCPI0_388:
	.long	.L.str.61-(.LPC0_199+8)
	.p2align	2
@ %bb.254:
.LCPI0_389:
	.long	.L.str.62-(.LPC0_200+8)
	.p2align	2
@ %bb.255:
.LCPI0_390:
	.long	.L.str.119-(.LPC0_202+8)
	.p2align	2
@ %bb.256:
.LCPI0_391:
	.long	.L.str.118-(.LPC0_201+8)
	.p2align	2
@ %bb.257:
.LCPI0_392:
	.long	.L.str.57-(.LPC0_203+8)
	.p2align	2
.LBB0_258:
	ldr	r0, .LCPI0_116
	mov	r3, #0
	ldr	r1, .LCPI0_117
	ldr	r2, .LCPI0_118
.LPC0_116:
	add	r0, pc, r0
.LPC0_117:
	add	r1, pc, r1
.LPC0_118:
	add	r2, pc, r2
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_119
	ldr	r1, .LCPI0_120
.LPC0_119:
	add	r0, pc, r0
.LPC0_120:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.259:
.LCPI0_393:
	.long	.L.str.63-(.LPC0_204+8)
	.p2align	2
@ %bb.260:
.LCPI0_394:
	.long	.L.str.64-(.LPC0_205+8)
	.p2align	2
@ %bb.261:
.LCPI0_395:
	.long	.L.str.65-(.LPC0_206+8)
	.p2align	2
.LBB0_262:
	str	r4, [sp]
	ldr	r0, .LCPI0_124
	ldr	r1, .LCPI0_125
	ldr	r2, .LCPI0_126
.LPC0_124:
	add	r0, pc, r0
	ldr	r3, .LCPI0_127
.LPC0_125:
	add	r1, pc, r1
.LPC0_126:
	add	r2, pc, r2
.LPC0_127:
	add	r3, pc, r3
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_128
	ldr	r1, .LCPI0_129
.LPC0_128:
	add	r0, pc, r0
.LPC0_129:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.263:
.LCPI0_396:
	.long	.L.str.119-(.LPC0_208+8)
	.p2align	2
@ %bb.264:
.LCPI0_397:
	.long	.L.str.118-(.LPC0_207+8)
	.p2align	2
@ %bb.265:
.LCPI0_398:
	.long	.L.str.66-(.LPC0_209+8)
	.p2align	2
.LBB0_266:
	ldr	r0, .LCPI0_133
	mov	r2, #0
	ldr	r1, .LCPI0_134
.LPC0_133:
	add	r0, pc, r0
.LPC0_134:
	add	r1, pc, r1
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_135
	ldr	r1, .LCPI0_136
.LPC0_135:
	add	r0, pc, r0
.LPC0_136:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.267:
.LCPI0_399:
	.long	.L.str.67-(.LPC0_210+8)
	.p2align	2
@ %bb.268:
.LCPI0_400:
	.long	.L.str.8-(.LPC0_211+8)
	.p2align	2
@ %bb.269:
.LCPI0_401:
	.long	.L.str.68-(.LPC0_212+8)
	.p2align	2
.LBB0_270:
	ldr	r0, .LCPI0_140
	mov	r2, #0
	ldr	r1, .LCPI0_141
.LPC0_140:
	add	r0, pc, r0
.LPC0_141:
	add	r1, pc, r1
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_142
	ldr	r1, .LCPI0_143
.LPC0_142:
	add	r0, pc, r0
.LPC0_143:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.271:
.LCPI0_402:
	.long	.L.str.119-(.LPC0_214+8)
	.p2align	2
@ %bb.272:
.LCPI0_403:
	.long	.L.str.118-(.LPC0_213+8)
	.p2align	2
@ %bb.273:
.LCPI0_404:
	.long	.L.str.66-(.LPC0_215+8)
	.p2align	2
@ %bb.274:
.LCPI0_405:
	.long	.L.str.69-(.LPC0_216+8)
	.p2align	2
@ %bb.275:
.LCPI0_406:
	.long	.L.str.70-(.LPC0_217+8)
	.p2align	2
@ %bb.276:
.LCPI0_407:
	.long	.L.str.8-(.LPC0_218+8)
	.p2align	2
.LBB0_277:
	ldr	r0, .LCPI0_147
	mov	r2, #0
	ldr	r1, .LCPI0_148
.LPC0_147:
	add	r0, pc, r0
.LPC0_148:
	add	r1, pc, r1
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_149
	ldr	r1, .LCPI0_150
.LPC0_149:
	add	r0, pc, r0
.LPC0_150:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.278:
.LCPI0_408:
	.long	.L.str.71-(.LPC0_219+8)
	.p2align	2
@ %bb.279:
.LCPI0_409:
	.long	.L.str.119-(.LPC0_221+8)
	.p2align	2
@ %bb.280:
.LCPI0_410:
	.long	.L.str.118-(.LPC0_220+8)
	.p2align	2
.LBB0_281:
	ldr	r0, .LCPI0_154
	mov	r2, #0
	ldr	r1, .LCPI0_155
.LPC0_154:
	add	r0, pc, r0
.LPC0_155:
	add	r1, pc, r1
	bl	execl
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_156
	ldr	r1, .LCPI0_157
.LPC0_156:
	add	r0, pc, r0
.LPC0_157:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.282:
.LCPI0_411:
	.long	.L.str.72-(.LPC0_222+8)
	.p2align	2
@ %bb.283:
.LCPI0_412:
	.long	.L.str.73-(.LPC0_223+8)
	.p2align	2
.LBB0_284:
	ldr	r0, .LCPI0_161
	add	r1, sp, #992
.LPC0_161:
	add	r0, pc, r0
	bl	execvp
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_162
	ldr	r1, .LCPI0_163
.LPC0_162:
	add	r0, pc, r0
.LPC0_163:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.285:
.LCPI0_413:
	.long	.L.str.119-(.LPC0_225+8)
	.p2align	2
@ %bb.286:
.LCPI0_414:
	.long	.L.str.118-(.LPC0_224+8)
	.p2align	2
@ %bb.287:
.LCPI0_415:
	.long	.L.str.74-(.LPC0_226+8)
	.p2align	2
@ %bb.288:
.LCPI0_416:
	.long	.L.str.75-(.LPC0_227+8)
	.p2align	2
@ %bb.289:
.LCPI0_417:
	.long	.L.str.76-(.LPC0_228+8)
	.p2align	2
.LBB0_290:
	ldr	r0, .LCPI0_169
	mov	r3, #0
	ldr	r1, .LCPI0_170
	ldr	r2, .LCPI0_171
.LPC0_169:
	add	r0, pc, r0
.LPC0_170:
	add	r1, pc, r1
.LPC0_171:
	add	r2, pc, r2
	bl	execlp
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_172
	ldr	r1, .LCPI0_173
.LPC0_172:
	add	r0, pc, r0
.LPC0_173:
	add	r1, pc, r1
	b	.LBB0_295
	.p2align	2
@ %bb.291:
.LCPI0_418:
	.long	.L.str.77-(.LPC0_229+8)
	.p2align	2
@ %bb.292:
.LCPI0_419:
	.long	.L.str.44-(.LPC0_230+8)
	.p2align	2
@ %bb.293:
.LCPI0_420:
	.long	.L.str.78-(.LPC0_231+8)
	.p2align	2
.LBB0_294:
	ldr	r0, .LCPI0_177
	mov	r3, #0
	ldr	r1, .LCPI0_178
	ldr	r2, .LCPI0_179
.LPC0_177:
	add	r0, pc, r0
.LPC0_178:
	add	r1, pc, r1
.LPC0_179:
	add	r2, pc, r2
	bl	execlp
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_180
	ldr	r1, .LCPI0_181
.LPC0_180:
	add	r0, pc, r0
.LPC0_181:
	add	r1, pc, r1
.LBB0_295:
	bl	printf
	mov	r0, #0
	bl	fflush
	mov	r0, #9
	bl	_exit
	.p2align	2
@ %bb.296:
.LCPI0_421:
	.long	.L.str.79-(.LPC0_232+8)
	.p2align	2
@ %bb.297:
.LCPI0_422:
	.long	.L.str.64-(.LPC0_233+8)
	.p2align	2
@ %bb.298:
.LCPI0_423:
	.long	.L.str.80-(.LPC0_234+8)
	.p2align	2
.LBB0_299:
	mov	r1, #1
	bl	dup2
	ldr	r0, [sp, #32]
	bl	close
	ldr	r0, [sp, #36]
	bl	close
	ldr	r0, .LCPI0_294
	add	r1, sp, #16
.LPC0_294:
	add	r0, pc, r0
	bl	execv
	mov	r0, #1
	bl	_exit
	.p2align	2
@ %bb.300:
.LCPI0_424:
	.long	.L.str.119-(.LPC0_236+8)
	.p2align	2
@ %bb.301:
.LCPI0_425:
	.long	.L.str.118-(.LPC0_235+8)
	.p2align	2
@ %bb.302:
.LCPI0_426:
	.long	.L.str.66-(.LPC0_237+8)
	.p2align	2
@ %bb.303:
.LCPI0_427:
	.long	.L.str.81-(.LPC0_238+8)
	.p2align	2
@ %bb.304:
.LCPI0_428:
	.long	.L__const.main.sh-(.LPC0_239+8)
	.p2align	2
@ %bb.305:
.LCPI0_429:
	.long	.L__const.main.sh-(.LPC0_240+8)
	.p2align	2
@ %bb.306:
.LCPI0_430:
	.long	.L.str.85-(.LPC0_241+8)
	.p2align	2
@ %bb.307:
.LCPI0_431:
	.long	.L.str.86-(.LPC0_242+8)
	.p2align	2
@ %bb.308:
.LCPI0_432:
	.long	.L.str.119-(.LPC0_244+8)
	.p2align	2
@ %bb.309:
.LCPI0_433:
	.long	.L.str.118-(.LPC0_243+8)
	.p2align	2
@ %bb.310:
.LCPI0_434:
	.long	.L.str.87-(.LPC0_245+8)
	.p2align	2
@ %bb.311:
.LCPI0_435:
	.long	.L.str.88-(.LPC0_246+8)
	.p2align	2
@ %bb.312:
.LCPI0_436:
	.long	.L.str.8-(.LPC0_247+8)
	.p2align	2
@ %bb.313:
.LCPI0_437:
	.long	.L__const.main.cat-(.LPC0_248+8)
	.p2align	2
@ %bb.314:
.LCPI0_438:
	.long	.L__const.main.cat-(.LPC0_249+8)
	.p2align	2
@ %bb.315:
.LCPI0_439:
	.long	.L.str.69-(.LPC0_250+8)
	.p2align	2
@ %bb.316:
.LCPI0_440:
	.long	.L.str.89-(.LPC0_251+8)
	.p2align	2
@ %bb.317:
.LCPI0_441:
	.long	.L.str.119-(.LPC0_253+8)
	.p2align	2
@ %bb.318:
.LCPI0_1:
	.long	.L.str.104-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.105-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.106-(.LPC0_3+8)
.LCPI0_4:
.Ltmp2:
	.long	environ(GOT_PREL)-((.LPC0_4+8)-.Ltmp2)
.LCPI0_5:
	.long	.L.str.110-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.109-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.108-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.107-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.114-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.115-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.112-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.113-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.116-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.111-(.LPC0_14+8)
.LCPI0_15:
.Ltmp3:
	.long	stdout(GOT_PREL)-((.LPC0_15+8)-.Ltmp3)
.LCPI0_16:
	.long	.L.str.27-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.99-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.117-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.4-(.LPC0_19+8)
.LCPI0_38:
	.long	.L.str.1-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.19-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.20-(.LPC0_40+8)
.LCPI0_45:
	.long	.L.str.1-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.19-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.21-(.LPC0_47+8)
.LCPI0_51:
	.long	.L.str.1-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.19-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.22-(.LPC0_53+8)
.LCPI0_57:
	.long	.L.str.25-(.LPC0_57+8)
.LCPI0_58:
	.long	.L.str.24-(.LPC0_58+8)
.LCPI0_59:
	.long	.L.str.1-(.LPC0_59+8)
.LCPI0_60:
	.long	.L.str.3-(.LPC0_60+8)
.LCPI0_61:
	.long	.L.str-(.LPC0_61+8)
.LCPI0_62:
	.long	.L.str.23-(.LPC0_62+8)
.LCPI0_63:
	.long	.L.str.19-(.LPC0_63+8)
.LCPI0_64:
	.long	.L.str.26-(.LPC0_64+8)
.LCPI0_68:
	.long	.L.str.1-(.LPC0_68+8)
.LCPI0_69:
	.long	.L.str.3-(.LPC0_69+8)
.LCPI0_70:
	.long	.L.str-(.LPC0_70+8)
.LCPI0_71:
	.long	.L.str.27-(.LPC0_71+8)
.LCPI0_72:
	.long	.L.str.19-(.LPC0_72+8)
.LCPI0_73:
	.long	.L.str.28-(.LPC0_73+8)
.LCPI0_77:
	.long	.L.str.29-(.LPC0_77+8)
.LCPI0_78:
	.long	.L.str.30-(.LPC0_78+8)
.LCPI0_79:
	.long	.L.str.31-(.LPC0_79+8)
.LCPI0_80:
	.long	.L.str.32-(.LPC0_80+8)
.LCPI0_81:
	.long	.L.str.19-(.LPC0_81+8)
.LCPI0_82:
	.long	.L.str.33-(.LPC0_82+8)
.LCPI0_86:
	.long	.L.str.30-(.LPC0_86+8)
.LCPI0_87:
	.long	.L.str.34-(.LPC0_87+8)
.LCPI0_88:
	.long	.L.str.35-(.LPC0_88+8)
.LCPI0_89:
	.long	.L.str.19-(.LPC0_89+8)
.LCPI0_90:
	.long	.L.str.36-(.LPC0_90+8)
.LCPI0_94:
	.long	.L.str.37-(.LPC0_94+8)
.LCPI0_95:
	.long	.L.str.19-(.LPC0_95+8)
.LCPI0_96:
	.long	.L.str.38-(.LPC0_96+8)
.LCPI0_100:
	.long	.L.str.9-(.LPC0_100+8)
.LCPI0_101:
	.long	.L.str.39-(.LPC0_101+8)
.LCPI0_102:
	.long	.L.str.40-(.LPC0_102+8)
.LCPI0_103:
	.long	.L.str.19-(.LPC0_103+8)
.LCPI0_104:
	.long	.L.str.41-(.LPC0_104+8)
.LCPI0_108:
	.long	.L.str.9-(.LPC0_108+8)
.LCPI0_109:
	.long	.L.str.39-(.LPC0_109+8)
.LCPI0_110:
	.long	.L.str.40-(.LPC0_110+8)
.LCPI0_111:
	.long	.L.str.19-(.LPC0_111+8)
.LCPI0_112:
	.long	.L.str.42-(.LPC0_112+8)
.LCPI0_116:
	.long	.L.str.11-(.LPC0_116+8)
.LCPI0_117:
	.long	.L.str.39-(.LPC0_117+8)
.LCPI0_118:
	.long	.L.str.40-(.LPC0_118+8)
.LCPI0_119:
	.long	.L.str.19-(.LPC0_119+8)
.LCPI0_120:
	.long	.L.str.43-(.LPC0_120+8)
.LCPI0_124:
	.long	.L.str.17-(.LPC0_124+8)
.LCPI0_125:
	.long	.L.str.39-(.LPC0_125+8)
.LCPI0_126:
	.long	.L.str.40-(.LPC0_126+8)
.LCPI0_127:
	.long	.L.str.44-(.LPC0_127+8)
.LCPI0_128:
	.long	.L.str.19-(.LPC0_128+8)
.LCPI0_129:
	.long	.L.str.45-(.LPC0_129+8)
.LCPI0_133:
	.long	.L.str.15-(.LPC0_133+8)
.LCPI0_134:
	.long	.L.str.39-(.LPC0_134+8)
.LCPI0_135:
	.long	.L.str.19-(.LPC0_135+8)
.LCPI0_136:
	.long	.L.str.46-(.LPC0_136+8)
.LCPI0_140:
	.long	.L.str.13-(.LPC0_140+8)
.LCPI0_141:
	.long	.L.str.39-(.LPC0_141+8)
.LCPI0_142:
	.long	.L.str.19-(.LPC0_142+8)
.LCPI0_143:
	.long	.L.str.47-(.LPC0_143+8)
.LCPI0_147:
	.long	.L.str.8-(.LPC0_147+8)
.LCPI0_148:
	.long	.L.str.39-(.LPC0_148+8)
.LCPI0_149:
	.long	.L.str.19-(.LPC0_149+8)
.LCPI0_150:
	.long	.L.str.48-(.LPC0_150+8)
.LCPI0_154:
	.long	.L.str.49-(.LPC0_154+8)
.LCPI0_155:
	.long	.L.str.39-(.LPC0_155+8)
.LCPI0_156:
	.long	.L.str.19-(.LPC0_156+8)
.LCPI0_157:
	.long	.L.str.50-(.LPC0_157+8)
.LCPI0_161:
	.long	.L.str.24-(.LPC0_161+8)
.LCPI0_162:
	.long	.L.str.19-(.LPC0_162+8)
.LCPI0_163:
	.long	.L.str.51-(.LPC0_163+8)
.LCPI0_169:
	.long	.L.str.53-(.LPC0_169+8)
.LCPI0_170:
	.long	.L.str.39-(.LPC0_170+8)
.LCPI0_171:
	.long	.L.str.40-(.LPC0_171+8)
.LCPI0_172:
	.long	.L.str.19-(.LPC0_172+8)
.LCPI0_173:
	.long	.L.str.54-(.LPC0_173+8)
.LCPI0_177:
	.long	.L.str.55-(.LPC0_177+8)
.LCPI0_178:
	.long	.L.str.39-(.LPC0_178+8)
.LCPI0_179:
	.long	.L.str.40-(.LPC0_179+8)
.LCPI0_180:
	.long	.L.str.19-(.LPC0_180+8)
.LCPI0_181:
	.long	.L.str.56-(.LPC0_181+8)
.LCPI0_252:
	.long	.L.str.118-(.LPC0_252+8)
.LCPI0_254:
	.long	.L.str.87-(.LPC0_254+8)
.LCPI0_255:
	.long	.L.str.90-(.LPC0_255+8)
.LCPI0_256:
	.long	.L.str.69-(.LPC0_256+8)
.LCPI0_257:
	.long	.L.str.91-(.LPC0_257+8)
.LCPI0_258:
	.long	.L.str.92-(.LPC0_258+8)
.LCPI0_259:
	.long	.L.str.94-(.LPC0_259+8)
.LCPI0_260:
	.long	.L.str.13-(.LPC0_260+8)
.LCPI0_261:
	.long	.L.str.93-(.LPC0_261+8)
.LCPI0_262:
	.long	.L.str.9-(.LPC0_262+8)
.LCPI0_263:
	.long	.L.str.95-(.LPC0_263+8)
.LCPI0_264:
	.long	.L.str.1-(.LPC0_264+8)
.LCPI0_265:
	.long	.L.str.118-(.LPC0_265+8)
.LCPI0_266:
	.long	.L.str.119-(.LPC0_266+8)
.LCPI0_267:
	.long	.L.str.96-(.LPC0_267+8)
.LCPI0_268:
	.long	.L.str.1-(.LPC0_268+8)
.LCPI0_269:
	.long	.L.str.118-(.LPC0_269+8)
.LCPI0_270:
	.long	.L.str.119-(.LPC0_270+8)
.LCPI0_271:
	.long	.L.str.97-(.LPC0_271+8)
.LCPI0_272:
	.long	.L.str.118-(.LPC0_272+8)
.LCPI0_273:
	.long	.L.str.119-(.LPC0_273+8)
.LCPI0_274:
	.long	.L.str.20-(.LPC0_274+8)
.LCPI0_275:
	.long	.L.str.13-(.LPC0_275+8)
.LCPI0_276:
	.long	.L.str.118-(.LPC0_276+8)
.LCPI0_277:
	.long	.L.str.119-(.LPC0_277+8)
.LCPI0_278:
	.long	.L.str.20-(.LPC0_278+8)
.LCPI0_279:
	.long	.L.str.98-(.LPC0_279+8)
.LCPI0_280:
	.long	.L.str.118-(.LPC0_280+8)
.LCPI0_281:
	.long	.L.str.119-(.LPC0_281+8)
.LCPI0_282:
	.long	.L.str.20-(.LPC0_282+8)
.LCPI0_283:
	.long	.L__const.main.more-(.LPC0_283+8)
.LCPI0_284:
	.long	.L__const.main.more-(.LPC0_284+8)
.LCPI0_285:
	.long	.L.str.118-(.LPC0_285+8)
.LCPI0_286:
	.long	.L.str.119-(.LPC0_286+8)
.LCPI0_287:
	.long	.L.str.100-(.LPC0_287+8)
.LCPI0_288:
	.long	.Lstr-(.LPC0_288+8)
.LCPI0_289:
	.long	.L.str.103-(.LPC0_289+8)
.LCPI0_290:
	.long	.L.str.85-(.LPC0_290+8)
.LCPI0_291:
	.long	.L.str.82-(.LPC0_291+8)
.LCPI0_292:
	.long	.L.str.83-(.LPC0_292+8)
.LCPI0_293:
	.long	.L.str.102-(.LPC0_293+8)
.LCPI0_294:
	.long	.L.str.1-(.LPC0_294+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"again"
	.size	.L.str, 6

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"/proc/self/exe"
	.size	.L.str.1, 15

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"PATH=/bin:/usr/bin"
	.size	.L.str.2, 19

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"me"
	.size	.L.str.3, 3

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"seven"
	.size	.L.str.4, 6

	.type	.L__const.main.words,%object    @ @__const.main.words
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.L__const.main.words:
	.long	.L.str.3
	.long	.L.str
	.long	.L.str.4
	.long	0
	.size	.L__const.main.words, 16

	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"X=1"
	.size	.L.str.5, 4

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"PATH"
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"/bin:/usr/bin"
	.size	.L.str.7, 14

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"w"
	.size	.L.str.8, 2

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"w/script"
	.size	.L.str.9, 9

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"echo script $0 $1 $#\n"
	.size	.L.str.10, 22

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"w/named"
	.size	.L.str.11, 8

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"#!/bin/sh -e\necho named $0 $1; false; echo no\n"
	.size	.L.str.12, 47

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"w/plain"
	.size	.L.str.13, 8

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"x\n"
	.size	.L.str.14, 3

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"w/bad"
	.size	.L.str.15, 6

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"#!/none/sh\n"
	.size	.L.str.16, 12

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"w/args"
	.size	.L.str.17, 7

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"#!/bin/echo one two\n"
	.size	.L.str.18, 21

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"%s failed: %s\n"
	.size	.L.str.19, 15

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"execv(self, words)"
	.size	.L.str.20, 19

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"execve(self, words, some)"
	.size	.L.str.21, 26

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"execve(self, words, 0)"
	.size	.L.str.22, 23

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"a b"
	.size	.L.str.23, 4

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.zero	1
	.size	.L.str.24, 1

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"c"
	.size	.L.str.25, 2

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"execl(self, \"me\", \"again\", \"a b\", \"\", \"c\", (char *)0)"
	.size	.L.str.26, 54

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"crash"
	.size	.L.str.27, 6

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"execle(self, \"me\", \"again\", \"crash\", (char *)0, some)"
	.size	.L.str.28, 54

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"/bin/echo"
	.size	.L.str.29, 10

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"echo"
	.size	.L.str.30, 5

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"hello"
	.size	.L.str.31, 6

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"there"
	.size	.L.str.32, 6

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"execl(\"/bin/echo\", \"echo\", \"hello\", \"there\", (char *)0)"
	.size	.L.str.33, 56

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"by"
	.size	.L.str.34, 3

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"path"
	.size	.L.str.35, 5

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"execlp(\"echo\", \"echo\", \"by\", \"path\", (char *)0)"
	.size	.L.str.36, 48

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"nothing"
	.size	.L.str.37, 8

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"execlp(\"nothing\", \"nothing\", (char *)0)"
	.size	.L.str.38, 40

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"s"
	.size	.L.str.39, 2

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"p"
	.size	.L.str.40, 2

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"execl(\"w/script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.41, 39

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"execlp(\"w/script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.42, 40

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"execl(\"w/named\", \"s\", \"p\", (char *)0)"
	.size	.L.str.43, 38

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"q"
	.size	.L.str.44, 2

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"execl(\"w/args\", \"s\", \"p\", \"q\", (char *)0)"
	.size	.L.str.45, 42

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"execl(\"w/bad\", \"s\", (char *)0)"
	.size	.L.str.46, 31

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"execl(\"w/plain\", \"s\", (char *)0)"
	.size	.L.str.47, 33

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"execl(\"w\", \"s\", (char *)0)"
	.size	.L.str.48, 27

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"w/script/x"
	.size	.L.str.49, 11

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"execl(\"w/script/x\", \"s\", (char *)0)"
	.size	.L.str.50, 36

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"execvp(\"\", words)"
	.size	.L.str.51, 18

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"/none:w:/bin"
	.size	.L.str.52, 13

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"script"
	.size	.L.str.53, 7

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"execlp(\"script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.54, 38

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"plain"
	.size	.L.str.55, 6

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"execlp(\"plain\", \"s\", \"p\", (char *)0)"
	.size	.L.str.56, 37

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"system"
	.size	.L.str.57, 7

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"echo from the shell; exit 4"
	.size	.L.str.58, 28

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"kill -9 $$"
	.size	.L.str.59, 11

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"nothing 2>/dev/null"
	.size	.L.str.60, 20

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"system(0) = %d\n"
	.size	.L.str.61, 16

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"X=5 /proc/self/exe again >/dev/null 2>&1; echo a > w/a; cat w/a; rm w/a; ls w"
	.size	.L.str.62, 78

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"echo one; echo two; exit 3"
	.size	.L.str.63, 27

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"r"
	.size	.L.str.64, 2

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"read %s"
	.size	.L.str.65, 8

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"pclose"
	.size	.L.str.66, 7

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"sort; exit 2"
	.size	.L.str.67, 13

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"c\na\nb\n"
	.size	.L.str.68, 7

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"cat"
	.size	.L.str.69, 4

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"we"
	.size	.L.str.70, 3

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"first\n"
	.size	.L.str.71, 7

	.type	.L.str.72,%object               @ @.str.72
.L.str.72:
	.asciz	"pclose f"
	.size	.L.str.72, 9

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"second\n"
	.size	.L.str.73, 8

	.type	.L.str.74,%object               @ @.str.74
.L.str.74:
	.asciz	"pclose g"
	.size	.L.str.74, 9

	.type	.L.str.75,%object               @ @.str.75
.L.str.75:
	.asciz	"x"
	.size	.L.str.75, 2

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	"rw"
	.size	.L.str.76, 3

	.type	.L.str.77,%object               @ @.str.77
.L.str.77:
	.asciz	"popen rw: %d %d\n"
	.size	.L.str.77, 17

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"popen q: %d %d\n"
	.size	.L.str.78, 16

	.type	.L.str.79,%object               @ @.str.79
.L.str.79:
	.asciz	"while :; do echo y; done"
	.size	.L.str.79, 25

	.type	.L.str.80,%object               @ @.str.80
.L.str.80:
	.asciz	"got %s"
	.size	.L.str.80, 7

	.type	.L.str.81,%object               @ @.str.81
.L.str.81:
	.asciz	"w/out"
	.size	.L.str.81, 6

	.type	.L.str.82,%object               @ @.str.82
.L.str.82:
	.asciz	"sh"
	.size	.L.str.82, 3

	.type	.L.str.83,%object               @ @.str.83
.L.str.83:
	.asciz	"-c"
	.size	.L.str.83, 3

	.type	.L.str.84,%object               @ @.str.84
.L.str.84:
	.asciz	"echo to a file; echo and err >&2; exit 6"
	.size	.L.str.84, 41

	.type	.L__const.main.sh,%object       @ @__const.main.sh
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.L__const.main.sh:
	.long	.L.str.82
	.long	.L.str.83
	.long	.L.str.84
	.long	0
	.size	.L__const.main.sh, 16

	.type	.L.str.85,%object               @ @.str.85
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.85:
	.asciz	"/bin/sh"
	.size	.L.str.85, 8

	.type	.L.str.86,%object               @ @.str.86
.L.str.86:
	.asciz	"spawn %d\n"
	.size	.L.str.86, 10

	.type	.L.str.87,%object               @ @.str.87
.L.str.87:
	.asciz	"spawned"
	.size	.L.str.87, 8

	.type	.L.str.88,%object               @ @.str.88
.L.str.88:
	.asciz	"cat w/out"
	.size	.L.str.88, 10

	.type	.L__const.main.cat,%object      @ @__const.main.cat
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.L__const.main.cat:
	.long	.L.str.69
	.long	.L.str.53
	.long	0
	.size	.L__const.main.cat, 12

	.type	.L.str.89,%object               @ @.str.89
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.89:
	.asciz	"spawnp %d\n"
	.size	.L.str.89, 11

	.type	.L.str.90,%object               @ @.str.90
.L.str.90:
	.asciz	"missing"
	.size	.L.str.90, 8

	.type	.L.str.91,%object               @ @.str.91
.L.str.91:
	.asciz	"spawnp %d"
	.size	.L.str.91, 10

	.type	.L.str.92,%object               @ @.str.92
.L.str.92:
	.asciz	" id %d\n"
	.size	.L.str.92, 8

	.type	.L.str.93,%object               @ @.str.93
.L.str.93:
	.asciz	"missing %d, plain %d\n"
	.size	.L.str.93, 22

	.type	.L.str.94,%object               @ @.str.94
.L.str.94:
	.asciz	"/none"
	.size	.L.str.94, 6

	.type	.L.str.95,%object               @ @.str.95
.L.str.95:
	.asciz	"script %d\n"
	.size	.L.str.95, 11

	.type	.L.str.96,%object               @ @.str.96
.L.str.96:
	.asciz	"mask"
	.size	.L.str.96, 5

	.type	.L.str.97,%object               @ @.str.97
.L.str.97:
	.asciz	"default"
	.size	.L.str.97, 8

	.type	.L.str.98,%object               @ @.str.98
.L.str.98:
	.asciz	"cloexec %d\n"
	.size	.L.str.98, 12

	.type	.L.str.99,%object               @ @.str.99
.L.str.99:
	.asciz	"pipe"
	.size	.L.str.99, 5

	.type	.L__const.main.more,%object     @ @__const.main.more
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.L__const.main.more:
	.long	.L.str.3
	.long	.L.str
	.long	.L.str.99
	.long	0
	.size	.L__const.main.more, 16

	.type	.L.str.100,%object              @ @.str.100
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.100:
	.asciz	"broken pipe"
	.size	.L.str.100, 12

	.type	.L.str.102,%object              @ @.str.102
.L.str.102:
	.asciz	"rm -rf w; echo replaced $1; exit 21"
	.size	.L.str.102, 36

	.type	.L.str.103,%object              @ @.str.103
.L.str.103:
	.asciz	"y"
	.size	.L.str.103, 2

	.type	.L.str.104,%object              @ @.str.104
.L.str.104:
	.asciz	"again: %d args"
	.size	.L.str.104, 15

	.type	.L.str.105,%object              @ @.str.105
.L.str.105:
	.asciz	" [%s]"
	.size	.L.str.105, 6

	.type	.L.str.106,%object              @ @.str.106
.L.str.106:
	.asciz	"X"
	.size	.L.str.106, 2

	.type	.L.str.107,%object              @ @.str.107
.L.str.107:
	.asciz	", X=%s, %d variables, 10 %s, 12 %s"
	.size	.L.str.107, 35

	.type	.L.str.108,%object              @ @.str.108
.L.str.108:
	.asciz	"none"
	.size	.L.str.108, 5

	.type	.L.str.109,%object              @ @.str.109
.L.str.109:
	.asciz	"blocked"
	.size	.L.str.109, 8

	.type	.L.str.110,%object              @ @.str.110
.L.str.110:
	.asciz	"open"
	.size	.L.str.110, 5

	.type	.L.str.111,%object              @ @.str.111
.L.str.111:
	.asciz	", usr1 %s, pid %s, fd 9 %s\n"
	.size	.L.str.111, 28

	.type	.L.str.112,%object              @ @.str.112
.L.str.112:
	.asciz	"ignored"
	.size	.L.str.112, 8

	.type	.L.str.113,%object              @ @.str.113
.L.str.113:
	.asciz	"usual"
	.size	.L.str.113, 6

	.type	.L.str.114,%object              @ @.str.114
.L.str.114:
	.asciz	"ok"
	.size	.L.str.114, 3

	.type	.L.str.115,%object              @ @.str.115
.L.str.115:
	.asciz	"bad"
	.size	.L.str.115, 4

	.type	.L.str.116,%object              @ @.str.116
.L.str.116:
	.asciz	"shut"
	.size	.L.str.116, 5

	.type	.L.str.117,%object              @ @.str.117
.L.str.117:
	.asciz	"more\n"
	.size	.L.str.117, 6

	.type	.L.str.118,%object              @ @.str.118
.L.str.118:
	.asciz	"%s: exit %d\n"
	.size	.L.str.118, 13

	.type	.L.str.119,%object              @ @.str.119
.L.str.119:
	.asciz	"%s: signal %d\n"
	.size	.L.str.119, 15

	.type	.Lstr,%object                   @ @str
.Lstr:
	.asciz	"last"
	.size	.Lstr, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
