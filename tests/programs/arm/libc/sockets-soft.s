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
	.file	"sockets.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#228
	sub	sp, sp, #228
	.pad	#5120
	sub	sp, sp, #5120
	ldr	r7, .LCPI0_200
	mov	r1, #0
	mov	r2, #1
	mov	r3, #0
	mov	r4, #1
	mov	r5, #0
.LPC0_0:
	ldr	r7, [pc, r7]
	ldr	r0, [r7]
	bl	setvbuf
	mov	r0, #2
	mov	r1, #1
	mov	r2, #0
	mov	r6, #2
	bl	socket
	mov	r8, r0
	mov	r0, #4
	add	r3, sp, #288
	str	r0, [sp]
	mov	r0, r8
	mov	r1, #1
	mov	r2, #2
	str	r4, [sp, #288]
	bl	setsockopt
	movw	r9, #127
	add	r1, sp, #16
	movt	r9, #256
	mov	r0, r8
	mov	r2, #16
	str	r5, [sp, #28]
	str	r5, [sp, #24]
	str	r9, [sp, #20]
	str	r6, [sp, #16]
	bl	bind
	cmn	r0, #1
	ble	.LBB0_2
@ %bb.1:
	mov	r2, r0
	ldr	r0, .LCPI0_201
.LPC0_2:
	add	r0, pc, r0
	b	.LBB0_3
.LBB0_2:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_202
.LPC0_1:
	add	r0, pc, r0
.LBB0_3:
	ldr	r1, .LCPI0_203
.LPC0_3:
	add	r1, pc, r1
	bl	printf
	mov	r0, r8
	mov	r1, #4
	bl	listen
	cmn	r0, #1
	ble	.LBB0_5
@ %bb.4:
	mov	r2, r0
	ldr	r0, .LCPI0_204
.LPC0_5:
	add	r0, pc, r0
	b	.LBB0_6
.LBB0_5:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_205
.LPC0_4:
	add	r0, pc, r0
.LBB0_6:
	ldr	r1, .LCPI0_206
.LPC0_6:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #16
	add	r2, sp, #232
	mov	r4, #16
	mov	r0, r8
	str	r4, [sp, #232]
	bl	getsockname
	ldr	r0, [sp, #20]
	ldrh	r5, [sp, #18]
	bl	inet_ntoa
	mov	r2, r0
	ldr	r3, [sp, #232]
	ldr	r0, .LCPI0_207
	cmp	r5, #0
	movwne	r5, #1
.LPC0_7:
	add	r0, pc, r0
	mov	r1, r5
	bl	printf
	bl	fork
	cmp	r0, #0
	beq	.LBB0_266
@ %bb.7:
	add	r1, sp, #128
	add	r2, sp, #232
	mov	r6, r0
	mov	r0, r8
	str	r4, [sp, #232]
	bl	accept
	mov	r5, r0
	ldr	r0, [sp, #132]
	bl	inet_ntoa
	ldrh	r2, [sp, #130]
	mov	r1, r0
	ldr	r0, .LCPI0_208
	cmp	r2, #0
.LPC0_12:
	add	r0, pc, r0
	movwne	r2, #1
	bl	printf
	add	r7, sp, #344
	mov	r1, #0
	mov	r2, #64
	mov	r0, r7
	bl	memset
	mov	r0, r5
	mov	r1, r7
	mov	r2, #63
	bl	read
	mov	r1, r0
	ldr	r0, .LCPI0_209
	mov	r2, r7
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_210
	mov	r0, r5
	mov	r2, #8
.LPC0_14:
	add	r1, pc, r1
	bl	write
	mov	r0, r5
	mov	r1, #1
	bl	shutdown
	add	r1, sp, #264
	mov	r4, r0
	mov	r0, r6
	mov	r2, #0
	bl	waitpid
	ldrb	r2, [sp, #265]
	mov	r1, r4
	ldr	r0, .LCPI0_211
.LPC0_15:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	mov	r1, r7
	mov	r2, #64
	bl	read
	cmn	r0, #1
	ble	.LBB0_9
@ %bb.8:
	mov	r2, r0
	ldr	r0, .LCPI0_212
.LPC0_17:
	add	r0, pc, r0
	b	.LBB0_10
.LBB0_9:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_213
.LPC0_16:
	add	r0, pc, r0
.LBB0_10:
	ldr	r1, .LCPI0_214
.LPC0_18:
	add	r1, pc, r1
	bl	printf
	mov	r0, r5
	bl	close
	mov	r0, r8
	bl	close
	mov	r0, #2
	mov	r1, #1
	mov	r2, #0
	bl	socket
	add	r1, sp, #16
	mov	r2, #16
	mov	r4, r0
	bl	connect
	cmn	r0, #1
	ble	.LBB0_12
@ %bb.11:
	mov	r2, r0
	ldr	r0, .LCPI0_215
.LPC0_20:
	add	r0, pc, r0
	b	.LBB0_13
.LBB0_12:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_216
.LPC0_19:
	add	r0, pc, r0
.LBB0_13:
	ldr	r1, .LCPI0_217
.LPC0_21:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	bl	close
	mov	r0, #2
	movw	r1, #2049
	mov	r2, #0
	mov	r5, #2
	mov	r6, #0
	bl	socket
	str	r5, [sp, #344]
	add	r5, sp, #344
	mov	r2, #16
	mov	r4, r0
	mov	r1, r5
	str	r6, [sp, #356]
	str	r6, [sp, #352]
	mov	r6, #16
	str	r9, [sp, #348]
	bl	bind
	mov	r0, r4
	mov	r1, #1
	bl	listen
	add	r9, sp, #232
	mov	r0, r4
	mov	r1, r5
	str	r6, [sp, #232]
	mov	r2, r9
	bl	getsockname
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	bl	accept
	cmn	r0, #1
	ble	.LBB0_15
@ %bb.14:
	mov	r2, r0
	ldr	r0, .LCPI0_218
.LPC0_23:
	add	r0, pc, r0
	b	.LBB0_16
.LBB0_15:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_219
.LPC0_22:
	add	r0, pc, r0
.LBB0_16:
	ldr	r1, .LCPI0_220
.LPC0_24:
	add	r1, pc, r1
	bl	printf
	mov	r0, #2
	mov	r1, #1
	mov	r2, #0
	bl	socket
	add	r1, sp, #344
	mov	r2, #16
	mov	r5, r0
	bl	bind
	cmn	r0, #1
	ble	.LBB0_18
@ %bb.17:
	mov	r2, r0
	ldr	r0, .LCPI0_221
.LPC0_26:
	add	r0, pc, r0
	b	.LBB0_19
.LBB0_18:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_222
.LPC0_25:
	add	r0, pc, r0
.LBB0_19:
	ldr	r1, .LCPI0_223
.LPC0_27:
	add	r1, pc, r1
	bl	printf
	mov	r0, r5
	bl	close
	mov	r0, #2
	movw	r1, #2049
	mov	r2, #0
	bl	socket
	add	r8, sp, #344
	mov	r2, #16
	mov	r5, r0
	mov	r1, r8
	bl	connect
	cmn	r0, #1
	ble	.LBB0_21
@ %bb.20:
	mov	r2, r0
	ldr	r0, .LCPI0_224
.LPC0_29:
	add	r0, pc, r0
	b	.LBB0_22
.LBB0_21:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_225
.LPC0_28:
	add	r0, pc, r0
.LBB0_22:
	ldr	r1, .LCPI0_226
.LPC0_30:
	add	r1, pc, r1
	bl	printf
	mov	r0, #5
	mov	r1, #2
	str	r0, [sp, #28]
	mov	r0, #1
	str	r0, [sp, #20]
	add	r0, sp, #16
	mov	r2, #1000
	str	r5, [sp, #24]
	str	r4, [sp, #16]
	bl	poll
	mov	r1, r0
	ldrsh	r2, [sp, #22]
	ldrsh	r3, [sp, #30]
	ldr	r0, .LCPI0_227
.LPC0_31:
	add	r0, pc, r0
	bl	printf
	mov	r0, #4
	add	r6, sp, #264
	str	r0, [sp, #232]
	mvn	r0, #0
	str	r0, [sp, #264]
	mov	r0, r5
	mov	r1, #1
	mov	r2, #4
	mov	r3, r6
	str	r9, [sp]
	bl	getsockopt
	ldr	r1, [sp, #264]
	ldr	r0, .LCPI0_228
.LPC0_32:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	mov	r3, #524288
	bl	accept4
	mov	r7, r0
	mov	r0, r5
	mov	r1, r6
	mov	r2, #4
	mov	r3, #0
	bl	recv
	cmn	r0, #1
	ble	.LBB0_24
@ %bb.23:
	mov	r2, r0
	ldr	r0, .LCPI0_229
.LPC0_34:
	add	r0, pc, r0
	b	.LBB0_25
.LBB0_24:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_230
.LPC0_33:
	add	r0, pc, r0
.LBB0_25:
	ldr	r1, .LCPI0_231
.LPC0_35:
	add	r1, pc, r1
	bl	printf
	mov	r0, r7
	mov	r1, #1
	bl	fcntl
	mov	r1, r0
	ldr	r0, .LCPI0_232
.LPC0_36:
	add	r0, pc, r0
	bl	printf
	movw	r0, #20000
	add	r3, sp, #128
	str	r0, [sp, #132]
	mov	r0, #0
	str	r0, [sp, #128]
	mov	r0, #8
	str	r0, [sp]
	mov	r0, r7
	mov	r1, #1
	mov	r2, #20
	bl	setsockopt
	add	r11, sp, #264
	mov	r0, r7
	mov	r2, #4
	mov	r3, #0
	mov	r1, r11
	bl	recv
	cmn	r0, #1
	ble	.LBB0_27
@ %bb.26:
	mov	r2, r0
	ldr	r0, .LCPI0_233
.LPC0_38:
	add	r0, pc, r0
	b	.LBB0_28
.LBB0_27:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_234
.LPC0_37:
	add	r0, pc, r0
.LBB0_28:
	ldr	r1, .LCPI0_235
.LPC0_39:
	add	r1, pc, r1
	bl	printf
	ldr	r1, .LCPI0_236
	mov	r0, r5
	mov	r2, #6
	mov	r3, #0
.LPC0_40:
	add	r1, pc, r1
	bl	send
	add	r1, sp, #288
	mov	r0, r7
	mov	r2, #3
	mov	r3, #2
	bl	recv
	cmn	r0, #1
	ble	.LBB0_30
@ %bb.29:
	mov	r2, r0
	ldr	r0, .LCPI0_237
.LPC0_42:
	add	r0, pc, r0
	b	.LBB0_31
.LBB0_30:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_238
.LPC0_41:
	add	r0, pc, r0
.LBB0_31:
	ldr	r1, .LCPI0_239
.LPC0_43:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #288
	mov	r0, r7
	mov	r2, #6
	mov	r3, #256
	bl	recv
	cmn	r0, #1
	ble	.LBB0_33
@ %bb.32:
	mov	r2, r0
	ldr	r0, .LCPI0_240
.LPC0_45:
	add	r0, pc, r0
	b	.LBB0_34
.LBB0_33:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_241
.LPC0_44:
	add	r0, pc, r0
.LBB0_34:
	ldr	r1, .LCPI0_242
.LPC0_46:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_243
	add	r1, sp, #288
.LPC0_47:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	bl	close
	add	r10, sp, #16
	movw	r0, #8193
	str	r0, [sp, #20]
	mov	r1, #1
	mov	r0, r10
	mov	r2, #0
	str	r7, [sp, #16]
	bl	poll
	mov	r1, r0
	ldr	r0, .LCPI0_244
.LPC0_48:
	add	r0, pc, r0
	bl	printf
	ldrsh	r1, [sp, #22]
	ldr	r0, .LCPI0_245
.LPC0_49:
	add	r0, pc, r0
	bl	printf
	mov	r0, #13
	mov	r1, #1
	bl	signal
	ldr	r5, .LCPI0_246
	mov	r0, r7
	mov	r2, #1
	mov	r3, #0
.LPC0_50:
	add	r5, pc, r5
	mov	r1, r5
	bl	send
	movw	r0, #10000
	bl	usleep
	mov	r0, r7
	mov	r1, r5
	mov	r2, #1
	mov	r3, #16384
	bl	send
	cmn	r0, #1
	ble	.LBB0_36
@ %bb.35:
	mov	r2, r0
	ldr	r0, .LCPI0_247
.LPC0_52:
	add	r0, pc, r0
	b	.LBB0_37
.LBB0_36:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_248
.LPC0_51:
	add	r0, pc, r0
.LBB0_37:
	ldr	r1, .LCPI0_249
.LPC0_53:
	add	r1, pc, r1
	bl	printf
	add	r5, sp, #220
	mov	r6, #4
	mov	r0, r4
	mov	r1, #1
	mov	r2, #3
	mov	r3, r5
	str	r6, [sp, #232]
	str	r9, [sp]
	bl	getsockopt
	add	r3, sp, #336
	mov	r0, r4
	mov	r1, #1
	mov	r2, #30
	str	r9, [sp]
	bl	getsockopt
	ldr	r1, [sp, #220]
	ldr	r2, [sp, #336]
	ldr	r0, .LCPI0_250
.LPC0_54:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	mov	r1, #6
	mov	r2, #1
	mov	r3, r5
	str	r6, [sp]
	bl	setsockopt
	mov	r0, r4
	mov	r1, #6
	mov	r2, #1
	mov	r3, r5
	str	r9, [sp]
	bl	getsockopt
	ldr	r1, [sp, #220]
	ldr	r0, .LCPI0_251
	cmp	r1, #0
.LPC0_55:
	add	r0, pc, r0
	movwne	r1, #1
	bl	printf
	mov	r0, r7
	bl	close
	mov	r0, r4
	bl	close
	mov	r0, #2
	mov	r1, #2
	mov	r2, #0
	mov	r4, #2
	mov	r5, #0
	bl	socket
	mov	r7, r0
	mov	r0, #2
	mov	r1, #2
	mov	r2, #0
	bl	socket
	mov	r6, r0
	movw	r0, #127
	movt	r0, #256
	mov	r1, r8
	str	r0, [sp, #348]
	mov	r0, r7
	mov	r2, #16
	str	r5, [sp, #356]
	str	r5, [sp, #352]
	mov	r9, #16
	str	r4, [sp, #344]
	bl	bind
	add	r5, sp, #288
	mov	r0, r7
	mov	r1, r8
	str	r9, [sp, #288]
	mov	r2, r5
	bl	getsockname
	strd	r8, r9, [sp]
	mov	r0, r6
	ldr	r1, .LCPI0_252
	mov	r2, #5
	mov	r3, #0
.LPC0_56:
	add	r1, pc, r1
	bl	sendto
	cmn	r0, #1
	ble	.LBB0_39
@ %bb.38:
	mov	r2, r0
	ldr	r0, .LCPI0_253
.LPC0_58:
	add	r0, pc, r0
	b	.LBB0_40
.LBB0_39:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_254
.LPC0_57:
	add	r0, pc, r0
.LBB0_40:
	ldr	r1, .LCPI0_255
.LPC0_59:
	add	r1, pc, r1
	bl	printf
	mov	r9, #16
	mov	r0, r6
	strd	r8, r9, [sp]
	mov	r2, #0
	ldr	r1, .LCPI0_256
	mov	r3, #0
.LPC0_60:
	add	r1, pc, r1
	bl	sendto
	cmn	r0, #1
	ble	.LBB0_42
@ %bb.41:
	mov	r2, r0
	ldr	r0, .LCPI0_257
.LPC0_62:
	add	r0, pc, r0
	b	.LBB0_43
.LBB0_42:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_258
.LPC0_61:
	add	r0, pc, r0
.LBB0_43:
	ldr	r1, .LCPI0_259
.LPC0_63:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	add	r1, sp, #128
	str	r0, [sp, #140]
	mov	r2, #3
	str	r0, [sp, #136]
	mov	r3, #32
	str	r0, [sp, #132]
	str	r0, [sp, #128]
	mov	r0, #16
	str	r0, [sp, #288]
	mov	r0, r7
	str	r10, [sp]
	str	r5, [sp, #4]
	bl	recvfrom
	cmn	r0, #1
	ble	.LBB0_45
@ %bb.44:
	mov	r2, r0
	ldr	r0, .LCPI0_260
.LPC0_65:
	add	r0, pc, r0
	b	.LBB0_46
.LBB0_45:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_261
.LPC0_64:
	add	r0, pc, r0
.LBB0_46:
	ldr	r1, .LCPI0_262
.LPC0_66:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #20]
	bl	inet_ntoa
	mov	r2, r0
	ldr	r0, .LCPI0_263
	add	r4, sp, #128
.LPC0_67:
	add	r0, pc, r0
	mov	r1, r4
	bl	printf
	mov	r0, r7
	mov	r1, r4
	mov	r2, #16
	mov	r3, #0
	bl	recv
	cmn	r0, #1
	ble	.LBB0_48
@ %bb.47:
	mov	r2, r0
	ldr	r0, .LCPI0_264
.LPC0_69:
	add	r0, pc, r0
	b	.LBB0_49
.LBB0_48:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_265
.LPC0_68:
	add	r0, pc, r0
.LBB0_49:
	ldr	r1, .LCPI0_266
.LPC0_70:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #128
	mov	r0, r7
	mov	r2, #16
	mov	r3, #64
	bl	recv
	cmn	r0, #1
	ble	.LBB0_51
@ %bb.50:
	mov	r2, r0
	ldr	r0, .LCPI0_267
.LPC0_72:
	add	r0, pc, r0
	b	.LBB0_52
.LBB0_51:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_268
.LPC0_71:
	add	r0, pc, r0
.LBB0_52:
	ldr	r1, .LCPI0_269
.LPC0_73:
	add	r1, pc, r1
	bl	printf
	ldr	r1, [sp, #288]
	mov	r0, r7
	str	r10, [sp]
	mov	r2, #4
	str	r1, [sp, #4]
	mov	r3, #0
	ldr	r1, .LCPI0_270
.LPC0_74:
	add	r1, pc, r1
	bl	sendto
	cmn	r0, #1
	ble	.LBB0_54
@ %bb.53:
	mov	r2, r0
	ldr	r0, .LCPI0_271
.LPC0_76:
	add	r0, pc, r0
	b	.LBB0_55
.LBB0_54:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_272
.LPC0_75:
	add	r0, pc, r0
.LBB0_55:
	ldr	r1, .LCPI0_273
.LPC0_77:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #128
	mov	r0, r6
	mov	r2, #16
	bl	read
	cmn	r0, #1
	ble	.LBB0_57
@ %bb.56:
	mov	r2, r0
	ldr	r0, .LCPI0_274
.LPC0_79:
	add	r0, pc, r0
	b	.LBB0_58
.LBB0_57:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_275
.LPC0_78:
	add	r0, pc, r0
.LBB0_58:
	ldr	r1, .LCPI0_276
.LPC0_80:
	add	r1, pc, r1
	bl	printf
	ldr	r1, .LCPI0_277
	mov	r0, r6
	mov	r2, #1
	mov	r3, #0
.LPC0_81:
	add	r1, pc, r1
	bl	send
	cmn	r0, #1
	ble	.LBB0_60
@ %bb.59:
	mov	r2, r0
	ldr	r0, .LCPI0_278
.LPC0_83:
	add	r0, pc, r0
	b	.LBB0_61
.LBB0_60:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_279
.LPC0_82:
	add	r0, pc, r0
.LBB0_61:
	ldr	r1, .LCPI0_280
.LPC0_84:
	add	r1, pc, r1
	bl	printf
	add	r9, sp, #344
	mov	r0, r6
	mov	r2, #16
	mov	r1, r9
	bl	connect
	cmn	r0, #1
	ble	.LBB0_63
@ %bb.62:
	mov	r2, r0
	ldr	r0, .LCPI0_281
.LPC0_86:
	add	r0, pc, r0
	b	.LBB0_64
.LBB0_63:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_282
.LPC0_85:
	add	r0, pc, r0
.LBB0_64:
	ldr	r1, .LCPI0_283
.LPC0_87:
	add	r1, pc, r1
	bl	printf
	ldr	r1, .LCPI0_284
	mov	r0, r6
	mov	r2, #3
	mov	r3, #0
.LPC0_88:
	add	r1, pc, r1
	bl	send
	cmn	r0, #1
	ble	.LBB0_66
@ %bb.65:
	mov	r2, r0
	ldr	r0, .LCPI0_285
.LPC0_90:
	add	r0, pc, r0
	b	.LBB0_67
.LBB0_66:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_286
.LPC0_89:
	add	r0, pc, r0
.LBB0_67:
	ldr	r1, .LCPI0_287
.LPC0_91:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #128
	mov	r0, r7
	mov	r2, #16
	mov	r3, #0
	bl	recv
	cmn	r0, #1
	ble	.LBB0_69
@ %bb.68:
	mov	r2, r0
	ldr	r0, .LCPI0_288
.LPC0_93:
	add	r0, pc, r0
	b	.LBB0_70
.LBB0_69:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_289
.LPC0_92:
	add	r0, pc, r0
.LBB0_70:
	ldr	r1, .LCPI0_290
.LPC0_94:
	add	r1, pc, r1
	bl	printf
	mov	r0, r7
	bl	close
	ldr	r4, .LCPI0_291
	mov	r0, r6
	mov	r2, #1
	mov	r3, #0
.LPC0_95:
	add	r4, pc, r4
	mov	r1, r4
	bl	send
	mov	r0, r6
	mov	r1, r4
	mov	r2, #1
	mov	r3, #0
	bl	send
	cmn	r0, #1
	ble	.LBB0_72
@ %bb.71:
	mov	r2, r0
	ldr	r0, .LCPI0_292
.LPC0_97:
	add	r0, pc, r0
	b	.LBB0_73
.LBB0_72:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_293
.LPC0_96:
	add	r0, pc, r0
.LBB0_73:
	ldr	r1, .LCPI0_294
.LPC0_98:
	add	r1, pc, r1
	bl	printf
	mov	r0, r6
	bl	close
	add	r3, sp, #336
	mov	r0, #1
	mov	r1, #1
	mov	r2, #0
	bl	socketpair
	cmn	r0, #1
	ble	.LBB0_75
@ %bb.74:
	mov	r2, r0
	ldr	r0, .LCPI0_295
.LPC0_100:
	add	r0, pc, r0
	b	.LBB0_76
.LBB0_75:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_296
.LPC0_99:
	add	r0, pc, r0
.LBB0_76:
	ldr	r1, .LCPI0_297
.LPC0_101:
	add	r1, pc, r1
	bl	printf
	add	r0, sp, #328
	bl	pipe
	mov	r0, #70
	add	lr, sp, #256
	strb	r0, [sp, #327]
	mov	r0, #0
	str	r0, [sp, #256]
	mov	r1, #1
	str	r0, [sp, #316]
	add	r2, lr, #71
	str	r0, [sp, #312]
	str	r0, [sp, #308]
	str	r0, [sp, #304]
	str	r0, [sp, #300]
	str	r0, [sp, #296]
	str	r0, [sp, #292]
	str	r0, [sp, #288]
	str	r0, [sp, #236]
	str	r0, [sp, #232]
	add	r0, sp, #280
	str	r0, [sp, #240]
	ldr	r0, [sp, #332]
	str	r0, [sp, #276]
	ldr	r0, [sp, #336]
	str	r2, [sp, #280]
	mov	r2, #16
	str	r1, [sp, #284]
	str	r1, [sp, #272]
	str	r1, [sp, #268]
	str	r1, [sp, #244]
	add	r1, sp, #232
	str	r2, [sp, #264]
	str	r2, [sp, #252]
	mov	r2, #0
	str	r11, [sp, #248]
	bl	sendmsg
	cmn	r0, #1
	ble	.LBB0_78
@ %bb.77:
	mov	r2, r0
	ldr	r0, .LCPI0_298
.LPC0_103:
	add	r0, pc, r0
	b	.LBB0_79
.LBB0_78:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_299
.LPC0_102:
	add	r0, pc, r0
.LBB0_79:
	ldr	r1, .LCPI0_300
.LPC0_104:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #332]
	bl	close
	mov	r0, #0
	add	r1, sp, #232
	str	r0, [sp, #264]
	mov	r2, #0
	str	r0, [sp, #268]
	str	r0, [sp, #272]
	str	r0, [sp, #276]
	mov	r0, #16
	str	r0, [sp, #252]
	ldr	r0, [sp, #340]
	bl	recvmsg
	cmn	r0, #1
	ble	.LBB0_81
@ %bb.80:
	mov	r2, r0
	ldr	r0, .LCPI0_301
.LPC0_106:
	add	r0, pc, r0
	b	.LBB0_82
.LBB0_81:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_302
.LPC0_105:
	add	r0, pc, r0
.LBB0_82:
	ldr	r1, .LCPI0_303
.LPC0_107:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #252]
	mov	r1, #0
	mvn	r5, #0
	cmp	r0, #12
	blo	.LBB0_84
@ %bb.83:
	ldr	r0, [sp, #248]
	cmp	r0, #0
	ldrdne	r4, r5, [r0, #8]
	subne	r0, r4, #1
	clzne	r0, r0
	lsrne	r1, r0, #5
.LBB0_84:
	ldrb	r2, [sp, #327]
	ldr	r0, .LCPI0_304
.LPC0_108:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_305
	mov	r0, r5
	mov	r2, #7
.LPC0_109:
	add	r1, pc, r1
	bl	write
	mov	r0, r5
	bl	close
	ldr	r0, [sp, #328]
	add	r1, sp, #288
	mov	r2, #32
	bl	read
	cmn	r0, #1
	ble	.LBB0_86
@ %bb.85:
	mov	r2, r0
	ldr	r0, .LCPI0_111
.LPC0_111:
	add	r0, pc, r0
	b	.LBB0_87
.LBB0_86:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_110
.LPC0_110:
	add	r0, pc, r0
.LBB0_87:
	ldr	r1, .LCPI0_112
.LPC0_112:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #328]
	add	r1, sp, #288
	mov	r2, #32
	bl	read
	cmn	r0, #1
	ble	.LBB0_89
@ %bb.88:
	mov	r2, r0
	ldr	r0, .LCPI0_114
.LPC0_114:
	add	r0, pc, r0
	b	.LBB0_90
.LBB0_89:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_113
.LPC0_113:
	add	r0, pc, r0
.LBB0_90:
	ldr	r1, .LCPI0_115
.LPC0_115:
	add	r1, pc, r1
	bl	printf
	mov	r0, #12
	add	r1, sp, #216
	str	r0, [sp, #216]
	add	r3, sp, #220
	ldr	r0, [sp, #336]
	mov	r2, #17
	str	r1, [sp]
	mov	r1, #1
	bl	getsockopt
	ldr	r4, [sp, #220]
	bl	getpid
	sub	r0, r4, r0
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_116
.LPC0_116:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #336]
	add	r1, sp, #128
	bl	fstat
	ldr	r0, [sp, #144]
	and	r0, r0, #61440
	sub	r0, r0, #49152
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_117
.LPC0_117:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #336]
	mov	r1, #0
	mov	r2, #0
	bl	lseek
	cmn	r0, #1
	ble	.LBB0_93
@ %bb.91:
	mov	r2, r0
	ldr	r0, .LCPI0_119
.LPC0_119:
	add	r0, pc, r0
	b	.LBB0_94
	.p2align	2
@ %bb.92:
.LCPI0_200:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC0_0+8)-.Ltmp0)
	.p2align	2
.LBB0_93:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_118
.LPC0_118:
	add	r0, pc, r0
.LBB0_94:
	ldr	r1, .LCPI0_120
.LPC0_120:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #336]
	bl	close
	ldr	r0, [sp, #340]
	add	r1, sp, #288
	mov	r2, #1
	bl	read
	cmn	r0, #1
	ble	.LBB0_100
@ %bb.95:
	mov	r2, r0
	ldr	r0, .LCPI0_122
.LPC0_122:
	add	r0, pc, r0
	b	.LBB0_101
	.p2align	2
@ %bb.96:
.LCPI0_201:
	.long	.L.str.114-(.LPC0_2+8)
	.p2align	2
@ %bb.97:
.LCPI0_202:
	.long	.L.str.113-(.LPC0_1+8)
	.p2align	2
@ %bb.98:
.LCPI0_203:
	.long	.L.str.5-(.LPC0_3+8)
	.p2align	2
@ %bb.99:
.LCPI0_204:
	.long	.L.str.114-(.LPC0_5+8)
	.p2align	2
.LBB0_100:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_121
.LPC0_121:
	add	r0, pc, r0
.LBB0_101:
	ldr	r1, .LCPI0_123
.LPC0_123:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #340]
	bl	close
	add	r6, r10, #2
	mov	r1, #0
	mov	r2, #108
	mov	r0, r6
	bl	memset
	mov	r0, #1
	strh	r0, [sp, #16]
	bl	getpid
	ldr	r2, .LCPI0_124
	mov	r3, r0
	mov	r0, r6
	mov	r1, #108
.LPC0_124:
	add	r2, pc, r2
	bl	snprintf
	mov	r0, #1
	mov	r1, #1
	mov	r2, #0
	bl	socket
	mov	r1, r10
	mov	r2, #110
	mov	r7, r0
	bl	bind
	cmn	r0, #1
	ble	.LBB0_106
@ %bb.102:
	mov	r2, r0
	ldr	r0, .LCPI0_126
.LPC0_126:
	add	r0, pc, r0
	b	.LBB0_107
	.p2align	2
@ %bb.103:
.LCPI0_205:
	.long	.L.str.113-(.LPC0_4+8)
	.p2align	2
@ %bb.104:
.LCPI0_206:
	.long	.L.str.6-(.LPC0_6+8)
	.p2align	2
@ %bb.105:
.LCPI0_207:
	.long	.L.str.7-(.LPC0_7+8)
	.p2align	2
.LBB0_106:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_125
.LPC0_125:
	add	r0, pc, r0
.LBB0_107:
	ldr	r1, .LCPI0_127
.LPC0_127:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #128
	mov	r0, r6
	bl	stat
	ldr	r0, [sp, #144]
	and	r0, r0, #61440
	sub	r0, r0, #49152
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_128
.LPC0_128:
	add	r0, pc, r0
	bl	printf
	mov	r0, #1
	mov	r1, #1
	mov	r2, #0
	bl	socket
	add	r1, sp, #16
	mov	r2, #110
	mov	r4, r0
	bl	connect
	cmn	r0, #1
	ble	.LBB0_112
@ %bb.108:
	mov	r2, r0
	ldr	r0, .LCPI0_130
.LPC0_130:
	add	r0, pc, r0
	b	.LBB0_113
	.p2align	2
@ %bb.109:
.LCPI0_208:
	.long	.L.str.12-(.LPC0_12+8)
	.p2align	2
@ %bb.110:
.LCPI0_209:
	.long	.L.str.13-(.LPC0_13+8)
	.p2align	2
@ %bb.111:
.LCPI0_210:
	.long	.L.str.14-(.LPC0_14+8)
	.p2align	2
.LBB0_112:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_129
.LPC0_129:
	add	r0, pc, r0
.LBB0_113:
	ldr	r1, .LCPI0_131
.LPC0_131:
	add	r1, pc, r1
	bl	printf
	mov	r0, r7
	mov	r1, #5
	bl	listen
	add	r1, sp, #16
	mov	r0, r4
	mov	r2, #110
	bl	connect
	cmn	r0, #1
	ble	.LBB0_119
@ %bb.114:
	mov	r2, r0
	ldr	r0, .LCPI0_133
.LPC0_133:
	add	r0, pc, r0
	b	.LBB0_120
	.p2align	2
@ %bb.115:
.LCPI0_211:
	.long	.L.str.15-(.LPC0_15+8)
	.p2align	2
@ %bb.116:
.LCPI0_212:
	.long	.L.str.114-(.LPC0_17+8)
	.p2align	2
@ %bb.117:
.LCPI0_213:
	.long	.L.str.113-(.LPC0_16+8)
	.p2align	2
@ %bb.118:
.LCPI0_214:
	.long	.L.str.16-(.LPC0_18+8)
	.p2align	2
.LBB0_119:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_132
.LPC0_132:
	add	r0, pc, r0
.LBB0_120:
	ldr	r1, .LCPI0_134
.LPC0_134:
	add	r1, pc, r1
	bl	printf
	mov	r0, r7
	mov	r1, #0
	mov	r2, #0
	mov	r5, #0
	bl	accept
	ldr	r1, .LCPI0_135
	mov	r7, r0
	mov	r0, r4
	mov	r2, #11
.LPC0_135:
	add	r1, pc, r1
	bl	write
	mov	r0, r9
	mov	r1, #0
	mov	r2, #128
	bl	memset
	asr	r0, r7, #31
	and	r2, r7, #31
	add	r0, r7, r0, lsr #27
	mov	r3, #1
	str	r5, [sp]
	asr	r0, r0, #5
	ldr	r1, [r9, r0, lsl #2]
	orr	r1, r1, r3, lsl r2
	str	r1, [r9, r0, lsl #2]
	add	r0, r7, #1
	mov	r1, r9
	mov	r2, #0
	mov	r3, #0
	bl	select
	cmn	r0, #1
	ble	.LBB0_125
@ %bb.121:
	mov	r2, r0
	ldr	r0, .LCPI0_137
.LPC0_137:
	add	r0, pc, r0
	b	.LBB0_126
	.p2align	2
@ %bb.122:
.LCPI0_215:
	.long	.L.str.114-(.LPC0_20+8)
	.p2align	2
@ %bb.123:
.LCPI0_216:
	.long	.L.str.113-(.LPC0_19+8)
	.p2align	2
@ %bb.124:
.LCPI0_217:
	.long	.L.str.17-(.LPC0_21+8)
	.p2align	2
.LBB0_125:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_136
.LPC0_136:
	add	r0, pc, r0
.LBB0_126:
	ldr	r1, .LCPI0_138
.LPC0_138:
	add	r1, pc, r1
	bl	printf
	add	r1, sp, #288
	mov	r0, r7
	mov	r2, #32
	bl	read
	cmn	r0, #1
	ble	.LBB0_128
@ %bb.127:
	mov	r2, r0
	ldr	r0, .LCPI0_140
.LPC0_140:
	add	r0, pc, r0
	b	.LBB0_129
.LBB0_128:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_139
.LPC0_139:
	add	r0, pc, r0
.LBB0_129:
	ldr	r1, .LCPI0_141
.LPC0_141:
	add	r1, pc, r1
	bl	printf
	mov	r0, #1
	mov	r1, #1
	mov	r2, #0
	bl	socket
	add	r1, sp, #16
	mov	r2, #110
	mov	r4, r0
	bl	bind
	cmn	r0, #1
	ble	.LBB0_134
@ %bb.130:
	mov	r2, r0
	ldr	r0, .LCPI0_143
.LPC0_143:
	add	r0, pc, r0
	b	.LBB0_135
	.p2align	2
@ %bb.131:
.LCPI0_218:
	.long	.L.str.114-(.LPC0_23+8)
	.p2align	2
@ %bb.132:
.LCPI0_219:
	.long	.L.str.113-(.LPC0_22+8)
	.p2align	2
@ %bb.133:
.LCPI0_220:
	.long	.L.str.18-(.LPC0_24+8)
	.p2align	2
.LBB0_134:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_142
.LPC0_142:
	add	r0, pc, r0
.LBB0_135:
	ldr	r1, .LCPI0_144
.LPC0_144:
	add	r1, pc, r1
	bl	printf
	mov	r0, r6
	bl	unlink
	add	r1, sp, #16
	mov	r0, r4
	mov	r2, #110
	bl	connect
	cmn	r0, #1
	ble	.LBB0_140
@ %bb.136:
	mov	r2, r0
	ldr	r0, .LCPI0_146
.LPC0_146:
	add	r0, pc, r0
	b	.LBB0_141
	.p2align	2
@ %bb.137:
.LCPI0_221:
	.long	.L.str.114-(.LPC0_26+8)
	.p2align	2
@ %bb.138:
.LCPI0_222:
	.long	.L.str.113-(.LPC0_25+8)
	.p2align	2
@ %bb.139:
.LCPI0_223:
	.long	.L.str.19-(.LPC0_27+8)
	.p2align	2
.LBB0_140:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_145
.LPC0_145:
	add	r0, pc, r0
.LBB0_141:
	ldr	r1, .LCPI0_147
.LPC0_147:
	add	r1, pc, r1
	bl	printf
	add	r3, sp, #336
	mov	r0, #1
	mov	r1, #5
	mov	r2, #0
	bl	socketpair
	cmn	r0, #1
	ble	.LBB0_147
@ %bb.142:
	mov	r2, r0
	ldr	r0, .LCPI0_149
.LPC0_149:
	add	r0, pc, r0
	b	.LBB0_148
	.p2align	2
@ %bb.143:
.LCPI0_224:
	.long	.L.str.114-(.LPC0_29+8)
	.p2align	2
@ %bb.144:
.LCPI0_225:
	.long	.L.str.113-(.LPC0_28+8)
	.p2align	2
@ %bb.145:
.LCPI0_226:
	.long	.L.str.20-(.LPC0_30+8)
	.p2align	2
@ %bb.146:
.LCPI0_227:
	.long	.L.str.21-(.LPC0_31+8)
	.p2align	2
.LBB0_147:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_148
.LPC0_148:
	add	r0, pc, r0
.LBB0_148:
	ldr	r1, .LCPI0_150
.LPC0_150:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #336]
	mov	r2, #5
	ldr	r1, .LCPI0_151
	mov	r3, #0
.LPC0_151:
	add	r1, pc, r1
	bl	send
	ldr	r0, [sp, #336]
	mov	r2, #6
	ldr	r1, .LCPI0_152
	mov	r3, #0
.LPC0_152:
	add	r1, pc, r1
	bl	send
	ldr	r0, [sp, #340]
	add	r1, sp, #288
	mov	r2, #32
	mov	r3, #0
	bl	recv
	cmn	r0, #1
	ble	.LBB0_151
@ %bb.149:
	mov	r2, r0
	ldr	r0, .LCPI0_154
.LPC0_154:
	add	r0, pc, r0
	b	.LBB0_152
	.p2align	2
@ %bb.150:
.LCPI0_228:
	.long	.L.str.22-(.LPC0_32+8)
	.p2align	2
.LBB0_151:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_153
.LPC0_153:
	add	r0, pc, r0
.LBB0_152:
	ldr	r1, .LCPI0_155
.LPC0_155:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #340]
	add	r1, sp, #288
	mov	r2, #32
	mov	r3, #0
	bl	recv
	cmn	r0, #1
	ble	.LBB0_177
@ %bb.153:
	mov	r2, r0
	ldr	r0, .LCPI0_157
.LPC0_157:
	add	r0, pc, r0
	b	.LBB0_178
	.p2align	2
@ %bb.154:
.LCPI0_229:
	.long	.L.str.114-(.LPC0_34+8)
	.p2align	2
@ %bb.155:
.LCPI0_230:
	.long	.L.str.113-(.LPC0_33+8)
	.p2align	2
@ %bb.156:
.LCPI0_231:
	.long	.L.str.23-(.LPC0_35+8)
	.p2align	2
@ %bb.157:
.LCPI0_232:
	.long	.L.str.24-(.LPC0_36+8)
	.p2align	2
@ %bb.158:
.LCPI0_233:
	.long	.L.str.114-(.LPC0_38+8)
	.p2align	2
@ %bb.159:
.LCPI0_234:
	.long	.L.str.113-(.LPC0_37+8)
	.p2align	2
@ %bb.160:
.LCPI0_235:
	.long	.L.str.25-(.LPC0_39+8)
	.p2align	2
@ %bb.161:
.LCPI0_236:
	.long	.L.str.26-(.LPC0_40+8)
	.p2align	2
@ %bb.162:
.LCPI0_237:
	.long	.L.str.114-(.LPC0_42+8)
	.p2align	2
@ %bb.163:
.LCPI0_238:
	.long	.L.str.113-(.LPC0_41+8)
	.p2align	2
@ %bb.164:
.LCPI0_239:
	.long	.L.str.27-(.LPC0_43+8)
	.p2align	2
@ %bb.165:
.LCPI0_240:
	.long	.L.str.114-(.LPC0_45+8)
	.p2align	2
@ %bb.166:
.LCPI0_241:
	.long	.L.str.113-(.LPC0_44+8)
	.p2align	2
@ %bb.167:
.LCPI0_242:
	.long	.L.str.28-(.LPC0_46+8)
	.p2align	2
@ %bb.168:
.LCPI0_243:
	.long	.L.str.29-(.LPC0_47+8)
	.p2align	2
@ %bb.169:
.LCPI0_244:
	.long	.L.str.30-(.LPC0_48+8)
	.p2align	2
@ %bb.170:
.LCPI0_245:
	.long	.L.str.31-(.LPC0_49+8)
	.p2align	2
@ %bb.171:
.LCPI0_246:
	.long	.L.str.32-(.LPC0_50+8)
	.p2align	2
@ %bb.172:
.LCPI0_247:
	.long	.L.str.114-(.LPC0_52+8)
	.p2align	2
@ %bb.173:
.LCPI0_248:
	.long	.L.str.113-(.LPC0_51+8)
	.p2align	2
@ %bb.174:
.LCPI0_249:
	.long	.L.str.33-(.LPC0_53+8)
	.p2align	2
@ %bb.175:
.LCPI0_250:
	.long	.L.str.34-(.LPC0_54+8)
	.p2align	2
@ %bb.176:
.LCPI0_251:
	.long	.L.str.35-(.LPC0_55+8)
	.p2align	2
.LBB0_177:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_156
.LPC0_156:
	add	r0, pc, r0
.LBB0_178:
	ldr	r1, .LCPI0_158
.LPC0_158:
	add	r1, pc, r1
	bl	printf
	add	r3, sp, #16
	mov	r0, #1
	mov	r1, #1
	mov	r2, #0
	mov	r6, #0
	bl	socketpair
	bl	fork
	cmp	r0, #0
	beq	.LBB0_275
@ %bb.179:
	mov	r10, r0
	ldr	r0, [sp, #20]
	bl	close
	add	r9, sp, #344
	ldr	r0, [sp, #16]
	mov	r2, #4096
	mov	r1, r9
	bl	read
	cmp	r0, #1
	mov	r5, #0
	blt	.LBB0_184
@ %bb.180:
	movw	r8, #35757
	movw	r7, #5000
	movt	r8, #26843
	mov	r6, #0
.LBB0_181:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_182 Depth 2
	mov	r4, r0
	mov	r0, #0
.LBB0_182:                              @   Parent Loop BB0_181 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	add	r1, r6, r0
	smmul	r2, r1, r8
	lsr	r3, r2, #11
	add	r2, r3, r2, lsr #31
	mls	r1, r2, r7, r1
	ldrb	r2, [r9, r0]
	add	r0, r0, #1
	rsb	r1, r1, r1, lsl #3
	uxtb	r1, r1
	cmp	r2, r1
	addne	r5, r5, #1
	cmp	r4, r0
	bne	.LBB0_182
@ %bb.183:                              @   in Loop: Header=BB0_181 Depth=1
	ldr	r0, [sp, #16]
	mov	r1, r9
	mov	r2, #4096
	bl	read
	add	r6, r6, r4
	cmp	r0, #1
	bge	.LBB0_181
.LBB0_184:
	ldr	r0, .LCPI0_179
	mov	r1, r6
	mov	r2, r5
.LPC0_179:
	add	r0, pc, r0
	bl	printf
	mov	r0, r10
	mov	r1, #0
	mov	r2, #0
	mov	r7, #0
	bl	waitpid
	str	r7, [sp, #344]
	add	r9, sp, #344
	str	r7, [sp, #16]
	mov	r0, #2
	ldr	r4, .LCPI0_180
	mov	r2, r9
.LPC0_180:
	add	r4, pc, r4
	mov	r1, r4
	bl	inet_pton
	add	r6, sp, #16
	mov	r5, r0
	mov	r0, r4
	mov	r1, r6
	bl	inet_aton
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #344]
	rev	r3, r2
	stm	sp, {r0, r3}
	rev	r3, r1
	ldr	r8, .LCPI0_181
	mov	r1, r4
	mov	r2, r5
.LPC0_181:
	add	r8, pc, r8
	mov	r0, r8
	bl	printf
	str	r7, [sp, #344]
	mov	r0, #2
	str	r7, [sp, #16]
	mov	r2, r9
	ldr	r4, .LCPI0_182
.LPC0_182:
	add	r4, pc, r4
	mov	r1, r4
	bl	inet_pton
	mov	r5, r0
	mov	r0, r4
	mov	r1, r6
	bl	inet_aton
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #344]
	rev	r3, r2
	stm	sp, {r0, r3}
	rev	r3, r1
	mov	r0, r8
	mov	r1, r4
	mov	r2, r5
	bl	printf
	str	r7, [sp, #344]
	mov	r0, #2
	str	r7, [sp, #16]
	mov	r2, r9
	ldr	r4, .LCPI0_183
.LPC0_183:
	add	r4, pc, r4
	mov	r1, r4
	bl	inet_pton
	mov	r5, r0
	mov	r0, r4
	mov	r1, r6
	bl	inet_aton
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #344]
	rev	r3, r2
	stm	sp, {r0, r3}
	rev	r3, r1
	mov	r0, r8
	mov	r1, r4
	mov	r2, r5
	bl	printf
	str	r7, [sp, #344]
	mov	r0, #2
	str	r7, [sp, #16]
	mov	r2, r9
	ldr	r4, .LCPI0_184
.LPC0_184:
	add	r4, pc, r4
	mov	r1, r4
	bl	inet_pton
	mov	r5, r0
	mov	r0, r4
	mov	r1, r6
	bl	inet_aton
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #344]
	rev	r3, r2
	stm	sp, {r0, r3}
	rev	r3, r1
	mov	r0, r8
	mov	r1, r4
	mov	r2, r5
	bl	printf
	str	r7, [sp, #344]
	mov	r0, #2
	str	r7, [sp, #16]
	mov	r2, r9
	ldr	r4, .LCPI0_185
.LPC0_185:
	add	r4, pc, r4
	mov	r1, r4
	bl	inet_pton
	mov	r5, r0
	mov	r0, r4
	mov	r1, r6
	bl	inet_aton
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #344]
	rev	r3, r2
	stm	sp, {r0, r3}
	rev	r3, r1
	mov	r0, r8
	mov	r1, r4
	mov	r2, r5
	bl	printf
	str	r7, [sp, #344]
	mov	r0, #2
	str	r7, [sp, #16]
	mov	r2, r9
	ldr	r4, .LCPI0_186
.LPC0_186:
	add	r4, pc, r4
	mov	r1, r4
	bl	inet_pton
	mov	r5, r0
	mov	r0, r4
	mov	r1, r6
	mov	r10, r6
	bl	inet_aton
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #344]
	rev	r3, r2
	stm	sp, {r0, r3}
	rev	r3, r1
	mov	r0, r8
	mov	r1, r4
	mov	r2, r5
	bl	printf
	add	r5, r9, #1
	ldr	r9, .LCPI0_187
	ldr	r11, .LCPI0_188
	mov	r8, #45
.LPC0_187:
	add	r9, pc, r9
.LPC0_188:
	add	r11, pc, r11
	b	.LBB0_191
	.p2align	2
@ %bb.185:
.LCPI0_252:
	.long	.L.str.37-(.LPC0_56+8)
	.p2align	2
@ %bb.186:
.LCPI0_253:
	.long	.L.str.114-(.LPC0_58+8)
	.p2align	2
@ %bb.187:
.LCPI0_254:
	.long	.L.str.113-(.LPC0_57+8)
	.p2align	2
@ %bb.188:
.LCPI0_255:
	.long	.L.str.36-(.LPC0_59+8)
	.p2align	2
@ %bb.189:
.LCPI0_256:
	.long	.L.str.39-(.LPC0_60+8)
	.p2align	2
.LBB0_190:                              @   in Loop: Header=BB0_191 Depth=1
	add	r3, sp, #344
	mov	r0, r11
	mov	r1, r6
	mov	r2, r4
	bl	printf
	sub	r7, r7, #4
	cmn	r7, #60
	beq	.LBB0_196
.LBB0_191:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, #0
	mov	r2, #45
	bl	memset
	ldr	r6, [r9, -r7]
	mov	r0, #10
	mov	r2, r10
	strb	r8, [sp, #344]
	mov	r1, r6
	bl	inet_pton
	mov	r4, r0
	cmp	r0, #1
	bne	.LBB0_190
@ %bb.192:                              @   in Loop: Header=BB0_191 Depth=1
	add	r2, sp, #344
	mov	r0, #10
	mov	r1, r10
	mov	r3, #46
	bl	inet_ntop
	b	.LBB0_190
	.p2align	2
@ %bb.193:
.LCPI0_257:
	.long	.L.str.114-(.LPC0_62+8)
	.p2align	2
@ %bb.194:
.LCPI0_258:
	.long	.L.str.113-(.LPC0_61+8)
	.p2align	2
@ %bb.195:
.LCPI0_259:
	.long	.L.str.38-(.LPC0_63+8)
	.p2align	2
.LBB0_196:
	movw	r0, #127
	add	r1, sp, #232
	movt	r0, #256
	add	r2, sp, #288
	str	r0, [sp, #232]
	mov	r0, #2
	mov	r3, #4
	bl	inet_ntop
	cmp	r0, #0
	beq	.LBB0_227
@ %bb.197:
	ldr	r0, .LCPI0_161
	mov	r2, #0
	ldr	r1, .LCPI0_162
.LPC0_161:
	add	r0, pc, r0
.LPC0_162:
	add	r1, pc, r1
	b	.LBB0_228
	.p2align	2
@ %bb.198:
.LCPI0_260:
	.long	.L.str.114-(.LPC0_65+8)
	.p2align	2
@ %bb.199:
.LCPI0_261:
	.long	.L.str.113-(.LPC0_64+8)
	.p2align	2
@ %bb.200:
.LCPI0_262:
	.long	.L.str.40-(.LPC0_66+8)
	.p2align	2
@ %bb.201:
.LCPI0_263:
	.long	.L.str.41-(.LPC0_67+8)
	.p2align	2
@ %bb.202:
.LCPI0_264:
	.long	.L.str.114-(.LPC0_69+8)
	.p2align	2
@ %bb.203:
.LCPI0_265:
	.long	.L.str.113-(.LPC0_68+8)
	.p2align	2
@ %bb.204:
.LCPI0_266:
	.long	.L.str.38-(.LPC0_70+8)
	.p2align	2
@ %bb.205:
.LCPI0_267:
	.long	.L.str.114-(.LPC0_72+8)
	.p2align	2
@ %bb.206:
.LCPI0_268:
	.long	.L.str.113-(.LPC0_71+8)
	.p2align	2
@ %bb.207:
.LCPI0_269:
	.long	.L.str.42-(.LPC0_73+8)
	.p2align	2
@ %bb.208:
.LCPI0_270:
	.long	.L.str.44-(.LPC0_74+8)
	.p2align	2
@ %bb.209:
.LCPI0_271:
	.long	.L.str.114-(.LPC0_76+8)
	.p2align	2
@ %bb.210:
.LCPI0_272:
	.long	.L.str.113-(.LPC0_75+8)
	.p2align	2
@ %bb.211:
.LCPI0_273:
	.long	.L.str.43-(.LPC0_77+8)
	.p2align	2
@ %bb.212:
.LCPI0_274:
	.long	.L.str.114-(.LPC0_79+8)
	.p2align	2
@ %bb.213:
.LCPI0_275:
	.long	.L.str.113-(.LPC0_78+8)
	.p2align	2
@ %bb.214:
.LCPI0_276:
	.long	.L.str.45-(.LPC0_80+8)
	.p2align	2
@ %bb.215:
.LCPI0_277:
	.long	.L.str.32-(.LPC0_81+8)
	.p2align	2
@ %bb.216:
.LCPI0_278:
	.long	.L.str.114-(.LPC0_83+8)
	.p2align	2
@ %bb.217:
.LCPI0_279:
	.long	.L.str.113-(.LPC0_82+8)
	.p2align	2
@ %bb.218:
.LCPI0_280:
	.long	.L.str.46-(.LPC0_84+8)
	.p2align	2
@ %bb.219:
.LCPI0_281:
	.long	.L.str.114-(.LPC0_86+8)
	.p2align	2
@ %bb.220:
.LCPI0_282:
	.long	.L.str.113-(.LPC0_85+8)
	.p2align	2
@ %bb.221:
.LCPI0_283:
	.long	.L.str.47-(.LPC0_87+8)
	.p2align	2
@ %bb.222:
.LCPI0_284:
	.long	.L.str.49-(.LPC0_88+8)
	.p2align	2
@ %bb.223:
.LCPI0_285:
	.long	.L.str.114-(.LPC0_90+8)
	.p2align	2
@ %bb.224:
.LCPI0_286:
	.long	.L.str.113-(.LPC0_89+8)
	.p2align	2
@ %bb.225:
.LCPI0_287:
	.long	.L.str.48-(.LPC0_91+8)
	.p2align	2
@ %bb.226:
.LCPI0_288:
	.long	.L.str.114-(.LPC0_93+8)
	.p2align	2
.LBB0_227:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_159
	ldr	r1, .LCPI0_160
.LPC0_159:
	add	r0, pc, r0
.LPC0_160:
	add	r1, pc, r1
.LBB0_228:
	bl	printf
	mov	r8, #0
	mov	r0, #1
	str	r8, [sp, #24]
	add	r2, sp, #16
	str	r8, [sp, #44]
	add	r3, sp, #264
	str	r8, [sp, #40]
	add	r7, sp, #128
	str	r8, [sp, #36]
	add	r6, sp, #344
	str	r8, [sp, #32]
	str	r8, [sp, #28]
	str	r0, [sp, #24]
	mov	r0, #2
	str	r8, [sp, #20]
	str	r8, [sp, #16]
	str	r0, [sp, #20]
	str	r8, [sp, #264]
	ldr	r0, .LCPI0_163
	ldr	r1, .LCPI0_164
.LPC0_163:
	add	r0, pc, r0
.LPC0_164:
	add	r1, pc, r1
	bl	getaddrinfo
	mov	r1, r0
	ldr	r0, .LCPI0_165
.LPC0_165:
	add	r0, pc, r0
	bl	printf
	ldr	r4, [sp, #264]
	mov	r0, #0
	cmp	r4, #0
	beq	.LBB0_232
@ %bb.229:
	ldr	r5, .LCPI0_166
	mov	r9, #3
	mov	r10, #32
.LPC0_166:
	add	r5, pc, r5
.LBB0_230:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r2, r3, [r4, #16]
	mov	r0, r3
	mov	r3, #64
	stm	sp, {r7, r10}
	mov	r1, r2
	mov	r2, r6
	str	r9, [sp, #8]
	bl	getnameinfo
	ldmib	r4, {r1, r2, r3}
	str	r0, [sp, #8]
	mov	r0, r5
	stm	sp, {r6, r7}
	bl	printf
	ldr	r4, [r4, #28]
	cmp	r4, #0
	bne	.LBB0_230
@ %bb.231:
	ldr	r0, [sp, #264]
.LBB0_232:
	bl	freeaddrinfo
	mov	r0, #4
	str	r8, [sp, #24]
	str	r8, [sp, #20]
	add	r4, sp, #16
	str	r0, [sp, #16]
	add	r5, sp, #264
	ldr	r0, .LCPI0_167
	mov	r2, r4
	ldr	r1, .LCPI0_168
	mov	r3, r5
.LPC0_167:
	add	r0, pc, r0
.LPC0_168:
	add	r1, pc, r1
	bl	getaddrinfo
	bl	gai_strerror
	bl	puts
	ldr	r0, .LCPI0_169
	mov	r2, r4
	ldr	r1, .LCPI0_170
	mov	r3, r5
.LPC0_169:
	add	r0, pc, r0
.LPC0_170:
	add	r1, pc, r1
	bl	getaddrinfo
	mov	r1, r0
	ldr	r0, .LCPI0_171
.LPC0_171:
	add	r0, pc, r0
	bl	printf
	ldr	r5, [sp, #264]
	cmp	r5, #0
	beq	.LBB0_236
@ %bb.233:
	ldr	r4, .LCPI0_172
.LPC0_172:
	add	r4, pc, r4
.LBB0_234:                              @ =>This Inner Loop Header: Depth=1
	ldmib	r5, {r1, r2, r3}
	ldr	r0, [r5, #16]
	str	r0, [sp]
	mov	r0, r4
	bl	printf
	ldr	r5, [r5, #28]
	cmp	r5, #0
	bne	.LBB0_234
@ %bb.235:
	ldr	r8, [sp, #264]
.LBB0_236:
	mov	r0, r8
	bl	freeaddrinfo
	mov	r0, #1
	add	r2, sp, #16
	str	r0, [sp, #24]
	add	r3, sp, #264
	str	r0, [sp, #16]
	mov	r0, #0
	ldr	r1, .LCPI0_173
	mov	r4, #0
.LPC0_173:
	add	r1, pc, r1
	bl	getaddrinfo
	ldr	r5, [sp, #264]
	cmp	r5, #0
	beq	.LBB0_240
@ %bb.237:
	ldr	r4, .LCPI0_174
.LPC0_174:
	add	r4, pc, r4
.LBB0_238:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r5, #20]
	ldr	r1, [r5, #4]
	ldrh	r0, [r0, #2]
	rev16	r2, r0
	mov	r0, r4
	bl	printf
	ldr	r5, [r5, #28]
	cmp	r5, #0
	bne	.LBB0_238
@ %bb.239:
	ldr	r4, [sp, #264]
.LBB0_240:
	mov	r0, r4
	bl	freeaddrinfo
	add	r2, sp, #16
	add	r3, sp, #264
	mov	r0, #0
	mov	r1, #0
	bl	getaddrinfo
	bl	gai_strerror
	bl	puts
	ldr	r0, .LCPI0_175
.LPC0_175:
	add	r0, pc, r0
	bl	gethostbyname
	ldr	r1, [r0]
	ldrd	r2, r3, [r0, #8]
	ldr	r0, .LCPI0_176
.LPC0_176:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_177
	mov	r1, #2
.LPC0_177:
	add	r0, pc, r0
	bl	open
	mov	r1, #1
	bl	listen
	cmn	r0, #1
	ble	.LBB0_245
@ %bb.241:
	mov	r2, r0
	ldr	r0, .LCPI0_189
.LPC0_189:
	add	r0, pc, r0
	b	.LBB0_246
	.p2align	2
@ %bb.242:
.LCPI0_289:
	.long	.L.str.113-(.LPC0_92+8)
	.p2align	2
@ %bb.243:
.LCPI0_290:
	.long	.L.str.45-(.LPC0_94+8)
	.p2align	2
@ %bb.244:
.LCPI0_291:
	.long	.L.str.32-(.LPC0_95+8)
	.p2align	2
.LBB0_245:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_178
.LPC0_178:
	add	r0, pc, r0
.LBB0_246:
	ldr	r1, .LCPI0_190
.LPC0_190:
	add	r1, pc, r1
	bl	printf
	mov	r0, #77
	mov	r1, #1
	mov	r2, #0
	bl	socket
	cmn	r0, #1
	ble	.LBB0_251
@ %bb.247:
	mov	r2, r0
	ldr	r0, .LCPI0_192
.LPC0_192:
	add	r0, pc, r0
	b	.LBB0_252
	.p2align	2
@ %bb.248:
.LCPI0_292:
	.long	.L.str.114-(.LPC0_97+8)
	.p2align	2
@ %bb.249:
.LCPI0_293:
	.long	.L.str.113-(.LPC0_96+8)
	.p2align	2
@ %bb.250:
.LCPI0_294:
	.long	.L.str.50-(.LPC0_98+8)
	.p2align	2
.LBB0_251:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_191
.LPC0_191:
	add	r0, pc, r0
.LBB0_252:
	ldr	r1, .LCPI0_193
.LPC0_193:
	add	r1, pc, r1
	bl	printf
	mov	r0, #2
	mov	r1, #1
	mov	r2, #17
	bl	socket
	cmn	r0, #1
	ble	.LBB0_257
@ %bb.253:
	mov	r2, r0
	ldr	r0, .LCPI0_195
.LPC0_195:
	add	r0, pc, r0
	b	.LBB0_258
	.p2align	2
@ %bb.254:
.LCPI0_295:
	.long	.L.str.114-(.LPC0_100+8)
	.p2align	2
@ %bb.255:
.LCPI0_296:
	.long	.L.str.113-(.LPC0_99+8)
	.p2align	2
@ %bb.256:
.LCPI0_297:
	.long	.L.str.51-(.LPC0_101+8)
	.p2align	2
.LBB0_257:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_194
.LPC0_194:
	add	r0, pc, r0
.LBB0_258:
	ldr	r1, .LCPI0_196
.LPC0_196:
	add	r1, pc, r1
	bl	printf
	mov	r0, #2
	mov	r1, #1
	mov	r2, #0
	bl	socket
	mov	r4, r0
	mov	r0, #99
	mov	r1, #0
	mov	r2, #0
	bl	connect
	cmn	r0, #1
	ble	.LBB0_260
@ %bb.259:
	mov	r2, r0
	ldr	r0, .LCPI0_198
.LPC0_198:
	add	r0, pc, r0
	b	.LBB0_261
.LBB0_260:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_197
.LPC0_197:
	add	r0, pc, r0
.LBB0_261:
	ldr	r1, .LCPI0_199
.LPC0_199:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	bl	close
	mov	r0, #0
	add	sp, sp, #228
	add	sp, sp, #5120
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.262:
.LCPI0_298:
	.long	.L.str.114-(.LPC0_103+8)
	.p2align	2
@ %bb.263:
.LCPI0_299:
	.long	.L.str.113-(.LPC0_102+8)
	.p2align	2
@ %bb.264:
.LCPI0_300:
	.long	.L.str.52-(.LPC0_104+8)
	.p2align	2
@ %bb.265:
.LCPI0_301:
	.long	.L.str.114-(.LPC0_106+8)
	.p2align	2
.LBB0_266:
	mov	r0, #2
	mov	r1, #1
	mov	r2, #0
	bl	socket
	add	r1, sp, #16
	mov	r2, #16
	mov	r4, r0
	bl	connect
	cmp	r0, #0
	bne	.LBB0_281
@ %bb.267:
	ldr	r1, .LCPI0_8
	mov	r0, r4
.LPC0_8:
	add	r1, pc, r1
	bl	fdopen
	ldr	r1, .LCPI0_9
	mov	r4, r0
	ldr	r2, .LCPI0_10
.LPC0_9:
	add	r1, pc, r1
.LPC0_10:
	add	r2, pc, r2
	bl	fprintf
	mov	r0, r4
	bl	fflush
	add	r0, sp, #344
	mov	r1, #64
	mov	r2, r4
	bl	fgets
	cmp	r0, #0
	beq	.LBB0_270
@ %bb.268:
	ldr	r5, .LCPI0_11
	add	r6, sp, #344
.LPC0_11:
	add	r5, pc, r5
.LBB0_269:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	bl	printf
	mov	r0, r6
	mov	r1, #64
	mov	r2, r4
	bl	fgets
	cmp	r0, #0
	bne	.LBB0_269
.LBB0_270:
	ldr	r0, [r7]
	bl	fflush
	mov	r0, #7
	bl	_exit
	.p2align	2
@ %bb.271:
.LCPI0_302:
	.long	.L.str.113-(.LPC0_105+8)
	.p2align	2
@ %bb.272:
.LCPI0_303:
	.long	.L.str.53-(.LPC0_107+8)
	.p2align	2
@ %bb.273:
.LCPI0_304:
	.long	.L.str.54-(.LPC0_108+8)
	.p2align	2
@ %bb.274:
.LCPI0_305:
	.long	.L.str.55-(.LPC0_109+8)
	.p2align	2
.LBB0_275:
	ldr	r0, [sp, #16]
	bl	close
	mov	r0, #0
	movw	r1, #5000
.LBB0_276:                              @ =>This Inner Loop Header: Depth=1
	rsb	r2, r0, r0, lsl #3
	strb	r2, [r9, r0]
	add	r0, r0, #1
	cmp	r0, r1
	bne	.LBB0_276
@ %bb.277:
	mov	r5, #100
	add	r4, sp, #344
	movw	r6, #5000
.LBB0_278:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #20]
	mov	r1, r4
	movw	r2, #5000
	bl	write
	cmp	r0, r6
	bne	.LBB0_281
@ %bb.279:                              @   in Loop: Header=BB0_278 Depth=1
	subs	r5, r5, #1
	bne	.LBB0_278
@ %bb.280:
	mov	r0, #0
	bl	_exit
.LBB0_281:
	mov	r0, #1
	bl	_exit
	.p2align	2
@ %bb.282:
.LCPI0_8:
	.long	.L.str.8-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.9-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.10-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.11-(.LPC0_11+8)
.LCPI0_110:
	.long	.L.str.113-(.LPC0_110+8)
.LCPI0_111:
	.long	.L.str.114-(.LPC0_111+8)
.LCPI0_112:
	.long	.L.str.56-(.LPC0_112+8)
.LCPI0_113:
	.long	.L.str.113-(.LPC0_113+8)
.LCPI0_114:
	.long	.L.str.114-(.LPC0_114+8)
.LCPI0_115:
	.long	.L.str.57-(.LPC0_115+8)
.LCPI0_116:
	.long	.L.str.58-(.LPC0_116+8)
.LCPI0_117:
	.long	.L.str.59-(.LPC0_117+8)
.LCPI0_118:
	.long	.L.str.113-(.LPC0_118+8)
.LCPI0_119:
	.long	.L.str.114-(.LPC0_119+8)
.LCPI0_120:
	.long	.L.str.60-(.LPC0_120+8)
.LCPI0_121:
	.long	.L.str.113-(.LPC0_121+8)
.LCPI0_122:
	.long	.L.str.114-(.LPC0_122+8)
.LCPI0_123:
	.long	.L.str.16-(.LPC0_123+8)
.LCPI0_124:
	.long	.L.str.61-(.LPC0_124+8)
.LCPI0_125:
	.long	.L.str.113-(.LPC0_125+8)
.LCPI0_126:
	.long	.L.str.114-(.LPC0_126+8)
.LCPI0_127:
	.long	.L.str.5-(.LPC0_127+8)
.LCPI0_128:
	.long	.L.str.62-(.LPC0_128+8)
.LCPI0_129:
	.long	.L.str.113-(.LPC0_129+8)
.LCPI0_130:
	.long	.L.str.114-(.LPC0_130+8)
.LCPI0_131:
	.long	.L.str.63-(.LPC0_131+8)
.LCPI0_132:
	.long	.L.str.113-(.LPC0_132+8)
.LCPI0_133:
	.long	.L.str.114-(.LPC0_133+8)
.LCPI0_134:
	.long	.L.str.47-(.LPC0_134+8)
.LCPI0_135:
	.long	.L.str.64-(.LPC0_135+8)
.LCPI0_136:
	.long	.L.str.113-(.LPC0_136+8)
.LCPI0_137:
	.long	.L.str.114-(.LPC0_137+8)
.LCPI0_138:
	.long	.L.str.65-(.LPC0_138+8)
.LCPI0_139:
	.long	.L.str.113-(.LPC0_139+8)
.LCPI0_140:
	.long	.L.str.114-(.LPC0_140+8)
.LCPI0_141:
	.long	.L.str.66-(.LPC0_141+8)
.LCPI0_142:
	.long	.L.str.113-(.LPC0_142+8)
.LCPI0_143:
	.long	.L.str.114-(.LPC0_143+8)
.LCPI0_144:
	.long	.L.str.67-(.LPC0_144+8)
.LCPI0_145:
	.long	.L.str.113-(.LPC0_145+8)
.LCPI0_146:
	.long	.L.str.114-(.LPC0_146+8)
.LCPI0_147:
	.long	.L.str.68-(.LPC0_147+8)
.LCPI0_148:
	.long	.L.str.113-(.LPC0_148+8)
.LCPI0_149:
	.long	.L.str.114-(.LPC0_149+8)
.LCPI0_150:
	.long	.L.str.69-(.LPC0_150+8)
.LCPI0_151:
	.long	.L.str.70-(.LPC0_151+8)
.LCPI0_152:
	.long	.L.str.71-(.LPC0_152+8)
.LCPI0_153:
	.long	.L.str.113-(.LPC0_153+8)
.LCPI0_154:
	.long	.L.str.114-(.LPC0_154+8)
.LCPI0_155:
	.long	.L.str.72-(.LPC0_155+8)
.LCPI0_156:
	.long	.L.str.113-(.LPC0_156+8)
.LCPI0_157:
	.long	.L.str.114-(.LPC0_157+8)
.LCPI0_158:
	.long	.L.str.73-(.LPC0_158+8)
.LCPI0_159:
	.long	.L.str.113-(.LPC0_159+8)
.LCPI0_160:
	.long	.L.str.98-(.LPC0_160+8)
.LCPI0_161:
	.long	.L.str.114-(.LPC0_161+8)
.LCPI0_162:
	.long	.L.str.98-(.LPC0_162+8)
.LCPI0_163:
	.long	.L.str.99-(.LPC0_163+8)
.LCPI0_164:
	.long	.L.str.100-(.LPC0_164+8)
.LCPI0_165:
	.long	.L.str.101-(.LPC0_165+8)
.LCPI0_166:
	.long	.L.str.102-(.LPC0_166+8)
.LCPI0_167:
	.long	.L.str.104-(.LPC0_167+8)
.LCPI0_168:
	.long	.L.str.100-(.LPC0_168+8)
.LCPI0_169:
	.long	.L.str.106-(.LPC0_169+8)
.LCPI0_170:
	.long	.L.str.107-(.LPC0_170+8)
.LCPI0_171:
	.long	.L.str.105-(.LPC0_171+8)
.LCPI0_172:
	.long	.L.str.108-(.LPC0_172+8)
.LCPI0_173:
	.long	.L.str.109-(.LPC0_173+8)
.LCPI0_174:
	.long	.L.str.110-(.LPC0_174+8)
.LCPI0_175:
	.long	.L.str.111-(.LPC0_175+8)
.LCPI0_176:
	.long	.L.str.112-(.LPC0_176+8)
.LCPI0_177:
	.long	.L.str-(.LPC0_177+8)
.LCPI0_178:
	.long	.L.str.113-(.LPC0_178+8)
.LCPI0_179:
	.long	.L.str.74-(.LPC0_179+8)
.LCPI0_180:
	.long	.L.str.75-(.LPC0_180+8)
.LCPI0_181:
	.long	.L.str.81-(.LPC0_181+8)
.LCPI0_182:
	.long	.L.str.76-(.LPC0_182+8)
.LCPI0_183:
	.long	.L.str.77-(.LPC0_183+8)
.LCPI0_184:
	.long	.L.str.78-(.LPC0_184+8)
.LCPI0_185:
	.long	.L.str.79-(.LPC0_185+8)
.LCPI0_186:
	.long	.L.str.80-(.LPC0_186+8)
.LCPI0_187:
	.long	.L__const._ZL5namesv.v6-(.LPC0_187+8)
.LCPI0_188:
	.long	.L.str.97-(.LPC0_188+8)
.LCPI0_189:
	.long	.L.str.114-(.LPC0_189+8)
.LCPI0_190:
	.long	.L.str.1-(.LPC0_190+8)
.LCPI0_191:
	.long	.L.str.113-(.LPC0_191+8)
.LCPI0_192:
	.long	.L.str.114-(.LPC0_192+8)
.LCPI0_193:
	.long	.L.str.2-(.LPC0_193+8)
.LCPI0_194:
	.long	.L.str.113-(.LPC0_194+8)
.LCPI0_195:
	.long	.L.str.114-(.LPC0_195+8)
.LCPI0_196:
	.long	.L.str.3-(.LPC0_196+8)
.LCPI0_197:
	.long	.L.str.113-(.LPC0_197+8)
.LCPI0_198:
	.long	.L.str.114-(.LPC0_198+8)
.LCPI0_199:
	.long	.L.str.4-(.LPC0_199+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"/dev/null"
	.size	.L.str, 10

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"no socket"
	.size	.L.str.1, 10

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"family"
	.size	.L.str.2, 7

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"protocol"
	.size	.L.str.3, 9

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"bad number"
	.size	.L.str.4, 11

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"bind"
	.size	.L.str.5, 5

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"listen"
	.size	.L.str.6, 7

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"named %d %s %d\n"
	.size	.L.str.7, 16

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"r+"
	.size	.L.str.8, 3

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"GET /%s\n"
	.size	.L.str.9, 9

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"hello"
	.size	.L.str.10, 6

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"child: %s"
	.size	.L.str.11, 10

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"from %s %d\n"
	.size	.L.str.12, 12

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"server: %ld %s"
	.size	.L.str.13, 15

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"one\ntwo\n"
	.size	.L.str.14, 9

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"shutdown %d left %d\n"
	.size	.L.str.15, 21

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"end"
	.size	.L.str.16, 4

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"refused"
	.size	.L.str.17, 8

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"nobody"
	.size	.L.str.18, 7

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"taken"
	.size	.L.str.19, 6

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"under way"
	.size	.L.str.20, 10

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"poll %d %x %x\n"
	.size	.L.str.21, 15

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"error %d\n"
	.size	.L.str.22, 10

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"nothing yet"
	.size	.L.str.23, 12

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"cloexec %d\n"
	.size	.L.str.24, 12

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"too late"
	.size	.L.str.25, 9

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"abcdef"
	.size	.L.str.26, 7

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"peek"
	.size	.L.str.27, 5

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"whole"
	.size	.L.str.28, 6

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"%.6s\n"
	.size	.L.str.29, 6

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"poll %d"
	.size	.L.str.30, 8

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	" %x\n"
	.size	.L.str.31, 5

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"x"
	.size	.L.str.32, 2

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"broken"
	.size	.L.str.33, 7

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"kind %d listens %d\n"
	.size	.L.str.34, 20

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"no delay %d\n"
	.size	.L.str.35, 13

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"sendto"
	.size	.L.str.36, 7

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"ping!"
	.size	.L.str.37, 6

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"empty"
	.size	.L.str.38, 6

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.zero	1
	.size	.L.str.39, 1

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"cut"
	.size	.L.str.40, 4

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"%s from %s\n"
	.size	.L.str.41, 12

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"none"
	.size	.L.str.42, 5

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"reply"
	.size	.L.str.43, 6

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"pong"
	.size	.L.str.44, 5

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"got"
	.size	.L.str.45, 4

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"unconnected"
	.size	.L.str.46, 12

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"connect"
	.size	.L.str.47, 8

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"send"
	.size	.L.str.48, 5

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"xyz"
	.size	.L.str.49, 4

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"gone"
	.size	.L.str.50, 5

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"pair"
	.size	.L.str.51, 5

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"sendmsg"
	.size	.L.str.52, 8

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"recvmsg"
	.size	.L.str.53, 8

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"rights %d %c\n"
	.size	.L.str.54, 14

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"through"
	.size	.L.str.55, 8

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"pipe"
	.size	.L.str.56, 5

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"closed"
	.size	.L.str.57, 7

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"peer %d\n"
	.size	.L.str.58, 9

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"socket %d\n"
	.size	.L.str.59, 11

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"seek"
	.size	.L.str.60, 5

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"/tmp/lasm-socket-%d"
	.size	.L.str.61, 20

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"file %d\n"
	.size	.L.str.62, 9

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"too early"
	.size	.L.str.63, 10

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"over a file"
	.size	.L.str.64, 12

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"select"
	.size	.L.str.65, 7

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"read"
	.size	.L.str.66, 5

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"in use"
	.size	.L.str.67, 7

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"unlinked"
	.size	.L.str.68, 9

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"packets"
	.size	.L.str.69, 8

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"first"
	.size	.L.str.70, 6

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"second"
	.size	.L.str.71, 7

	.type	.L.str.72,%object               @ @.str.72
.L.str.72:
	.asciz	"one"
	.size	.L.str.72, 4

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"two"
	.size	.L.str.73, 4

	.type	.L.str.74,%object               @ @.str.74
.L.str.74:
	.asciz	"much %ld wrong %ld\n"
	.size	.L.str.74, 20

	.type	.L.str.75,%object               @ @.str.75
.L.str.75:
	.asciz	"1.2.3.4"
	.size	.L.str.75, 8

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	"1.2.3"
	.size	.L.str.76, 6

	.type	.L.str.77,%object               @ @.str.77
.L.str.77:
	.asciz	"01.2.3.4"
	.size	.L.str.77, 9

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"256.1.1.1"
	.size	.L.str.78, 10

	.type	.L.str.79,%object               @ @.str.79
.L.str.79:
	.asciz	"1.2.3.4x"
	.size	.L.str.79, 9

	.type	.L.str.80,%object               @ @.str.80
.L.str.80:
	.asciz	"0.0.0.0"
	.size	.L.str.80, 8

	.type	.L.str.81,%object               @ @.str.81
.L.str.81:
	.asciz	"%s %d %08x %d %08x\n"
	.size	.L.str.81, 20

	.type	.L.str.82,%object               @ @.str.82
.L.str.82:
	.asciz	"::"
	.size	.L.str.82, 3

	.type	.L.str.83,%object               @ @.str.83
.L.str.83:
	.asciz	"::1"
	.size	.L.str.83, 4

	.type	.L.str.84,%object               @ @.str.84
.L.str.84:
	.asciz	"1::"
	.size	.L.str.84, 4

	.type	.L.str.85,%object               @ @.str.85
.L.str.85:
	.asciz	"2001:db8::ff00:42:8329"
	.size	.L.str.85, 23

	.type	.L.str.86,%object               @ @.str.86
.L.str.86:
	.asciz	"::ffff:1.2.3.4"
	.size	.L.str.86, 15

	.type	.L.str.87,%object               @ @.str.87
.L.str.87:
	.asciz	"1:2:3:4:5:6:7:8"
	.size	.L.str.87, 16

	.type	.L.str.88,%object               @ @.str.88
.L.str.88:
	.asciz	"1:0:0:2:0:0:0:3"
	.size	.L.str.88, 16

	.type	.L.str.89,%object               @ @.str.89
.L.str.89:
	.asciz	"1:2:3:4:5:6:7"
	.size	.L.str.89, 14

	.type	.L.str.90,%object               @ @.str.90
.L.str.90:
	.asciz	"1::2::3"
	.size	.L.str.90, 8

	.type	.L.str.91,%object               @ @.str.91
.L.str.91:
	.asciz	":1"
	.size	.L.str.91, 3

	.type	.L.str.92,%object               @ @.str.92
.L.str.92:
	.asciz	"1:"
	.size	.L.str.92, 3

	.type	.L.str.93,%object               @ @.str.93
.L.str.93:
	.asciz	"12345::"
	.size	.L.str.93, 8

	.type	.L.str.94,%object               @ @.str.94
.L.str.94:
	.asciz	"::1.2.3.4"
	.size	.L.str.94, 10

	.type	.L.str.95,%object               @ @.str.95
.L.str.95:
	.asciz	"1:2:3:4:5:6:7::"
	.size	.L.str.95, 16

	.type	.L.str.96,%object               @ @.str.96
.L.str.96:
	.asciz	"fe80::1%lo"
	.size	.L.str.96, 11

	.type	.L__const._ZL5namesv.v6,%object @ @__const._ZL5namesv.v6
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.L__const._ZL5namesv.v6:
	.long	.L.str.82
	.long	.L.str.83
	.long	.L.str.84
	.long	.L.str.85
	.long	.L.str.86
	.long	.L.str.87
	.long	.L.str.88
	.long	.L.str.89
	.long	.L.str.90
	.long	.L.str.91
	.long	.L.str.92
	.long	.L.str.93
	.long	.L.str.94
	.long	.L.str.95
	.long	.L.str.96
	.size	.L__const._ZL5namesv.v6, 60

	.type	.L.str.97,%object               @ @.str.97
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.97:
	.asciz	"%s %d %s\n"
	.size	.L.str.97, 10

	.type	.L.str.98,%object               @ @.str.98
.L.str.98:
	.asciz	"room"
	.size	.L.str.98, 5

	.type	.L.str.99,%object               @ @.str.99
.L.str.99:
	.asciz	"localhost"
	.size	.L.str.99, 10

	.type	.L.str.100,%object              @ @.str.100
.L.str.100:
	.asciz	"80"
	.size	.L.str.100, 3

	.type	.L.str.101,%object              @ @.str.101
.L.str.101:
	.asciz	"info %d\n"
	.size	.L.str.101, 9

	.type	.L.str.102,%object              @ @.str.102
.L.str.102:
	.asciz	"%d %d %d %s %s %d\n"
	.size	.L.str.102, 19

	.type	.L.str.104,%object              @ @.str.104
.L.str.104:
	.asciz	"example"
	.size	.L.str.104, 8

	.type	.L.str.105,%object              @ @.str.105
.L.str.105:
	.asciz	"%d\n"
	.size	.L.str.105, 4

	.type	.L.str.106,%object              @ @.str.106
.L.str.106:
	.asciz	"10.1.2.3"
	.size	.L.str.106, 9

	.type	.L.str.107,%object              @ @.str.107
.L.str.107:
	.asciz	"1234"
	.size	.L.str.107, 5

	.type	.L.str.108,%object              @ @.str.108
.L.str.108:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.108, 13

	.type	.L.str.109,%object              @ @.str.109
.L.str.109:
	.asciz	"8080"
	.size	.L.str.109, 5

	.type	.L.str.110,%object              @ @.str.110
.L.str.110:
	.asciz	"%d %d\n"
	.size	.L.str.110, 7

	.type	.L.str.111,%object              @ @.str.111
.L.str.111:
	.asciz	"127.0.0.1"
	.size	.L.str.111, 10

	.type	.L.str.112,%object              @ @.str.112
.L.str.112:
	.asciz	"%s %d %d\n"
	.size	.L.str.112, 10

	.type	.L.str.113,%object              @ @.str.113
.L.str.113:
	.asciz	"%s: %s\n"
	.size	.L.str.113, 8

	.type	.L.str.114,%object              @ @.str.114
.L.str.114:
	.asciz	"%s: %ld\n"
	.size	.L.str.114, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
