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
	.file	"events.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#484
	sub	sp, sp, #484
	movw	r1, #2048
	mov	r0, #3
	movt	r1, #8
	bl	eventfd
	mov	r4, r0
	mov	r0, #0
	add	r1, sp, #16
	str	r0, [sp, #20]
	str	r0, [sp, #16]
	mov	r0, r4
	bl	eventfd_read
	ldr	r6, .LCPI0_274
	mov	r5, r0
	cmn	r0, #1
.LPC0_0:
	add	r6, pc, r6
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_2
@ %bb.1:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_275
.LPC0_1:
	add	r3, pc, r3
.LBB0_2:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_276
	ldr	r1, .LCPI0_277
.LPC0_2:
	add	r0, pc, r0
.LPC0_3:
	add	r1, pc, r1
	bl	printf
	ldr	r2, [sp, #16]
	ldr	r3, [sp, #20]
	ldr	r0, .LCPI0_278
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	add	r1, sp, #16
	mov	r0, r4
	bl	eventfd_read
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_4
@ %bb.3:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_279
.LPC0_5:
	add	r3, pc, r3
.LBB0_4:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_280
	ldr	r1, .LCPI0_281
.LPC0_6:
	add	r0, pc, r0
.LPC0_7:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mvn	r2, #0
	mov	r3, #0
	mvn	r8, #0
	bl	eventfd_write
	mov	r0, r4
	mov	r2, #1
	mov	r3, #1
	bl	eventfd_write
	add	r1, sp, #16
	mov	r0, r4
	bl	eventfd_read
	ldr	r2, [sp, #16]
	ldr	r3, [sp, #20]
	ldr	r0, .LCPI0_282
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	mvn	r2, #1
	mvn	r3, #0
	mvn	r7, #1
	bl	eventfd_write
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_6
@ %bb.5:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_283
.LPC0_9:
	add	r3, pc, r3
.LBB0_6:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_284
	ldr	r1, .LCPI0_285
.LPC0_10:
	add	r0, pc, r0
.LPC0_11:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mov	r2, #1
	mov	r3, #0
	bl	eventfd_write
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_8
@ %bb.7:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_286
.LPC0_12:
	add	r3, pc, r3
.LBB0_8:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_287
	ldr	r1, .LCPI0_288
.LPC0_13:
	add	r0, pc, r0
.LPC0_14:
	add	r1, pc, r1
	bl	printf
	adds	r2, r7, #1
	mov	r0, r4
	adc	r3, r8, #0
	bl	eventfd_write
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_10
@ %bb.9:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_289
.LPC0_15:
	add	r3, pc, r3
.LBB0_10:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_290
	ldr	r1, .LCPI0_291
.LPC0_16:
	add	r0, pc, r0
.LPC0_17:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #16
	mov	r0, r4
	mov	r2, #4
	bl	read
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_12
@ %bb.11:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_292
.LPC0_18:
	add	r3, pc, r3
.LBB0_12:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_293
	ldr	r1, .LCPI0_294
.LPC0_19:
	add	r0, pc, r0
.LPC0_20:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mov	r1, #1
	mov	r8, #1
	bl	fcntl
	mov	r1, r0
	ldr	r0, .LCPI0_295
.LPC0_21:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	close
	mov	r0, #2
	movw	r1, #2049
	bl	eventfd
	add	r5, sp, #16
	mov	r9, #0
	mov	r4, r0
	str	r9, [sp, #20]
	mov	r1, r5
	str	r9, [sp, #16]
	bl	eventfd_read
	ldr	r2, [sp, #16]
	mov	r1, r0
	ldr	r3, [sp, #20]
	ldr	r7, .LCPI0_296
.LPC0_22:
	add	r7, pc, r7
	mov	r0, r7
	bl	printf
	mov	r0, r4
	mov	r1, r5
	str	r9, [sp, #20]
	str	r9, [sp, #16]
	bl	eventfd_read
	ldr	r2, [sp, #16]
	mov	r1, r0
	ldr	r3, [sp, #20]
	mov	r0, r7
	bl	printf
	mov	r0, r4
	mov	r1, r5
	str	r9, [sp, #20]
	str	r9, [sp, #16]
	bl	eventfd_read
	ldr	r2, [sp, #16]
	mov	r1, r0
	ldr	r3, [sp, #20]
	mov	r0, r7
	bl	printf
	mov	r0, r4
	bl	close
	mov	r0, #0
	mov	r1, #16
	bl	eventfd
	mov	r4, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_14
@ %bb.13:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_297
.LPC0_23:
	add	r3, pc, r3
.LBB0_14:
	str	r0, [sp]
	mov	r2, r4
	ldr	r0, .LCPI0_298
	ldr	r1, .LCPI0_299
.LPC0_24:
	add	r0, pc, r0
.LPC0_25:
	add	r1, pc, r1
	bl	printf
	mov	r0, #524288
	bl	epoll_create1
	mov	r10, r0
	add	r0, sp, #160
	bl	pipe
	add	r0, sp, #416
	bl	pipe
	movw	r0, #22136
	ldr	r2, [sp, #160]
	movt	r0, #4660
	add	r3, sp, #16
	str	r0, [sp, #28]
	mov	r0, r10
	mov	r1, #1
	str	r8, [sp, #24]
	str	r9, [sp, #20]
	str	r8, [sp, #16]
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_16
@ %bb.15:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_300
.LPC0_26:
	add	r3, pc, r3
.LBB0_16:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_301
	ldr	r1, .LCPI0_302
.LPC0_27:
	add	r0, pc, r0
.LPC0_28:
	add	r1, pc, r1
	bl	printf
	ldr	r2, [sp, #160]
	add	r3, sp, #16
	mov	r4, #0
	mov	r7, #1
	mov	r0, r10
	mov	r1, #1
	str	r4, [sp, #28]
	str	r7, [sp, #24]
	str	r4, [sp, #20]
	str	r7, [sp, #16]
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_18
@ %bb.17:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_303
.LPC0_29:
	add	r3, pc, r3
.LBB0_18:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_304
	ldr	r1, .LCPI0_305
.LPC0_30:
	add	r0, pc, r0
.LPC0_31:
	add	r1, pc, r1
	bl	printf
	ldr	r2, [sp, #416]
	mov	r0, #2
	add	r3, sp, #16
	str	r0, [sp, #24]
	mov	r0, r10
	mov	r1, #1
	str	r4, [sp, #28]
	str	r4, [sp, #20]
	str	r7, [sp, #16]
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_20
@ %bb.19:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_306
.LPC0_32:
	add	r3, pc, r3
.LBB0_20:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_307
	ldr	r1, .LCPI0_308
.LPC0_33:
	add	r0, pc, r0
.LPC0_34:
	add	r1, pc, r1
	bl	printf
	ldr	r2, [sp, #164]
	add	r3, sp, #16
	mov	r4, #0
	mov	r7, #1
	mov	r0, r10
	mov	r1, #3
	str	r4, [sp, #28]
	str	r7, [sp, #24]
	str	r4, [sp, #20]
	str	r7, [sp, #16]
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_22
@ %bb.21:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_309
.LPC0_35:
	add	r3, pc, r3
.LBB0_22:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_310
	ldr	r1, .LCPI0_311
.LPC0_36:
	add	r0, pc, r0
.LPC0_37:
	add	r1, pc, r1
	bl	printf
	add	r3, sp, #16
	mov	r0, r10
	mov	r1, #1
	mov	r2, r10
	str	r4, [sp, #28]
	str	r7, [sp, #24]
	str	r4, [sp, #20]
	str	r7, [sp, #16]
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_24
@ %bb.23:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_312
.LPC0_38:
	add	r3, pc, r3
.LBB0_24:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_313
	ldr	r1, .LCPI0_314
.LPC0_39:
	add	r0, pc, r0
.LPC0_40:
	add	r1, pc, r1
	bl	printf
	add	r3, sp, #16
	mov	r7, #0
	mov	r4, #1
	mov	r0, r10
	mov	r1, #1
	mov	r2, #99
	str	r7, [sp, #28]
	str	r4, [sp, #24]
	str	r7, [sp, #20]
	str	r4, [sp, #16]
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_26
@ %bb.25:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_315
.LPC0_41:
	add	r3, pc, r3
.LBB0_26:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_316
	ldr	r1, .LCPI0_317
.LPC0_42:
	add	r0, pc, r0
.LPC0_43:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_318
	mov	r1, #0
.LPC0_44:
	add	r0, pc, r0
	bl	memfd_create
	mov	r8, r0
	add	r3, sp, #16
	mov	r0, r10
	mov	r1, #1
	mov	r2, r8
	str	r7, [sp, #28]
	str	r4, [sp, #24]
	str	r7, [sp, #20]
	str	r4, [sp, #16]
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r6
	mov	r0, r6
	bgt	.LBB0_28
@ %bb.27:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_319
.LPC0_45:
	add	r3, pc, r3
.LBB0_28:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_320
	ldr	r1, .LCPI0_321
.LPC0_46:
	add	r0, pc, r0
.LPC0_47:
	add	r1, pc, r1
	bl	printf
	mov	r3, #1
	ldr	r0, [sp, #160]
	ldr	r2, [sp, #416]
	mov	r1, #0
	str	r3, [sp, #24]
	str	r3, [sp, #16]
	add	r3, sp, #16
	str	r1, [sp, #28]
	str	r1, [sp, #20]
	mov	r1, #1
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r0, r6
	bgt	.LBB0_30
@ %bb.29:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r6, .LCPI0_322
.LPC0_48:
	add	r6, pc, r6
.LBB0_30:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_323
	mov	r3, r6
	ldr	r1, .LCPI0_324
.LPC0_49:
	add	r0, pc, r0
.LPC0_50:
	add	r1, pc, r1
	bl	printf
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_325
	ldr	r1, .LCPI0_326
	mov	r2, r5
.LPC0_51:
	add	r0, pc, r0
.LPC0_52:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_33
@ %bb.31:
	add	r4, r6, #8
	ldr	r6, .LCPI0_327
.LPC0_53:
	add	r6, pc, r6
.LBB0_32:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_32
.LBB0_33:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #420]
	mov	r2, #1
	ldr	r1, .LCPI0_328
.LPC0_54:
	add	r1, pc, r1
	bl	write
	ldr	r0, [sp, #164]
	mov	r2, #1
	ldr	r1, .LCPI0_329
.LPC0_55:
	add	r1, pc, r1
	bl	write
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_330
	ldr	r1, .LCPI0_331
	mov	r2, r5
.LPC0_56:
	add	r0, pc, r0
.LPC0_57:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_36
@ %bb.34:
	add	r4, r6, #8
	ldr	r6, .LCPI0_332
.LPC0_58:
	add	r6, pc, r6
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_35
.LBB0_36:
	mov	r0, #10
	bl	putchar
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #1
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_333
	ldr	r1, .LCPI0_334
	mov	r2, r5
.LPC0_59:
	add	r0, pc, r0
.LPC0_60:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_39
@ %bb.37:
	add	r4, r6, #8
	ldr	r6, .LCPI0_335
.LPC0_61:
	add	r6, pc, r6
.LBB0_38:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_38
.LBB0_39:
	mov	r0, #10
	bl	putchar
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #1
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_336
	ldr	r1, .LCPI0_337
	mov	r2, r5
.LPC0_62:
	add	r0, pc, r0
.LPC0_63:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_42
@ %bb.40:
	add	r4, r6, #8
	ldr	r6, .LCPI0_338
.LPC0_64:
	add	r6, pc, r6
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_41
.LBB0_42:
	mov	r0, #10
	bl	putchar
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #1
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_339
	ldr	r1, .LCPI0_340
	mov	r2, r5
.LPC0_65:
	add	r0, pc, r0
.LPC0_66:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_45
@ %bb.43:
	add	r4, r6, #8
	ldr	r6, .LCPI0_341
.LPC0_67:
	add	r6, pc, r6
.LBB0_44:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_44
.LBB0_45:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #160]
	add	r1, sp, #288
	mov	r2, #1
	bl	read
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	mov	r4, #0
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_342
	ldr	r1, .LCPI0_343
	mov	r2, r5
.LPC0_68:
	add	r0, pc, r0
.LPC0_69:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_48
@ %bb.46:
	add	r7, r6, #8
	ldr	r6, .LCPI0_344
.LPC0_70:
	add	r6, pc, r6
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r7]
	ldr	r0, [r7, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r7, r7, #16
	subs	r5, r5, #1
	bne	.LBB0_47
.LBB0_48:
	mov	r0, #10
	bl	putchar
	mov	r0, #2
	ldr	r2, [sp, #416]
	str	r0, [sp, #24]
	mov	r0, #-2147483647
	add	r3, sp, #16
	str	r0, [sp, #16]
	mov	r0, r10
	mov	r1, #3
	str	r4, [sp, #28]
	str	r4, [sp, #20]
	bl	epoll_ctl
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_345
	ldr	r1, .LCPI0_346
	mov	r2, r5
.LPC0_71:
	add	r0, pc, r0
.LPC0_72:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_51
@ %bb.49:
	add	r4, r6, #8
	ldr	r6, .LCPI0_347
.LPC0_73:
	add	r6, pc, r6
.LBB0_50:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_50
.LBB0_51:
	mov	r0, #10
	bl	putchar
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_348
	ldr	r1, .LCPI0_349
	mov	r2, r5
.LPC0_74:
	add	r0, pc, r0
.LPC0_75:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_54
@ %bb.52:
	add	r4, r6, #8
	ldr	r6, .LCPI0_350
.LPC0_76:
	add	r6, pc, r6
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_53
.LBB0_54:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #420]
	mov	r2, #1
	ldr	r1, .LCPI0_351
.LPC0_77:
	add	r1, pc, r1
	bl	write
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_352
	ldr	r1, .LCPI0_353
	mov	r2, r5
.LPC0_78:
	add	r0, pc, r0
.LPC0_79:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_57
@ %bb.55:
	add	r4, r6, #8
	ldr	r6, .LCPI0_354
.LPC0_80:
	add	r6, pc, r6
.LBB0_56:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_56
.LBB0_57:
	mov	r0, #10
	bl	putchar
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	mov	r4, #0
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_355
	ldr	r1, .LCPI0_356
	mov	r2, r5
.LPC0_81:
	add	r0, pc, r0
.LPC0_82:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_60
@ %bb.58:
	add	r7, r6, #8
	ldr	r6, .LCPI0_357
.LPC0_83:
	add	r6, pc, r6
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r7]
	ldr	r0, [r7, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r7, r7, #16
	subs	r5, r5, #1
	bne	.LBB0_59
.LBB0_60:
	mov	r0, #10
	bl	putchar
	mov	r0, #3
	ldr	r2, [sp, #416]
	str	r0, [sp, #24]
	mov	r0, #1073741825
	add	r3, sp, #16
	str	r0, [sp, #16]
	mov	r0, r10
	mov	r1, #3
	str	r4, [sp, #28]
	str	r4, [sp, #20]
	bl	epoll_ctl
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_358
	ldr	r1, .LCPI0_359
	mov	r2, r5
.LPC0_84:
	add	r0, pc, r0
.LPC0_85:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_63
@ %bb.61:
	add	r4, r6, #8
	ldr	r6, .LCPI0_360
.LPC0_86:
	add	r6, pc, r6
.LBB0_62:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_62
.LBB0_63:
	mov	r0, #10
	bl	putchar
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	mov	r4, #0
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_361
	ldr	r1, .LCPI0_362
	mov	r2, r5
.LPC0_87:
	add	r0, pc, r0
.LPC0_88:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_66
@ %bb.64:
	add	r7, r6, #8
	ldr	r6, .LCPI0_363
.LPC0_89:
	add	r6, pc, r6
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r7]
	ldr	r0, [r7, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r7, r7, #16
	subs	r5, r5, #1
	bne	.LBB0_65
.LBB0_66:
	mov	r0, #10
	bl	putchar
	mov	r0, #4
	ldr	r2, [sp, #416]
	str	r0, [sp, #24]
	mov	r0, #1073741825
	add	r3, sp, #16
	str	r0, [sp, #16]
	mov	r0, r10
	mov	r1, #3
	str	r4, [sp, #28]
	str	r4, [sp, #20]
	bl	epoll_ctl
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_364
	ldr	r1, .LCPI0_365
	mov	r2, r5
.LPC0_90:
	add	r0, pc, r0
.LPC0_91:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_69
@ %bb.67:
	add	r4, r6, #8
	ldr	r6, .LCPI0_366
.LPC0_92:
	add	r6, pc, r6
.LBB0_68:                               @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_68
.LBB0_69:
	mov	r0, #10
	bl	putchar
	ldr	r2, [sp, #416]
	mov	r0, r10
	mov	r1, #2
	mov	r3, #0
	mov	r4, #0
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	ble	.LBB0_230
@ %bb.70:
	ldr	r3, .LCPI0_367
.LPC0_93:
	add	r3, pc, r3
	mov	r0, r3
	b	.LBB0_231
	.p2align	2
@ %bb.71:
.LCPI0_274:
	.long	.L.str.13-(.LPC0_0+8)
	.p2align	2
@ %bb.72:
.LCPI0_275:
	.long	.L.str.12-(.LPC0_1+8)
	.p2align	2
@ %bb.73:
.LCPI0_276:
	.long	.L.str.11-(.LPC0_2+8)
	.p2align	2
@ %bb.74:
.LCPI0_277:
	.long	.L.str-(.LPC0_3+8)
	.p2align	2
@ %bb.75:
.LCPI0_278:
	.long	.L.str.1-(.LPC0_4+8)
	.p2align	2
@ %bb.76:
.LCPI0_279:
	.long	.L.str.12-(.LPC0_5+8)
	.p2align	2
@ %bb.77:
.LCPI0_280:
	.long	.L.str.11-(.LPC0_6+8)
	.p2align	2
@ %bb.78:
.LCPI0_281:
	.long	.L.str.2-(.LPC0_7+8)
	.p2align	2
@ %bb.79:
.LCPI0_282:
	.long	.L.str.3-(.LPC0_8+8)
	.p2align	2
@ %bb.80:
.LCPI0_283:
	.long	.L.str.12-(.LPC0_9+8)
	.p2align	2
@ %bb.81:
.LCPI0_284:
	.long	.L.str.11-(.LPC0_10+8)
	.p2align	2
@ %bb.82:
.LCPI0_285:
	.long	.L.str.4-(.LPC0_11+8)
	.p2align	2
@ %bb.83:
.LCPI0_286:
	.long	.L.str.12-(.LPC0_12+8)
	.p2align	2
@ %bb.84:
.LCPI0_287:
	.long	.L.str.11-(.LPC0_13+8)
	.p2align	2
@ %bb.85:
.LCPI0_288:
	.long	.L.str.5-(.LPC0_14+8)
	.p2align	2
@ %bb.86:
.LCPI0_289:
	.long	.L.str.12-(.LPC0_15+8)
	.p2align	2
@ %bb.87:
.LCPI0_290:
	.long	.L.str.11-(.LPC0_16+8)
	.p2align	2
@ %bb.88:
.LCPI0_291:
	.long	.L.str.6-(.LPC0_17+8)
	.p2align	2
@ %bb.89:
.LCPI0_292:
	.long	.L.str.12-(.LPC0_18+8)
	.p2align	2
@ %bb.90:
.LCPI0_293:
	.long	.L.str.11-(.LPC0_19+8)
	.p2align	2
@ %bb.91:
.LCPI0_294:
	.long	.L.str.7-(.LPC0_20+8)
	.p2align	2
@ %bb.92:
.LCPI0_295:
	.long	.L.str.8-(.LPC0_21+8)
	.p2align	2
@ %bb.93:
.LCPI0_296:
	.long	.L.str.9-(.LPC0_22+8)
	.p2align	2
@ %bb.94:
.LCPI0_297:
	.long	.L.str.12-(.LPC0_23+8)
	.p2align	2
@ %bb.95:
.LCPI0_298:
	.long	.L.str.11-(.LPC0_24+8)
	.p2align	2
@ %bb.96:
.LCPI0_299:
	.long	.L.str.10-(.LPC0_25+8)
	.p2align	2
@ %bb.97:
.LCPI0_300:
	.long	.L.str.12-(.LPC0_26+8)
	.p2align	2
@ %bb.98:
.LCPI0_301:
	.long	.L.str.11-(.LPC0_27+8)
	.p2align	2
@ %bb.99:
.LCPI0_302:
	.long	.L.str.14-(.LPC0_28+8)
	.p2align	2
@ %bb.100:
.LCPI0_303:
	.long	.L.str.12-(.LPC0_29+8)
	.p2align	2
@ %bb.101:
.LCPI0_304:
	.long	.L.str.11-(.LPC0_30+8)
	.p2align	2
@ %bb.102:
.LCPI0_305:
	.long	.L.str.15-(.LPC0_31+8)
	.p2align	2
@ %bb.103:
.LCPI0_306:
	.long	.L.str.12-(.LPC0_32+8)
	.p2align	2
@ %bb.104:
.LCPI0_307:
	.long	.L.str.11-(.LPC0_33+8)
	.p2align	2
@ %bb.105:
.LCPI0_308:
	.long	.L.str.16-(.LPC0_34+8)
	.p2align	2
@ %bb.106:
.LCPI0_309:
	.long	.L.str.12-(.LPC0_35+8)
	.p2align	2
@ %bb.107:
.LCPI0_310:
	.long	.L.str.11-(.LPC0_36+8)
	.p2align	2
@ %bb.108:
.LCPI0_311:
	.long	.L.str.17-(.LPC0_37+8)
	.p2align	2
@ %bb.109:
.LCPI0_312:
	.long	.L.str.12-(.LPC0_38+8)
	.p2align	2
@ %bb.110:
.LCPI0_313:
	.long	.L.str.11-(.LPC0_39+8)
	.p2align	2
@ %bb.111:
.LCPI0_314:
	.long	.L.str.18-(.LPC0_40+8)
	.p2align	2
@ %bb.112:
.LCPI0_315:
	.long	.L.str.12-(.LPC0_41+8)
	.p2align	2
@ %bb.113:
.LCPI0_316:
	.long	.L.str.11-(.LPC0_42+8)
	.p2align	2
@ %bb.114:
.LCPI0_317:
	.long	.L.str.19-(.LPC0_43+8)
	.p2align	2
@ %bb.115:
.LCPI0_318:
	.long	.L.str.20-(.LPC0_44+8)
	.p2align	2
@ %bb.116:
.LCPI0_319:
	.long	.L.str.12-(.LPC0_45+8)
	.p2align	2
@ %bb.117:
.LCPI0_320:
	.long	.L.str.11-(.LPC0_46+8)
	.p2align	2
@ %bb.118:
.LCPI0_321:
	.long	.L.str.21-(.LPC0_47+8)
	.p2align	2
@ %bb.119:
.LCPI0_322:
	.long	.L.str.12-(.LPC0_48+8)
	.p2align	2
@ %bb.120:
.LCPI0_323:
	.long	.L.str.11-(.LPC0_49+8)
	.p2align	2
@ %bb.121:
.LCPI0_324:
	.long	.L.str.22-(.LPC0_50+8)
	.p2align	2
@ %bb.122:
.LCPI0_325:
	.long	.L.str.53-(.LPC0_51+8)
	.p2align	2
@ %bb.123:
.LCPI0_326:
	.long	.L.str.23-(.LPC0_52+8)
	.p2align	2
@ %bb.124:
.LCPI0_327:
	.long	.L.str.54-(.LPC0_53+8)
	.p2align	2
@ %bb.125:
.LCPI0_328:
	.long	.L.str.24-(.LPC0_54+8)
	.p2align	2
@ %bb.126:
.LCPI0_329:
	.long	.L.str.25-(.LPC0_55+8)
	.p2align	2
@ %bb.127:
.LCPI0_330:
	.long	.L.str.53-(.LPC0_56+8)
	.p2align	2
@ %bb.128:
.LCPI0_331:
	.long	.L.str.26-(.LPC0_57+8)
	.p2align	2
@ %bb.129:
.LCPI0_332:
	.long	.L.str.54-(.LPC0_58+8)
	.p2align	2
@ %bb.130:
.LCPI0_333:
	.long	.L.str.53-(.LPC0_59+8)
	.p2align	2
@ %bb.131:
.LCPI0_334:
	.long	.L.str.27-(.LPC0_60+8)
	.p2align	2
@ %bb.132:
.LCPI0_335:
	.long	.L.str.54-(.LPC0_61+8)
	.p2align	2
@ %bb.133:
.LCPI0_336:
	.long	.L.str.53-(.LPC0_62+8)
	.p2align	2
@ %bb.134:
.LCPI0_337:
	.long	.L.str.28-(.LPC0_63+8)
	.p2align	2
@ %bb.135:
.LCPI0_338:
	.long	.L.str.54-(.LPC0_64+8)
	.p2align	2
@ %bb.136:
.LCPI0_339:
	.long	.L.str.53-(.LPC0_65+8)
	.p2align	2
@ %bb.137:
.LCPI0_340:
	.long	.L.str.29-(.LPC0_66+8)
	.p2align	2
@ %bb.138:
.LCPI0_341:
	.long	.L.str.54-(.LPC0_67+8)
	.p2align	2
@ %bb.139:
.LCPI0_342:
	.long	.L.str.53-(.LPC0_68+8)
	.p2align	2
@ %bb.140:
.LCPI0_343:
	.long	.L.str.30-(.LPC0_69+8)
	.p2align	2
@ %bb.141:
.LCPI0_344:
	.long	.L.str.54-(.LPC0_70+8)
	.p2align	2
@ %bb.142:
.LCPI0_345:
	.long	.L.str.53-(.LPC0_71+8)
	.p2align	2
@ %bb.143:
.LCPI0_346:
	.long	.L.str.31-(.LPC0_72+8)
	.p2align	2
@ %bb.144:
.LCPI0_347:
	.long	.L.str.54-(.LPC0_73+8)
	.p2align	2
@ %bb.145:
.LCPI0_348:
	.long	.L.str.53-(.LPC0_74+8)
	.p2align	2
@ %bb.146:
.LCPI0_349:
	.long	.L.str.32-(.LPC0_75+8)
	.p2align	2
@ %bb.147:
.LCPI0_350:
	.long	.L.str.54-(.LPC0_76+8)
	.p2align	2
@ %bb.148:
.LCPI0_351:
	.long	.L.str.33-(.LPC0_77+8)
	.p2align	2
@ %bb.149:
.LCPI0_352:
	.long	.L.str.53-(.LPC0_78+8)
	.p2align	2
@ %bb.150:
.LCPI0_353:
	.long	.L.str.34-(.LPC0_79+8)
	.p2align	2
@ %bb.151:
.LCPI0_354:
	.long	.L.str.54-(.LPC0_80+8)
	.p2align	2
@ %bb.152:
.LCPI0_355:
	.long	.L.str.53-(.LPC0_81+8)
	.p2align	2
@ %bb.153:
.LCPI0_356:
	.long	.L.str.35-(.LPC0_82+8)
	.p2align	2
@ %bb.154:
.LCPI0_357:
	.long	.L.str.54-(.LPC0_83+8)
	.p2align	2
@ %bb.155:
.LCPI0_358:
	.long	.L.str.53-(.LPC0_84+8)
	.p2align	2
@ %bb.156:
.LCPI0_359:
	.long	.L.str.36-(.LPC0_85+8)
	.p2align	2
@ %bb.157:
.LCPI0_360:
	.long	.L.str.54-(.LPC0_86+8)
	.p2align	2
@ %bb.158:
.LCPI0_361:
	.long	.L.str.53-(.LPC0_87+8)
	.p2align	2
@ %bb.159:
.LCPI0_362:
	.long	.L.str.37-(.LPC0_88+8)
	.p2align	2
@ %bb.160:
.LCPI0_363:
	.long	.L.str.54-(.LPC0_89+8)
	.p2align	2
@ %bb.161:
.LCPI0_364:
	.long	.L.str.53-(.LPC0_90+8)
	.p2align	2
@ %bb.162:
.LCPI0_365:
	.long	.L.str.38-(.LPC0_91+8)
	.p2align	2
@ %bb.163:
.LCPI0_366:
	.long	.L.str.54-(.LPC0_92+8)
	.p2align	2
@ %bb.164:
.LCPI0_367:
	.long	.L.str.13-(.LPC0_93+8)
	.p2align	2
@ %bb.165:
.LCPI0_368:
	.long	.L.str.12-(.LPC0_94+8)
	.p2align	2
@ %bb.166:
.LCPI0_369:
	.long	.L.str.11-(.LPC0_95+8)
	.p2align	2
@ %bb.167:
.LCPI0_370:
	.long	.L.str.39-(.LPC0_96+8)
	.p2align	2
@ %bb.168:
.LCPI0_371:
	.long	.L.str.53-(.LPC0_97+8)
	.p2align	2
@ %bb.169:
.LCPI0_372:
	.long	.L.str.40-(.LPC0_98+8)
	.p2align	2
@ %bb.170:
.LCPI0_373:
	.long	.L.str.54-(.LPC0_99+8)
	.p2align	2
@ %bb.171:
.LCPI0_374:
	.long	_ZZL5pollsvE5block-(.LPC0_100+8)
	.p2align	2
@ %bb.172:
.LCPI0_375:
	.long	.L.str.41-(.LPC0_101+8)
	.p2align	2
@ %bb.173:
.LCPI0_376:
	.long	.L.str.53-(.LPC0_102+8)
	.p2align	2
@ %bb.174:
.LCPI0_377:
	.long	.L.str.42-(.LPC0_103+8)
	.p2align	2
@ %bb.175:
.LCPI0_378:
	.long	.L.str.54-(.LPC0_104+8)
	.p2align	2
@ %bb.176:
.LCPI0_379:
	.long	_ZZL5pollsvE5block-(.LPC0_105+8)
	.p2align	2
@ %bb.177:
.LCPI0_380:
	.long	.L.str.53-(.LPC0_106+8)
	.p2align	2
@ %bb.178:
.LCPI0_381:
	.long	.L.str.43-(.LPC0_107+8)
	.p2align	2
@ %bb.179:
.LCPI0_382:
	.long	.L.str.54-(.LPC0_108+8)
	.p2align	2
@ %bb.180:
.LCPI0_383:
	.long	.L.str.53-(.LPC0_109+8)
	.p2align	2
@ %bb.181:
.LCPI0_384:
	.long	.L.str.44-(.LPC0_110+8)
	.p2align	2
@ %bb.182:
.LCPI0_385:
	.long	.L.str.54-(.LPC0_111+8)
	.p2align	2
@ %bb.183:
.LCPI0_386:
	.long	.L.str.53-(.LPC0_112+8)
	.p2align	2
@ %bb.184:
.LCPI0_387:
	.long	.L.str.45-(.LPC0_113+8)
	.p2align	2
@ %bb.185:
.LCPI0_388:
	.long	.L.str.54-(.LPC0_114+8)
	.p2align	2
@ %bb.186:
.LCPI0_389:
	.long	.L.str.13-(.LPC0_115+8)
	.p2align	2
@ %bb.187:
.LCPI0_390:
	.long	.L.str.12-(.LPC0_116+8)
	.p2align	2
@ %bb.188:
.LCPI0_391:
	.long	.L.str.11-(.LPC0_117+8)
	.p2align	2
@ %bb.189:
.LCPI0_392:
	.long	.L.str.46-(.LPC0_118+8)
	.p2align	2
@ %bb.190:
.LCPI0_393:
	.long	.L.str.12-(.LPC0_119+8)
	.p2align	2
@ %bb.191:
.LCPI0_394:
	.long	.L.str.11-(.LPC0_120+8)
	.p2align	2
@ %bb.192:
.LCPI0_395:
	.long	.L.str.47-(.LPC0_121+8)
	.p2align	2
@ %bb.193:
.LCPI0_396:
	.long	.L.str.53-(.LPC0_122+8)
	.p2align	2
@ %bb.194:
.LCPI0_397:
	.long	.L.str.48-(.LPC0_123+8)
	.p2align	2
@ %bb.195:
.LCPI0_398:
	.long	.L.str.54-(.LPC0_124+8)
	.p2align	2
@ %bb.196:
.LCPI0_399:
	.long	.L.str.53-(.LPC0_125+8)
	.p2align	2
@ %bb.197:
.LCPI0_400:
	.long	.L.str.49-(.LPC0_126+8)
	.p2align	2
@ %bb.198:
.LCPI0_401:
	.long	.L.str.54-(.LPC0_127+8)
	.p2align	2
@ %bb.199:
.LCPI0_402:
	.long	.L.str.53-(.LPC0_128+8)
	.p2align	2
@ %bb.200:
.LCPI0_403:
	.long	.L.str.50-(.LPC0_129+8)
	.p2align	2
@ %bb.201:
.LCPI0_404:
	.long	.L.str.54-(.LPC0_130+8)
	.p2align	2
@ %bb.202:
.LCPI0_405:
	.long	.L.str.13-(.LPC0_131+8)
	.p2align	2
@ %bb.203:
.LCPI0_406:
	.long	.L.str.12-(.LPC0_132+8)
	.p2align	2
@ %bb.204:
.LCPI0_407:
	.long	.L.str.11-(.LPC0_133+8)
	.p2align	2
@ %bb.205:
.LCPI0_408:
	.long	.L.str.51-(.LPC0_134+8)
	.p2align	2
@ %bb.206:
.LCPI0_409:
	.long	.L.str.12-(.LPC0_135+8)
	.p2align	2
@ %bb.207:
.LCPI0_410:
	.long	.L.str.11-(.LPC0_136+8)
	.p2align	2
@ %bb.208:
.LCPI0_411:
	.long	.L.str.52-(.LPC0_137+8)
	.p2align	2
@ %bb.209:
.LCPI0_412:
	.long	.L.str.53-(.LPC0_138+8)
	.p2align	2
@ %bb.210:
.LCPI0_413:
	.long	.L.str.55-(.LPC0_139+8)
	.p2align	2
@ %bb.211:
.LCPI0_414:
	.long	.L.str.54-(.LPC0_140+8)
	.p2align	2
@ %bb.212:
.LCPI0_415:
	.long	.L.str.56-(.LPC0_141+8)
	.p2align	2
@ %bb.213:
.LCPI0_416:
	.long	.L.str.53-(.LPC0_142+8)
	.p2align	2
@ %bb.214:
.LCPI0_417:
	.long	.L.str.57-(.LPC0_143+8)
	.p2align	2
@ %bb.215:
.LCPI0_418:
	.long	.L.str.54-(.LPC0_144+8)
	.p2align	2
@ %bb.216:
.LCPI0_419:
	.long	.L.str.53-(.LPC0_145+8)
	.p2align	2
@ %bb.217:
.LCPI0_420:
	.long	.L.str.58-(.LPC0_146+8)
	.p2align	2
@ %bb.218:
.LCPI0_421:
	.long	.L.str.54-(.LPC0_147+8)
	.p2align	2
@ %bb.219:
.LCPI0_422:
	.long	.L.str.53-(.LPC0_148+8)
	.p2align	2
@ %bb.220:
.LCPI0_423:
	.long	.L.str.19-(.LPC0_149+8)
	.p2align	2
@ %bb.221:
.LCPI0_424:
	.long	.L.str.54-(.LPC0_150+8)
	.p2align	2
@ %bb.222:
.LCPI0_425:
	.long	.L.str.13-(.LPC0_151+8)
	.p2align	2
@ %bb.223:
.LCPI0_426:
	.long	.L.str.12-(.LPC0_152+8)
	.p2align	2
@ %bb.224:
.LCPI0_427:
	.long	.L.str.11-(.LPC0_153+8)
	.p2align	2
@ %bb.225:
.LCPI0_428:
	.long	.L.str.59-(.LPC0_154+8)
	.p2align	2
@ %bb.226:
.LCPI0_429:
	.long	.L.str.12-(.LPC0_155+8)
	.p2align	2
@ %bb.227:
.LCPI0_430:
	.long	.L.str.11-(.LPC0_156+8)
	.p2align	2
@ %bb.228:
.LCPI0_431:
	.long	.L.str.60-(.LPC0_157+8)
	.p2align	2
@ %bb.229:
.LCPI0_432:
	.long	.L.str.61-(.LPC0_158+8)
	.p2align	2
.LBB0_230:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_368
.LPC0_94:
	add	r3, pc, r3
.LBB0_231:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_369
	ldr	r1, .LCPI0_370
.LPC0_95:
	add	r0, pc, r0
.LPC0_96:
	add	r1, pc, r1
	bl	printf
	mov	r0, #5
	ldr	r2, [sp, #164]
	str	r0, [sp, #24]
	mov	r0, #-2147483644
	add	r3, sp, #16
	str	r0, [sp, #16]
	mov	r0, r10
	mov	r1, #1
	str	r4, [sp, #28]
	mov	r7, #1
	str	r4, [sp, #20]
	bl	epoll_ctl
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_371
	ldr	r1, .LCPI0_372
	mov	r2, r5
.LPC0_97:
	add	r0, pc, r0
.LPC0_98:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_234
@ %bb.232:
	add	r4, r6, #8
	ldr	r6, .LCPI0_373
.LPC0_99:
	add	r6, pc, r6
.LBB0_233:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_233
.LBB0_234:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #164]
	mov	r1, #4
	mov	r2, #2048
	bl	fcntl
	ldr	r5, .LCPI0_374
.LPC0_100:
	add	r5, pc, r5
.LBB0_235:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #164]
	mov	r1, r5
	mov	r2, #4096
	bl	write
	sub	r7, r7, #1
	cmp	r0, #0
	bgt	.LBB0_235
@ %bb.236:
	ldr	r0, .LCPI0_375
	rsb	r1, r7, #0
.LPC0_101:
	add	r0, pc, r0
	bl	printf
	ldr	r2, [sp, #160]
	mov	r0, #0
	add	r3, sp, #16
	str	r0, [sp, #28]
	str	r0, [sp, #24]
	mov	r1, #2
	str	r0, [sp, #20]
	str	r0, [sp, #16]
	mov	r0, r10
	bl	epoll_ctl
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_376
	ldr	r1, .LCPI0_377
	mov	r2, r5
.LPC0_102:
	add	r0, pc, r0
.LPC0_103:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_239
@ %bb.237:
	add	r4, r6, #8
	ldr	r6, .LCPI0_378
.LPC0_104:
	add	r6, pc, r6
.LBB0_238:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_238
.LBB0_239:
	mov	r0, #10
	bl	putchar
	cmp	r7, #0
	beq	.LBB0_242
@ %bb.240:
	ldr	r5, .LCPI0_379
.LPC0_105:
	add	r5, pc, r5
.LBB0_241:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #160]
	mov	r1, r5
	mov	r2, #4096
	bl	read
	adds	r7, r7, #1
	blo	.LBB0_241
.LBB0_242:
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_380
	ldr	r1, .LCPI0_381
	mov	r2, r5
.LPC0_106:
	add	r0, pc, r0
.LPC0_107:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_245
@ %bb.243:
	add	r4, r6, #8
	ldr	r6, .LCPI0_382
.LPC0_108:
	add	r6, pc, r6
.LBB0_244:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_244
.LBB0_245:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #160]
	bl	close
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_383
	ldr	r1, .LCPI0_384
	mov	r2, r5
.LPC0_109:
	add	r0, pc, r0
.LPC0_110:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_248
@ %bb.246:
	add	r4, r6, #8
	ldr	r6, .LCPI0_385
.LPC0_111:
	add	r6, pc, r6
.LBB0_247:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_247
.LBB0_248:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #164]
	bl	close
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	mov	r7, #0
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_386
	ldr	r1, .LCPI0_387
	mov	r2, r5
.LPC0_112:
	add	r0, pc, r0
.LPC0_113:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_251
@ %bb.249:
	add	r4, r6, #8
	ldr	r6, .LCPI0_388
.LPC0_114:
	add	r6, pc, r6
.LBB0_250:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_250
.LBB0_251:
	mov	r0, #10
	bl	putchar
	mov	r0, #1
	mov	r6, #1
	bl	epoll_create
	mov	r9, r0
	mov	r0, #6
	ldr	r2, [sp, #416]
	add	r3, sp, #16
	str	r0, [sp, #24]
	movw	r0, #8193
	str	r0, [sp, #16]
	mov	r0, r10
	mov	r1, #1
	str	r7, [sp, #28]
	str	r7, [sp, #20]
	bl	epoll_ctl
	mov	r0, #7
	add	r3, sp, #16
	str	r0, [sp, #24]
	mov	r0, r9
	mov	r1, #1
	mov	r2, r10
	str	r7, [sp, #28]
	str	r7, [sp, #20]
	str	r6, [sp, #16]
	bl	epoll_ctl
	ldr	r7, .LCPI0_389
	mov	r5, r0
	cmn	r0, #1
.LPC0_115:
	add	r7, pc, r7
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_253
@ %bb.252:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_390
.LPC0_116:
	add	r3, pc, r3
.LBB0_253:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_391
	ldr	r1, .LCPI0_392
.LPC0_117:
	add	r0, pc, r0
.LPC0_118:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mov	r1, #8
	add	r3, sp, #16
	str	r1, [sp, #24]
	str	r0, [sp, #28]
	mov	r1, #1
	str	r0, [sp, #20]
	mov	r0, r10
	mov	r2, r9
	str	r6, [sp, #16]
	bl	epoll_ctl
	mov	r5, r0
	cmn	r0, #1
	mov	r0, r7
	bgt	.LBB0_255
@ %bb.254:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r7, .LCPI0_393
.LPC0_119:
	add	r7, pc, r7
.LBB0_255:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_394
	mov	r3, r7
	ldr	r1, .LCPI0_395
.LPC0_120:
	add	r0, pc, r0
.LPC0_121:
	add	r1, pc, r1
	bl	printf
	add	r6, sp, #16
	mov	r0, r9
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_396
	ldr	r1, .LCPI0_397
	mov	r2, r5
.LPC0_122:
	add	r0, pc, r0
.LPC0_123:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_258
@ %bb.256:
	add	r4, r6, #8
	ldr	r6, .LCPI0_398
.LPC0_124:
	add	r6, pc, r6
.LBB0_257:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_257
.LBB0_258:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #416]
	bl	dup
	mov	r7, r0
	ldr	r0, [sp, #416]
	bl	close
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_399
	ldr	r1, .LCPI0_400
	mov	r2, r5
.LPC0_125:
	add	r0, pc, r0
.LPC0_126:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_261
@ %bb.259:
	add	r4, r6, #8
	ldr	r6, .LCPI0_401
.LPC0_127:
	add	r6, pc, r6
.LBB0_260:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_260
.LBB0_261:
	mov	r0, #10
	bl	putchar
	mov	r0, r7
	bl	close
	add	r6, sp, #16
	mov	r0, r10
	mov	r2, #8
	mov	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_402
	ldr	r1, .LCPI0_403
	mov	r2, r5
.LPC0_128:
	add	r0, pc, r0
.LPC0_129:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_264
@ %bb.262:
	add	r4, r6, #8
	ldr	r6, .LCPI0_404
.LPC0_130:
	add	r6, pc, r6
.LBB0_263:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_263
.LBB0_264:
	mov	r0, #10
	bl	putchar
	mov	r0, r10
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	epoll_wait
	ldr	r7, .LCPI0_405
	mov	r5, r0
	cmn	r0, #1
.LPC0_131:
	add	r7, pc, r7
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_266
@ %bb.265:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_406
.LPC0_132:
	add	r3, pc, r3
.LBB0_266:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_407
	ldr	r1, .LCPI0_408
.LPC0_133:
	add	r0, pc, r0
.LPC0_134:
	add	r1, pc, r1
	bl	printf
	mvn	r0, #0
	bl	epoll_create
	mov	r5, r0
	cmn	r0, #1
	mov	r0, r7
	bgt	.LBB0_268
@ %bb.267:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r7, .LCPI0_409
.LPC0_135:
	add	r7, pc, r7
.LBB0_268:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_410
	mov	r3, r7
	ldr	r1, .LCPI0_411
.LPC0_136:
	add	r0, pc, r0
.LPC0_137:
	add	r1, pc, r1
	bl	printf
	mov	r0, r9
	bl	close
	mov	r0, r10
	bl	close
	ldr	r0, [sp, #420]
	bl	close
	mov	r0, r8
	bl	close
	mov	r0, #0
	mov	r4, #0
	bl	epoll_create1
	add	r10, sp, #160
	mov	r8, r0
	mov	r0, #1
	movw	r1, #2049
	mov	r2, #0
	mov	r3, r10
	mov	r5, #1
	bl	socketpair
	movw	r0, #8197
	ldr	r2, [sp, #160]
	movt	r0, #32768
	add	r3, sp, #16
	str	r0, [sp, #16]
	mov	r0, r8
	mov	r1, #1
	str	r4, [sp, #28]
	str	r5, [sp, #24]
	str	r4, [sp, #20]
	bl	epoll_ctl
	add	r7, sp, #16
	mov	r0, r8
	mov	r2, #8
	mov	r3, #0
	mov	r1, r7
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_412
	ldr	r1, .LCPI0_413
	mov	r2, r5
.LPC0_138:
	add	r0, pc, r0
.LPC0_139:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_271
@ %bb.269:
	add	r6, r7, #8
	ldr	r7, .LCPI0_414
.LPC0_140:
	add	r7, pc, r7
.LBB0_270:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r6]
	ldr	r0, [r6, #-8]
	str	r0, [sp]
	mov	r0, r7
	bl	printf
	add	r6, r6, #16
	subs	r5, r5, #1
	bne	.LBB0_270
.LBB0_271:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #164]
	mov	r2, #5
	ldr	r1, .LCPI0_415
.LPC0_141:
	add	r1, pc, r1
	bl	write
	add	r7, sp, #16
	mov	r0, r8
	mov	r2, #8
	mov	r3, #0
	mov	r1, r7
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_416
	ldr	r1, .LCPI0_417
	mov	r2, r5
.LPC0_142:
	add	r0, pc, r0
.LPC0_143:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_274
@ %bb.272:
	add	r6, r7, #8
	ldr	r7, .LCPI0_418
.LPC0_144:
	add	r7, pc, r7
.LBB0_273:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r6]
	ldr	r0, [r6, #-8]
	str	r0, [sp]
	mov	r0, r7
	bl	printf
	add	r6, r6, #16
	subs	r5, r5, #1
	bne	.LBB0_273
.LBB0_274:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #164]
	mov	r1, #1
	bl	shutdown
	add	r7, sp, #16
	mov	r0, r8
	mov	r2, #8
	mov	r3, #0
	mov	r1, r7
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_419
	ldr	r1, .LCPI0_420
	mov	r2, r5
.LPC0_145:
	add	r0, pc, r0
.LPC0_146:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_277
@ %bb.275:
	add	r6, r7, #8
	ldr	r7, .LCPI0_421
.LPC0_147:
	add	r7, pc, r7
.LBB0_276:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r6]
	ldr	r0, [r6, #-8]
	str	r0, [sp]
	mov	r0, r7
	bl	printf
	add	r6, r6, #16
	subs	r5, r5, #1
	bne	.LBB0_276
.LBB0_277:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #164]
	bl	close
	add	r7, sp, #16
	mov	r0, r8
	mov	r2, #8
	mov	r3, #0
	mov	r1, r7
	mov	r6, #0
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_422
	ldr	r1, .LCPI0_423
	mov	r2, r5
.LPC0_148:
	add	r0, pc, r0
.LPC0_149:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_280
@ %bb.278:
	add	r4, r7, #8
	ldr	r7, .LCPI0_424
.LPC0_150:
	add	r7, pc, r7
.LBB0_279:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r7
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_279
.LBB0_280:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #160]
	bl	close
	mov	r0, r8
	bl	close
	mov	r0, #1
	mov	r1, #2048
	bl	timerfd_create
	mov	r11, r0
	mov	r0, #0
	bl	epoll_create1
	add	r1, sp, #288
	mov	r8, r0
	mov	r0, r11
	mov	r2, #8
	str	r6, [sp, #168]
	str	r6, [sp, #164]
	str	r6, [sp, #160]
	str	r6, [sp, #292]
	str	r6, [sp, #288]
	bl	read
	ldr	r7, .LCPI0_425
	mov	r5, r0
	cmn	r0, #1
.LPC0_151:
	add	r7, pc, r7
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_282
@ %bb.281:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_426
.LPC0_152:
	add	r3, pc, r3
.LBB0_282:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_427
	ldr	r1, .LCPI0_428
.LPC0_153:
	add	r0, pc, r0
.LPC0_154:
	add	r1, pc, r1
	bl	printf
	movw	r0, #50048
	movw	r9, #11520
	movt	r0, #457
	movt	r9, #305
	str	r0, [sp, #172]
	mov	r0, r11
	mov	r1, #0
	mov	r2, r10
	mov	r3, #0
	str	r9, [sp, #164]
	mov	r4, #0
	bl	timerfd_settime
	mov	r5, r0
	cmn	r0, #1
	mov	r0, r7
	bgt	.LBB0_284
@ %bb.283:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r7, .LCPI0_429
.LPC0_155:
	add	r7, pc, r7
.LBB0_284:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_430
	mov	r3, r7
	ldr	r1, .LCPI0_431
.LPC0_156:
	add	r0, pc, r0
.LPC0_157:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #416
	mov	r0, r11
	bl	timerfd_gettime
	ldr	r0, [sp, #428]
	mov	r1, #0
	ldr	r2, [sp, #420]
	cmp	r0, #0
	ldr	r0, .LCPI0_432
	movwgt	r1, #1
.LPC0_158:
	add	r0, pc, r0
	bl	printf
	mov	r0, #9
	add	r3, sp, #16
	str	r0, [sp, #24]
	mov	r0, #1
	str	r0, [sp, #16]
	mov	r0, r8
	mov	r1, #1
	mov	r2, r11
	str	r4, [sp, #28]
	str	r4, [sp, #20]
	bl	epoll_ctl
	add	r7, sp, #16
	mov	r0, r8
	mov	r2, #8
	mov	r3, #0
	mov	r1, r7
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_159
	ldr	r1, .LCPI0_160
	mov	r2, r5
.LPC0_159:
	add	r0, pc, r0
.LPC0_160:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_287
@ %bb.285:
	add	r4, r7, #8
	ldr	r7, .LCPI0_161
.LPC0_161:
	add	r7, pc, r7
.LBB0_286:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r7
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_286
.LBB0_287:
	mov	r0, #10
	bl	putchar
	add	r7, sp, #16
	mov	r0, r8
	mov	r2, #8
	mvn	r3, #0
	mov	r1, r7
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_162
	ldr	r1, .LCPI0_163
	mov	r2, r5
.LPC0_162:
	add	r0, pc, r0
.LPC0_163:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_290
@ %bb.288:
	add	r4, r7, #8
	ldr	r7, .LCPI0_164
.LPC0_164:
	add	r7, pc, r7
.LBB0_289:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r7
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_289
.LBB0_290:
	mov	r0, #10
	add	r10, r10, #8
	bl	putchar
	add	r5, sp, #288
	mov	r0, r11
	mov	r2, #8
	mov	r1, r5
	bl	read
	mov	r1, r0
	ldr	r0, .LCPI0_165
.LPC0_165:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #288]
	ldr	r1, [sp, #292]
	orrs	r1, r0, r1
	ldr	r0, .LCPI0_166
	movwne	r1, #1
.LPC0_166:
	add	r0, pc, r0
	bl	printf
	movw	r0, #4464
	movt	r0, #1
	bl	usleep
	mov	r0, r11
	mov	r1, r5
	mov	r2, #8
	bl	read
	ldr	r0, [sp, #288]
	mov	r4, #0
	ldr	r1, [sp, #292]
	rsbs	r0, r0, #2
	rscs	r0, r1, #0
	mov	r1, #0
	ldr	r0, .LCPI0_167
	movwlo	r1, #1
.LPC0_167:
	add	r0, pc, r0
	bl	printf
	add	r2, sp, #160
	add	r3, sp, #416
	mov	r0, r11
	mov	r1, #0
	str	r4, [sp, #160]
	str	r4, [sp, #164]
	str	r4, [sp, #168]
	str	r4, [sp, #172]
	bl	timerfd_settime
	ldr	r1, [sp, #420]
	ldr	r0, .LCPI0_168
.LPC0_168:
	add	r0, pc, r0
	bl	printf
	add	r6, sp, #16
	mov	r0, r8
	mov	r2, #8
	mov	r3, #30
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_169
	ldr	r1, .LCPI0_170
	mov	r2, r5
.LPC0_169:
	add	r0, pc, r0
.LPC0_170:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_293
@ %bb.291:
	add	r4, r6, #8
	ldr	r6, .LCPI0_171
.LPC0_171:
	add	r6, pc, r6
.LBB0_292:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_292
.LBB0_293:
	mov	r0, #10
	bl	putchar
	mov	r0, r11
	mov	r1, #4
	mov	r2, #0
	mov	r4, #0
	bl	fcntl
	add	r1, sp, #352
	mov	r0, #1
	bl	clock_gettime
	ldr	r1, [sp, #356]
	ldr	r0, [sp, #352]
	add	r2, r1, r9
	strd	r0, r1, [r10]
	str	r2, [sp, #172]
	movw	r2, #40192
	movt	r2, #14953
	cmp	r1, r2
	blt	.LBB0_295
@ %bb.294:
	movw	r2, #25344
	add	r0, r0, #1
	movt	r2, #50582
	add	r1, r1, r2
	str	r1, [sp, #172]
	str	r0, [sp, #168]
.LBB0_295:
	add	r7, sp, #160
	mov	r0, r11
	mov	r1, #1
	mov	r3, #0
	mov	r2, r7
	bl	timerfd_settime
	add	r5, sp, #288
	mov	r0, r11
	mov	r2, #8
	str	r4, [sp, #292]
	mov	r1, r5
	str	r4, [sp, #288]
	bl	read
	mov	r1, r0
	ldr	r0, .LCPI0_172
.LPC0_172:
	add	r0, pc, r0
	bl	printf
	ldr	r2, [sp, #288]
	ldr	r3, [sp, #292]
	ldr	r0, .LCPI0_173
.LPC0_173:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	mov	r1, #0
	bl	timerfd_create
	add	r1, sp, #352
	mov	r6, r0
	mov	r0, #0
	bl	clock_gettime
	ldr	r1, [sp, #356]
	mov	r2, r7
	ldr	r0, [sp, #352]
	mov	r3, #0
	strd	r0, r1, [r10]
	mov	r0, r6
	mov	r1, #1
	bl	timerfd_settime
	mov	r0, r6
	mov	r1, r5
	mov	r2, #8
	bl	read
	mov	r1, r0
	ldr	r0, .LCPI0_174
.LPC0_174:
	add	r0, pc, r0
	bl	printf
	mov	r0, #3
	mov	r1, #0
	bl	timerfd_create
	ldr	r7, .LCPI0_175
	mov	r5, r0
	cmn	r0, #1
.LPC0_175:
	add	r7, pc, r7
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_297
@ %bb.296:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_176
.LPC0_176:
	add	r3, pc, r3
.LBB0_297:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_177
	ldr	r1, .LCPI0_178
.LPC0_177:
	add	r0, pc, r0
.LPC0_178:
	add	r1, pc, r1
	bl	printf
	movw	r0, #51712
	add	r2, sp, #160
	movt	r0, #15258
	mov	r1, #0
	str	r0, [sp, #172]
	mov	r0, r6
	mov	r3, #0
	bl	timerfd_settime
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_299
@ %bb.298:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_179
.LPC0_179:
	add	r3, pc, r3
.LBB0_299:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_180
	ldr	r1, .LCPI0_181
.LPC0_180:
	add	r0, pc, r0
.LPC0_181:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #416
	mov	r0, r8
	bl	timerfd_gettime
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_301
@ %bb.300:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_182
.LPC0_182:
	add	r3, pc, r3
.LBB0_301:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_183
	ldr	r1, .LCPI0_184
.LPC0_183:
	add	r0, pc, r0
.LPC0_184:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #288
	mov	r0, r6
	mov	r2, #8
	bl	write
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_303
@ %bb.302:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r3, .LCPI0_185
.LPC0_185:
	add	r3, pc, r3
.LBB0_303:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_186
	ldr	r1, .LCPI0_187
.LPC0_186:
	add	r0, pc, r0
.LPC0_187:
	add	r1, pc, r1
	bl	printf
	movw	r0, #16960
	add	r1, sp, #16
	movt	r0, #15
	add	r3, sp, #408
	mov	r4, #0
	str	r0, [sp, #412]
	mov	r0, r8
	mov	r2, #1
	str	r4, [sp, #408]
	mov	r9, #1
	str	r4, [sp]
	bl	epoll_pwait2
	mov	r5, r0
	cmn	r0, #1
	mov	r0, r7
	bgt	.LBB0_305
@ %bb.304:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	ldr	r7, .LCPI0_188
.LPC0_188:
	add	r7, pc, r7
.LBB0_305:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_189
	mov	r3, r7
	ldr	r1, .LCPI0_190
.LPC0_189:
	add	r0, pc, r0
.LPC0_190:
	add	r1, pc, r1
	bl	printf
	mov	r0, r6
	bl	close
	mov	r0, r11
	bl	close
	mov	r0, r8
	bl	close
	mov	r0, #0
	mov	r1, #0
	bl	eventfd
	ldr	r1, .LCPI0_191
.LPC0_191:
	add	r1, pc, r1
	str	r0, [r1]
	mov	r0, #0
	bl	epoll_create1
	ldr	r2, .LCPI0_192
	mov	r7, r0
	mov	r0, #10
	add	r3, sp, #16
	mov	r1, #1
.LPC0_192:
	ldr	r2, [pc, r2]
	str	r0, [sp, #24]
	mov	r0, r7
	str	r4, [sp, #28]
	str	r4, [sp, #20]
	str	r9, [sp, #16]
	bl	epoll_ctl
	ldr	r2, .LCPI0_193
	add	r0, sp, #288
	mov	r1, #0
	mov	r3, #0
.LPC0_193:
	add	r2, pc, r2
	bl	pthread_create
	add	r6, sp, #16
	mov	r0, r7
	mov	r2, #8
	mvn	r3, #0
	mov	r1, r6
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_194
	ldr	r1, .LCPI0_195
	mov	r2, r5
.LPC0_194:
	add	r0, pc, r0
.LPC0_195:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_308
@ %bb.306:
	add	r4, r6, #8
	ldr	r6, .LCPI0_196
.LPC0_196:
	add	r6, pc, r6
.LBB0_307:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_307
.LBB0_308:
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #288]
	mov	r1, #0
	bl	pthread_join
	ldr	r0, .LCPI0_197
	add	r1, sp, #416
.LPC0_197:
	ldr	r0, [pc, r0]
	bl	eventfd_read
	ldr	r0, .LCPI0_198
.LPC0_198:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_350
@ %bb.309:
	add	r9, sp, #16
	mov	r0, r7
	mov	r2, #8
	mvn	r3, #0
	mov	r1, r9
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_199
	ldr	r1, .LCPI0_200
	mov	r2, r5
.LPC0_199:
	add	r0, pc, r0
.LPC0_200:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_312
@ %bb.310:
	ldr	r6, .LCPI0_201
	add	r4, r9, #8
.LPC0_201:
	add	r6, pc, r6
.LBB0_311:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_311
.LBB0_312:
	mov	r0, #10
	bl	putchar
	mov	r0, #0
	bl	wait
	ldr	r0, .LCPI0_202
	add	r1, sp, #416
.LPC0_202:
	ldr	r0, [pc, r0]
	bl	eventfd_read
	ldr	r2, [sp, #416]
	ldr	r3, [sp, #420]
	ldr	r0, .LCPI0_203
.LPC0_203:
	add	r0, pc, r0
	bl	printf
	add	r0, r9, #4
	mov	r1, #0
	mov	r2, #136
	bl	memset
	ldr	r0, .LCPI0_204
	mov	r1, r9
	mov	r2, #0
.LPC0_204:
	add	r0, pc, r0
	str	r0, [sp, #16]
	mov	r0, #14
	bl	sigaction
	movw	r0, #10000
	mov	r1, #0
	bl	ualarm
	add	r4, sp, #160
	mov	r0, r7
	mov	r2, #8
	mvn	r3, #0
	mov	r1, r4
	bl	epoll_wait
	mov	r5, r0
	ldr	r0, .LCPI0_205
	ldr	r1, .LCPI0_206
	mov	r2, r5
.LPC0_205:
	add	r0, pc, r0
.LPC0_206:
	add	r1, pc, r1
	bl	printf
	cmp	r5, #1
	blt	.LBB0_315
@ %bb.313:
	ldr	r6, .LCPI0_207
	add	r4, r4, #8
.LPC0_207:
	add	r6, pc, r6
.LBB0_314:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4]
	ldr	r0, [r4, #-8]
	str	r0, [sp]
	mov	r0, r6
	bl	printf
	add	r4, r4, #16
	subs	r5, r5, #1
	bne	.LBB0_314
.LBB0_315:
	mov	r0, #10
	bl	putchar
	ldr	r5, .LCPI0_208
.LPC0_208:
	ldr	r5, [pc, r5]
	bl	__errno_location
	mov	r10, r0
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_209
	mov	r1, r5
.LPC0_209:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_210
.LPC0_210:
	ldr	r0, [pc, r0]
	bl	close
	mov	r0, r7
	bl	close
	add	r0, sp, #416
	mov	r1, #0
	mov	r2, #64
	bl	memset
	ldr	r0, .LCPI0_211
	mov	r1, #3
.LPC0_211:
	add	r0, pc, r0
	bl	memfd_create
	mov	r4, r0
	ldr	r0, .LCPI0_212
	mov	r1, #0
.LPC0_212:
	add	r0, pc, r0
	bl	memfd_create
	mov	r11, r0
	add	r0, sp, #408
	bl	pipe
	ldr	r1, .LCPI0_213
	mov	r0, r4
	mov	r2, #16
.LPC0_213:
	add	r1, pc, r1
	bl	write
	mov	r0, #4
	add	r2, sp, #404
	str	r0, [sp, #404]
	mov	r0, r11
	mov	r1, r4
	mov	r3, #6
	bl	sendfile
	ldr	r7, .LCPI0_214
	mov	r6, r0
	cmn	r0, #1
.LPC0_214:
	add	r7, pc, r7
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_317
@ %bb.316:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_215
.LPC0_215:
	add	r3, pc, r3
.LBB0_317:
	str	r0, [sp]
	mov	r2, r6
	ldr	r0, .LCPI0_216
	ldr	r1, .LCPI0_217
.LPC0_216:
	add	r0, pc, r0
.LPC0_217:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mov	r1, #0
	mov	r2, #1
	ldr	r5, [sp, #404]
	bl	lseek
	mov	r2, r0
	ldr	r0, .LCPI0_218
	mov	r1, r5
.LPC0_218:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	mov	r1, #12
	mov	r2, #0
	bl	lseek
	ldr	r0, [sp, #412]
	mov	r1, r4
	mov	r2, #0
	mov	r3, #100
	bl	sendfile
	mov	r6, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_319
@ %bb.318:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_219
.LPC0_219:
	add	r3, pc, r3
.LBB0_319:
	str	r0, [sp]
	mov	r2, r6
	ldr	r0, .LCPI0_220
	ldr	r1, .LCPI0_221
.LPC0_220:
	add	r0, pc, r0
.LPC0_221:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mov	r1, #0
	mov	r2, #1
	bl	lseek
	mov	r1, r0
	ldr	r0, .LCPI0_222
.LPC0_222:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #408]
	mov	r0, r11
	mov	r2, #0
	mov	r3, #4
	bl	sendfile
	mov	r6, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_321
@ %bb.320:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_223
.LPC0_223:
	add	r3, pc, r3
.LBB0_321:
	str	r0, [sp]
	mov	r2, r6
	ldr	r0, .LCPI0_224
	ldr	r1, .LCPI0_225
.LPC0_224:
	add	r0, pc, r0
.LPC0_225:
	add	r1, pc, r1
	bl	printf
	add	r0, sp, #396
	bl	pipe
	ldr	r0, [sp, #408]
	mov	r2, #100
	ldr	r1, [sp, #400]
	mov	r3, #0
	mov	r8, #100
	mov	r5, #0
	bl	tee
	mov	r6, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_323
@ %bb.322:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_226
.LPC0_226:
	add	r3, pc, r3
.LBB0_323:
	str	r0, [sp]
	mov	r2, r6
	ldr	r0, .LCPI0_227
	ldr	r1, .LCPI0_228
.LPC0_227:
	add	r0, pc, r0
.LPC0_228:
	add	r1, pc, r1
	bl	printf
	mov	r0, #1
	add	r3, sp, #384
	str	r0, [sp, #384]
	mov	r1, #0
	ldr	r0, [sp, #408]
	mov	r2, r11
	str	r8, [sp]
	str	r5, [sp, #388]
	str	r5, [sp, #4]
	bl	splice
	mov	r6, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_325
@ %bb.324:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_229
.LPC0_229:
	add	r3, pc, r3
.LBB0_325:
	str	r0, [sp]
	mov	r2, r6
	ldr	r0, .LCPI0_230
	ldr	r1, .LCPI0_231
.LPC0_230:
	add	r0, pc, r0
.LPC0_231:
	add	r1, pc, r1
	bl	printf
	mov	r8, #10
	mov	r5, #0
	mov	r0, r4
	mov	r1, #0
	mov	r2, r11
	mov	r3, #0
	str	r8, [sp]
	str	r5, [sp, #4]
	bl	splice
	mov	r6, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_327
@ %bb.326:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_232
.LPC0_232:
	add	r3, pc, r3
.LBB0_327:
	str	r0, [sp]
	mov	r2, r6
	ldr	r0, .LCPI0_233
	ldr	r1, .LCPI0_234
.LPC0_233:
	add	r0, pc, r0
.LPC0_234:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #396]
	add	r1, sp, #384
	mov	r2, r11
	mov	r3, #0
	str	r8, [sp]
	str	r5, [sp, #4]
	bl	splice
	mov	r6, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_329
@ %bb.328:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_235
.LPC0_235:
	add	r3, pc, r3
.LBB0_329:
	str	r0, [sp]
	mov	r2, r6
	ldr	r0, .LCPI0_236
	ldr	r1, .LCPI0_237
.LPC0_236:
	add	r0, pc, r0
.LPC0_237:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #408]
	mov	r2, #10
	mov	r1, #2
	str	r2, [sp]
	str	r1, [sp, #4]
	mov	r1, #0
	mov	r2, r11
	mov	r3, #0
	mov	r5, #0
	bl	splice
	mov	r6, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_331
@ %bb.330:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_238
.LPC0_238:
	add	r3, pc, r3
.LBB0_331:
	str	r0, [sp]
	mov	r2, r6
	ldr	r0, .LCPI0_239
	ldr	r1, .LCPI0_240
.LPC0_239:
	add	r0, pc, r0
.LPC0_240:
	add	r1, pc, r1
	bl	printf
	add	r6, sp, #416
	mov	r0, r11
	mov	r2, #63
	mov	r3, #0
	mov	r1, r6
	bl	pread
	mov	r1, r0
	ldr	r0, .LCPI0_241
.LPC0_241:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_242
	mov	r1, r6
.LPC0_242:
	add	r0, pc, r0
	bl	printf
	mov	r0, #6
	add	r1, sp, #376
	add	r3, sp, #368
	str	r0, [sp, #368]
	mov	r8, #3
	mov	r0, r4
	mov	r2, r11
	str	r8, [sp]
	str	r5, [sp, #380]
	str	r5, [sp, #376]
	str	r5, [sp, #372]
	str	r5, [sp, #4]
	bl	copy_file_range
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_333
@ %bb.332:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_243
.LPC0_243:
	add	r3, pc, r3
.LBB0_333:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_244
	ldr	r1, .LCPI0_245
.LPC0_244:
	add	r0, pc, r0
.LPC0_245:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #376]
	ldr	r2, [sp, #368]
	ldr	r0, .LCPI0_246
.LPC0_246:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	mov	r1, #0
	mov	r2, #64
	bl	memset
	mov	r0, r11
	mov	r1, r6
	mov	r2, #63
	mov	r3, #0
	bl	pread
	mov	r0, r6
	bl	puts
	orr	r0, r6, #4
	str	r0, [sp, #360]
	mov	r0, #2
	add	r1, sp, #352
	str	r0, [sp, #356]
	mov	r2, #2
	ldr	r0, [sp, #412]
	mov	r3, #0
	str	r8, [sp, #364]
	str	r6, [sp, #352]
	bl	vmsplice
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_335
@ %bb.334:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_247
.LPC0_247:
	add	r3, pc, r3
.LBB0_335:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_248
	ldr	r1, .LCPI0_249
.LPC0_248:
	add	r0, pc, r0
.LPC0_249:
	add	r1, pc, r1
	bl	printf
	add	r5, sp, #288
	mov	r1, #0
	mov	r2, #64
	mov	r0, r5
	bl	memset
	ldr	r0, [sp, #408]
	mov	r1, r5
	mov	r2, #63
	bl	read
	mov	r0, r5
	bl	puts
	mov	r0, r4
	movw	r1, #1034
	bl	fcntl
	add	r6, sp, #160
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_337
@ %bb.336:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_250
.LPC0_250:
	add	r3, pc, r3
.LBB0_337:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_251
	ldr	r1, .LCPI0_252
.LPC0_251:
	add	r0, pc, r0
.LPC0_252:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	movw	r1, #1033
	mov	r2, #6
	bl	fcntl
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_339
@ %bb.338:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_253
.LPC0_253:
	add	r3, pc, r3
.LBB0_339:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_254
	ldr	r1, .LCPI0_255
.LPC0_254:
	add	r0, pc, r0
.LPC0_255:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mov	r1, #100
	bl	ftruncate
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_341
@ %bb.340:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_256
.LPC0_256:
	add	r3, pc, r3
.LBB0_341:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_257
	ldr	r1, .LCPI0_258
.LPC0_257:
	add	r0, pc, r0
.LPC0_258:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	mov	r1, #1
	bl	ftruncate
	mov	r5, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_343
@ %bb.342:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_259
.LPC0_259:
	add	r3, pc, r3
.LBB0_343:
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .LCPI0_260
	ldr	r1, .LCPI0_261
.LPC0_260:
	add	r0, pc, r0
.LPC0_261:
	add	r1, pc, r1
	bl	printf
	ldr	r1, .LCPI0_262
	mov	r0, r4
	mov	r2, #1
	mov	r3, #0
.LPC0_262:
	add	r1, pc, r1
	bl	pwrite
	mov	r4, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_345
@ %bb.344:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_263
.LPC0_263:
	add	r3, pc, r3
.LBB0_345:
	str	r0, [sp]
	mov	r2, r4
	ldr	r0, .LCPI0_264
	ldr	r1, .LCPI0_265
.LPC0_264:
	add	r0, pc, r0
.LPC0_265:
	add	r1, pc, r1
	bl	printf
	mov	r0, r11
	movw	r1, #1033
	mov	r2, #8
	bl	fcntl
	mov	r4, r0
	cmn	r0, #1
	mov	r3, r7
	mov	r0, r7
	bgt	.LBB0_347
@ %bb.346:
	ldr	r0, [r10]
	bl	strerror
	ldr	r3, .LCPI0_266
.LPC0_266:
	add	r3, pc, r3
.LBB0_347:
	str	r0, [sp]
	mov	r2, r4
	ldr	r0, .LCPI0_267
	ldr	r1, .LCPI0_268
.LPC0_267:
	add	r0, pc, r0
.LPC0_268:
	add	r1, pc, r1
	bl	printf
	mov	r0, r9
	mov	r1, #0
	mov	r2, #128
	mov	r4, #0
	bl	memset
	mov	r0, r6
	mov	r1, #0
	mov	r2, #128
	bl	memset
	ldr	r0, [sp, #396]
	mov	r5, #1
	str	r4, [sp]
	asr	r1, r0, #31
	add	r1, r0, r1, lsr #27
	and	r0, r0, #31
	asr	r1, r1, #5
	ldr	r2, [r9, r1, lsl #2]
	orr	r0, r2, r5, lsl r0
	str	r0, [r9, r1, lsl #2]
	ldr	r1, [sp, #412]
	ldr	r0, [sp, #408]
	asr	r2, r1, #31
	add	r2, r1, r2, lsr #27
	and	r1, r1, #31
	asr	r2, r2, #5
	ldr	r3, [r6, r2, lsl #2]
	orr	r1, r3, r5, lsl r1
	str	r1, [r6, r2, lsl #2]
	asr	r1, r0, #31
	add	r1, r0, r1, lsr #27
	and	r0, r0, #31
	mov	r3, #0
	asr	r1, r1, #5
	ldr	r2, [r9, r1, lsl #2]
	orr	r0, r2, r5, lsl r0
	str	r0, [r9, r1, lsl #2]
	mov	r0, #64
	mov	r1, r9
	mov	r2, r6
	bl	select
	mov	r4, r0
	cmn	r0, #1
	mov	r0, r7
	bgt	.LBB0_349
@ %bb.348:
	ldr	r0, [r10]
	bl	strerror
	ldr	r7, .LCPI0_269
.LPC0_269:
	add	r7, pc, r7
.LBB0_349:
	str	r0, [sp]
	mov	r2, r4
	ldr	r0, .LCPI0_270
	mov	r3, r7
	ldr	r1, .LCPI0_271
.LPC0_270:
	add	r0, pc, r0
.LPC0_271:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #396]
	ldr	r3, [sp, #412]
	asr	r1, r0, #31
	add	r1, r0, r1, lsr #27
	and	r0, r0, #31
	asr	r1, r1, #5
	ldr	r1, [r9, r1, lsl #2]
	and	r1, r5, r1, lsr r0
	ldr	r0, [sp, #408]
	asr	r2, r0, #31
	add	r2, r0, r2, lsr #27
	and	r0, r0, #31
	asr	r2, r2, #5
	ldr	r2, [r9, r2, lsl #2]
	and	r2, r5, r2, lsr r0
	asr	r0, r3, #31
	add	r0, r3, r0, lsr #27
	and	r3, r3, #31
	asr	r0, r0, #5
	ldr	r0, [r6, r0, lsl #2]
	and	r3, r5, r0, lsr r3
	ldr	r0, .LCPI0_272
.LPC0_272:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #484
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_350:
	ldr	r0, .LCPI0_273
	mov	r2, #11
	mov	r3, #0
.LPC0_273:
	ldr	r0, [pc, r0]
	bl	eventfd_write
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.351:
.LCPI0_159:
	.long	.L.str.53-(.LPC0_159+8)
.LCPI0_160:
	.long	.L.str.62-(.LPC0_160+8)
.LCPI0_161:
	.long	.L.str.54-(.LPC0_161+8)
.LCPI0_162:
	.long	.L.str.53-(.LPC0_162+8)
.LCPI0_163:
	.long	.L.str.63-(.LPC0_163+8)
.LCPI0_164:
	.long	.L.str.54-(.LPC0_164+8)
.LCPI0_165:
	.long	.L.str.64-(.LPC0_165+8)
.LCPI0_166:
	.long	.L.str.65-(.LPC0_166+8)
.LCPI0_167:
	.long	.L.str.66-(.LPC0_167+8)
.LCPI0_168:
	.long	.L.str.67-(.LPC0_168+8)
.LCPI0_169:
	.long	.L.str.53-(.LPC0_169+8)
.LCPI0_170:
	.long	.L.str.68-(.LPC0_170+8)
.LCPI0_171:
	.long	.L.str.54-(.LPC0_171+8)
.LCPI0_172:
	.long	.L.str.69-(.LPC0_172+8)
.LCPI0_173:
	.long	.L.str.70-(.LPC0_173+8)
.LCPI0_174:
	.long	.L.str.71-(.LPC0_174+8)
.LCPI0_175:
	.long	.L.str.13-(.LPC0_175+8)
.LCPI0_176:
	.long	.L.str.12-(.LPC0_176+8)
.LCPI0_177:
	.long	.L.str.11-(.LPC0_177+8)
.LCPI0_178:
	.long	.L.str.72-(.LPC0_178+8)
.LCPI0_179:
	.long	.L.str.12-(.LPC0_179+8)
.LCPI0_180:
	.long	.L.str.11-(.LPC0_180+8)
.LCPI0_181:
	.long	.L.str.73-(.LPC0_181+8)
.LCPI0_182:
	.long	.L.str.12-(.LPC0_182+8)
.LCPI0_183:
	.long	.L.str.11-(.LPC0_183+8)
.LCPI0_184:
	.long	.L.str.74-(.LPC0_184+8)
.LCPI0_185:
	.long	.L.str.12-(.LPC0_185+8)
.LCPI0_186:
	.long	.L.str.11-(.LPC0_186+8)
.LCPI0_187:
	.long	.L.str.75-(.LPC0_187+8)
.LCPI0_188:
	.long	.L.str.12-(.LPC0_188+8)
.LCPI0_189:
	.long	.L.str.11-(.LPC0_189+8)
.LCPI0_190:
	.long	.L.str.76-(.LPC0_190+8)
.LCPI0_191:
	.long	_ZL4wake-(.LPC0_191+8)
.LCPI0_192:
	.long	_ZL4wake-(.LPC0_192+8)
.LCPI0_193:
	.long	_ZL5otherPv-(.LPC0_193+8)
.LCPI0_194:
	.long	.L.str.53-(.LPC0_194+8)
.LCPI0_195:
	.long	.L.str.77-(.LPC0_195+8)
.LCPI0_196:
	.long	.L.str.54-(.LPC0_196+8)
.LCPI0_197:
	.long	_ZL4wake-(.LPC0_197+8)
.LCPI0_198:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC0_198+8)-.Ltmp0)
.LCPI0_199:
	.long	.L.str.53-(.LPC0_199+8)
.LCPI0_200:
	.long	.L.str.78-(.LPC0_200+8)
.LCPI0_201:
	.long	.L.str.54-(.LPC0_201+8)
.LCPI0_202:
	.long	_ZL4wake-(.LPC0_202+8)
.LCPI0_203:
	.long	.L.str.79-(.LPC0_203+8)
.LCPI0_204:
	.long	_ZL7handleri-(.LPC0_204+8)
.LCPI0_205:
	.long	.L.str.53-(.LPC0_205+8)
.LCPI0_206:
	.long	.L.str.80-(.LPC0_206+8)
.LCPI0_207:
	.long	.L.str.54-(.LPC0_207+8)
.LCPI0_208:
	.long	_ZL6caught-(.LPC0_208+8)
.LCPI0_209:
	.long	.L.str.81-(.LPC0_209+8)
.LCPI0_210:
	.long	_ZL4wake-(.LPC0_210+8)
.LCPI0_211:
	.long	.L.str.82-(.LPC0_211+8)
.LCPI0_212:
	.long	.L.str.83-(.LPC0_212+8)
.LCPI0_213:
	.long	.L.str.84-(.LPC0_213+8)
.LCPI0_214:
	.long	.L.str.13-(.LPC0_214+8)
.LCPI0_215:
	.long	.L.str.12-(.LPC0_215+8)
.LCPI0_216:
	.long	.L.str.11-(.LPC0_216+8)
.LCPI0_217:
	.long	.L.str.85-(.LPC0_217+8)
.LCPI0_218:
	.long	.L.str.86-(.LPC0_218+8)
.LCPI0_219:
	.long	.L.str.12-(.LPC0_219+8)
.LCPI0_220:
	.long	.L.str.11-(.LPC0_220+8)
.LCPI0_221:
	.long	.L.str.87-(.LPC0_221+8)
.LCPI0_222:
	.long	.L.str.88-(.LPC0_222+8)
.LCPI0_223:
	.long	.L.str.12-(.LPC0_223+8)
.LCPI0_224:
	.long	.L.str.11-(.LPC0_224+8)
.LCPI0_225:
	.long	.L.str.89-(.LPC0_225+8)
.LCPI0_226:
	.long	.L.str.12-(.LPC0_226+8)
.LCPI0_227:
	.long	.L.str.11-(.LPC0_227+8)
.LCPI0_228:
	.long	.L.str.90-(.LPC0_228+8)
.LCPI0_229:
	.long	.L.str.12-(.LPC0_229+8)
.LCPI0_230:
	.long	.L.str.11-(.LPC0_230+8)
.LCPI0_231:
	.long	.L.str.91-(.LPC0_231+8)
.LCPI0_232:
	.long	.L.str.12-(.LPC0_232+8)
.LCPI0_233:
	.long	.L.str.11-(.LPC0_233+8)
.LCPI0_234:
	.long	.L.str.92-(.LPC0_234+8)
.LCPI0_235:
	.long	.L.str.12-(.LPC0_235+8)
.LCPI0_236:
	.long	.L.str.11-(.LPC0_236+8)
.LCPI0_237:
	.long	.L.str.93-(.LPC0_237+8)
.LCPI0_238:
	.long	.L.str.12-(.LPC0_238+8)
.LCPI0_239:
	.long	.L.str.11-(.LPC0_239+8)
.LCPI0_240:
	.long	.L.str.94-(.LPC0_240+8)
.LCPI0_241:
	.long	.L.str.64-(.LPC0_241+8)
.LCPI0_242:
	.long	.L.str.95-(.LPC0_242+8)
.LCPI0_243:
	.long	.L.str.12-(.LPC0_243+8)
.LCPI0_244:
	.long	.L.str.11-(.LPC0_244+8)
.LCPI0_245:
	.long	.L.str.96-(.LPC0_245+8)
.LCPI0_246:
	.long	.L.str.97-(.LPC0_246+8)
.LCPI0_247:
	.long	.L.str.12-(.LPC0_247+8)
.LCPI0_248:
	.long	.L.str.11-(.LPC0_248+8)
.LCPI0_249:
	.long	.L.str.98-(.LPC0_249+8)
.LCPI0_250:
	.long	.L.str.12-(.LPC0_250+8)
.LCPI0_251:
	.long	.L.str.11-(.LPC0_251+8)
.LCPI0_252:
	.long	.L.str.99-(.LPC0_252+8)
.LCPI0_253:
	.long	.L.str.12-(.LPC0_253+8)
.LCPI0_254:
	.long	.L.str.11-(.LPC0_254+8)
.LCPI0_255:
	.long	.L.str.100-(.LPC0_255+8)
.LCPI0_256:
	.long	.L.str.12-(.LPC0_256+8)
.LCPI0_257:
	.long	.L.str.11-(.LPC0_257+8)
.LCPI0_258:
	.long	.L.str.101-(.LPC0_258+8)
.LCPI0_259:
	.long	.L.str.12-(.LPC0_259+8)
.LCPI0_260:
	.long	.L.str.11-(.LPC0_260+8)
.LCPI0_261:
	.long	.L.str.102-(.LPC0_261+8)
.LCPI0_262:
	.long	.L.str.104-(.LPC0_262+8)
.LCPI0_263:
	.long	.L.str.12-(.LPC0_263+8)
.LCPI0_264:
	.long	.L.str.11-(.LPC0_264+8)
.LCPI0_265:
	.long	.L.str.103-(.LPC0_265+8)
.LCPI0_266:
	.long	.L.str.12-(.LPC0_266+8)
.LCPI0_267:
	.long	.L.str.11-(.LPC0_267+8)
.LCPI0_268:
	.long	.L.str.105-(.LPC0_268+8)
.LCPI0_269:
	.long	.L.str.12-(.LPC0_269+8)
.LCPI0_270:
	.long	.L.str.11-(.LPC0_270+8)
.LCPI0_271:
	.long	.L.str.106-(.LPC0_271+8)
.LCPI0_272:
	.long	.L.str.107-(.LPC0_272+8)
.LCPI0_273:
	.long	_ZL4wake-(.LPC0_273+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5otherPv
	.type	_ZL5otherPv,%function
	.code	32                              @ @_ZL5otherPv
_ZL5otherPv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	movw	r0, #10000
	bl	usleep
	ldr	r0, .LCPI1_0
	mov	r2, #7
	mov	r3, #0
.LPC1_0:
	ldr	r0, [pc, r0]
	bl	eventfd_write
	mov	r0, #0
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	_ZL4wake-(.LPC1_0+8)
.Lfunc_end1:
	.size	_ZL5otherPv, .Lfunc_end1-_ZL5otherPv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7handleri
	.type	_ZL7handleri,%function
	.code	32                              @ @_ZL7handleri
_ZL7handleri:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI2_0
.LPC2_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI2_1
	add	r0, r0, #1
.LPC2_1:
	add	r1, pc, r1
	str	r0, [r1]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	_ZL6caught-(.LPC2_0+8)
.LCPI2_1:
	.long	_ZL6caught-(.LPC2_1+8)
.Lfunc_end2:
	.size	_ZL7handleri, .Lfunc_end2-_ZL7handleri
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"read"
	.size	.L.str, 5

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"value %llu\n"
	.size	.L.str.1, 12

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"empty"
	.size	.L.str.2, 6

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"sum %llx\n"
	.size	.L.str.3, 10

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"most"
	.size	.L.str.4, 5

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"one more"
	.size	.L.str.5, 9

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"invalid"
	.size	.L.str.6, 8

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"short"
	.size	.L.str.7, 6

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"cloexec %d\n"
	.size	.L.str.8, 12

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"semaphore %d %llu\n"
	.size	.L.str.9, 19

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"bad flags"
	.size	.L.str.10, 10

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%s: %ld%s%s\n"
	.size	.L.str.11, 13

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	" "
	.size	.L.str.12, 2

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.zero	1
	.size	.L.str.13, 1

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"add"
	.size	.L.str.14, 4

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"again"
	.size	.L.str.15, 6

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"second"
	.size	.L.str.16, 7

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"not there"
	.size	.L.str.17, 10

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"itself"
	.size	.L.str.18, 7

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"closed"
	.size	.L.str.19, 7

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"file"
	.size	.L.str.20, 5

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"a file"
	.size	.L.str.21, 7

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"not a poll"
	.size	.L.str.22, 11

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"nothing"
	.size	.L.str.23, 8

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"b"
	.size	.L.str.24, 2

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"a"
	.size	.L.str.25, 2

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"both in order"
	.size	.L.str.26, 14

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"one at a time"
	.size	.L.str.27, 14

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"the other"
	.size	.L.str.28, 10

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"the first again"
	.size	.L.str.29, 16

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"one left"
	.size	.L.str.30, 9

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"edge"
	.size	.L.str.31, 5

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"no new edge"
	.size	.L.str.32, 12

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"c"
	.size	.L.str.33, 2

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"new edge"
	.size	.L.str.34, 9

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"told"
	.size	.L.str.35, 5

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"once"
	.size	.L.str.36, 5

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"not twice"
	.size	.L.str.37, 10

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"set again"
	.size	.L.str.38, 10

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"remove"
	.size	.L.str.39, 7

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"writable"
	.size	.L.str.40, 9

	.type	_ZZL5pollsvE5block,%object      @ @_ZZL5pollsvE5block
	.local	_ZZL5pollsvE5block
	.comm	_ZZL5pollsvE5block,4096,1
	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"blocks %d\n"
	.size	.L.str.41, 11

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"full"
	.size	.L.str.42, 5

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"room again"
	.size	.L.str.43, 11

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"nobody reads"
	.size	.L.str.44, 13

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"closed ones go"
	.size	.L.str.45, 15

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"nested"
	.size	.L.str.46, 7

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"a loop"
	.size	.L.str.47, 7

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"through two"
	.size	.L.str.48, 12

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"still open"
	.size	.L.str.49, 11

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"gone"
	.size	.L.str.50, 5

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"no room"
	.size	.L.str.51, 8

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"negative"
	.size	.L.str.52, 9

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"%s: %d"
	.size	.L.str.53, 7

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	" %llx=%x"
	.size	.L.str.54, 9

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"fresh"
	.size	.L.str.55, 6

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"hello"
	.size	.L.str.56, 6

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"arrived"
	.size	.L.str.57, 8

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"half closed"
	.size	.L.str.58, 12

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"not set"
	.size	.L.str.59, 8

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"set"
	.size	.L.str.60, 4

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"left %d every %ld\n"
	.size	.L.str.61, 19

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"not yet"
	.size	.L.str.62, 8

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"timer"
	.size	.L.str.63, 6

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"read %ld"
	.size	.L.str.64, 9

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	" %d\n"
	.size	.L.str.65, 5

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"missed %d\n"
	.size	.L.str.66, 11

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"was every %ld\n"
	.size	.L.str.67, 15

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"off"
	.size	.L.str.68, 4

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"waited %ld"
	.size	.L.str.69, 11

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	" %llu\n"
	.size	.L.str.70, 7

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"past %ld\n"
	.size	.L.str.71, 10

	.type	.L.str.72,%object               @ @.str.72
.L.str.72:
	.asciz	"bad clock"
	.size	.L.str.72, 10

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"bad time"
	.size	.L.str.73, 9

	.type	.L.str.74,%object               @ @.str.74
.L.str.74:
	.asciz	"no timer"
	.size	.L.str.74, 9

	.type	.L.str.75,%object               @ @.str.75
.L.str.75:
	.asciz	"write"
	.size	.L.str.75, 6

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	"pwait2"
	.size	.L.str.76, 7

	.type	_ZL4wake,%object                @ @_ZL4wake
	.local	_ZL4wake
	.comm	_ZL4wake,4,4
	.type	.L.str.77,%object               @ @.str.77
.L.str.77:
	.asciz	"a thread"
	.size	.L.str.77, 9

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"a process"
	.size	.L.str.78, 10

	.type	.L.str.79,%object               @ @.str.79
.L.str.79:
	.asciz	"from it %llu\n"
	.size	.L.str.79, 14

	.type	.L.str.80,%object               @ @.str.80
.L.str.80:
	.asciz	"a signal"
	.size	.L.str.80, 9

	.type	.L.str.81,%object               @ @.str.81
.L.str.81:
	.asciz	"caught %d %s\n"
	.size	.L.str.81, 14

	.type	_ZL6caught,%object              @ @_ZL6caught
	.local	_ZL6caught
	.comm	_ZL6caught,4,4
	.type	.L.str.82,%object               @ @.str.82
.L.str.82:
	.asciz	"from"
	.size	.L.str.82, 5

	.type	.L.str.83,%object               @ @.str.83
.L.str.83:
	.asciz	"to"
	.size	.L.str.83, 3

	.type	.L.str.84,%object               @ @.str.84
.L.str.84:
	.asciz	"0123456789abcdef"
	.size	.L.str.84, 17

	.type	.L.str.85,%object               @ @.str.85
.L.str.85:
	.asciz	"sendfile"
	.size	.L.str.85, 9

	.type	.L.str.86,%object               @ @.str.86
.L.str.86:
	.asciz	"offset %ld, own %ld\n"
	.size	.L.str.86, 21

	.type	.L.str.87,%object               @ @.str.87
.L.str.87:
	.asciz	"its own"
	.size	.L.str.87, 8

	.type	.L.str.88,%object               @ @.str.88
.L.str.88:
	.asciz	"own %ld\n"
	.size	.L.str.88, 9

	.type	.L.str.89,%object               @ @.str.89
.L.str.89:
	.asciz	"from a pipe"
	.size	.L.str.89, 12

	.type	.L.str.90,%object               @ @.str.90
.L.str.90:
	.asciz	"tee"
	.size	.L.str.90, 4

	.type	.L.str.91,%object               @ @.str.91
.L.str.91:
	.asciz	"splice"
	.size	.L.str.91, 7

	.type	.L.str.92,%object               @ @.str.92
.L.str.92:
	.asciz	"no pipe"
	.size	.L.str.92, 8

	.type	.L.str.93,%object               @ @.str.93
.L.str.93:
	.asciz	"pipe offset"
	.size	.L.str.93, 12

	.type	.L.str.94,%object               @ @.str.94
.L.str.94:
	.asciz	"splice none"
	.size	.L.str.94, 12

	.type	.L.str.95,%object               @ @.str.95
.L.str.95:
	.asciz	" %s\n"
	.size	.L.str.95, 5

	.type	.L.str.96,%object               @ @.str.96
.L.str.96:
	.asciz	"range"
	.size	.L.str.96, 6

	.type	.L.str.97,%object               @ @.str.97
.L.str.97:
	.asciz	"offsets %ld %ld\n"
	.size	.L.str.97, 17

	.type	.L.str.98,%object               @ @.str.98
.L.str.98:
	.asciz	"vmsplice"
	.size	.L.str.98, 9

	.type	.L.str.99,%object               @ @.str.99
.L.str.99:
	.asciz	"seals"
	.size	.L.str.99, 6

	.type	.L.str.100,%object              @ @.str.100
.L.str.100:
	.asciz	"seal"
	.size	.L.str.100, 5

	.type	.L.str.101,%object              @ @.str.101
.L.str.101:
	.asciz	"grow"
	.size	.L.str.101, 5

	.type	.L.str.102,%object              @ @.str.102
.L.str.102:
	.asciz	"shrink"
	.size	.L.str.102, 7

	.type	.L.str.103,%object              @ @.str.103
.L.str.103:
	.asciz	"same"
	.size	.L.str.103, 5

	.type	.L.str.104,%object              @ @.str.104
.L.str.104:
	.asciz	"Z"
	.size	.L.str.104, 2

	.type	.L.str.105,%object              @ @.str.105
.L.str.105:
	.asciz	"sealed"
	.size	.L.str.105, 7

	.type	.L.str.106,%object              @ @.str.106
.L.str.106:
	.asciz	"select"
	.size	.L.str.106, 7

	.type	.L.str.107,%object              @ @.str.107
.L.str.107:
	.asciz	"%d %d %d\n"
	.size	.L.str.107, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL5otherPv
	.addrsig_sym _ZL7handleri
	.addrsig_sym _ZZL5pollsvE5block
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
