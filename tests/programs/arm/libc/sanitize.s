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
	.file	"sanitize.c"
	.text
	.align	1
	.p2align 2,,3
	.global	takes
	.syntax unified
	.thumb
	.thumb_func
	.type	takes, %function
takes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r1, lr
	ldr	r4, .L4
	mov	r5, lr
.LPIC0:
	add	r4, pc
	mov	r0, r4
	bl	__cyg_profile_func_enter(PLT)
	mov	r0, r4
	mov	r1, r5
	bl	__cyg_profile_func_exit(PLT)
	movs	r0, #1
	pop	{r3, r4, r5, pc}
.L5:
	.align	2
.L4:
	.word	takes-(.LPIC0+4)
	.size	takes, .-takes
	.align	1
	.p2align 2,,3
	.global	beyond
	.syntax unified
	.thumb
	.thumb_func
	.type	beyond, %function
beyond:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, .L16
	mov	r1, lr
	mov	r5, lr
.LPIC2:
	add	r0, pc
	bl	__cyg_profile_func_enter(PLT)
	cmp	r4, #4
	bcs	.L14
.L7:
	ldr	r3, .L16+4
	lsls	r6, r4, #2
	adds	r2, r6, #4
.LPIC4:
	add	r3, pc
	cmp	r2, #16
	add	r3, r3, r6
	bhi	.L15
.L8:
	ldr	r3, .L16+8
	cmp	r6, #0
.LPIC7:
	add	r3, pc
	add	r2, r3, r6
	blt	.L10
	cmp	r2, r3
	bcc	.L12
.L11:
	ldr	r2, .L16+12
	mov	r1, r5
	ldr	r3, .L16+16
.LPIC10:
	add	r2, pc
	ldr	r0, .L16+20
.LPIC11:
	add	r3, pc
.LPIC12:
	add	r0, pc
	ldr	r2, [r2, r4, lsl #2]
	mov	r6, r2
	asrs	r7, r2, #31
	strd	r6, [r3]
	pop	{r3, r4, r5, r6, r7, lr}
	b	__cyg_profile_func_exit(PLT)
.L10:
	cmp	r2, r3
	bls	.L11
.L12:
	ldr	r3, .L16+24
	ldr	r1, .L16+28
.LPIC9:
	add	r3, pc
.LPIC8:
	add	r1, pc
	add	r0, r3, #40
	bl	__ubsan_handle_pointer_overflow(PLT)
	b	.L11
.L15:
	cmn	r3, r2
	bcs	.L8
	ldr	r2, .L16+32
	mov	r1, r3
.LPIC6:
	add	r2, pc
	add	r0, r2, #20
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	b	.L8
.L14:
	ldr	r0, .L16+36
	mov	r1, r4
.LPIC3:
	add	r0, pc
	bl	__ubsan_handle_out_of_bounds(PLT)
	b	.L7
.L17:
	.align	2
.L16:
	.word	beyond-(.LPIC2+4)
	.word	.LANCHOR1-(.LPIC4+4)
	.word	.LANCHOR1-(.LPIC7+4)
	.word	.LANCHOR1-(.LPIC10+4)
	.word	.LANCHOR2-(.LPIC11+4)
	.word	beyond-(.LPIC12+4)
	.word	.LANCHOR0-(.LPIC9+4)
	.word	.LANCHOR1-(.LPIC8+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LANCHOR0-(.LPIC3+4)
	.size	beyond, .-beyond
	.align	1
	.p2align 2,,3
	.global	gives
	.syntax unified
	.thumb
	.thumb_func
	.type	gives, %function
gives:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r1, lr
	ldr	r5, .L22
	mov	r6, lr
	mov	r4, r0
.LPIC13:
	add	r5, pc
	mov	r0, r5
	bl	__cyg_profile_func_enter(PLT)
	mov	r1, r6
	mov	r0, r5
	bl	__cyg_profile_func_exit(PLT)
	cbz	r4, .L21
.L19:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L21:
	ldr	r1, .L22+4
	ldr	r3, .L22+8
.LPIC15:
	add	r1, pc
.LPIC16:
	add	r3, pc
	adds	r1, r1, #52
	add	r0, r3, #8
	bl	__ubsan_handle_nonnull_return_v1(PLT)
	b	.L19
.L23:
	.align	2
.L22:
	.word	gives-(.LPIC13+4)
	.word	.LANCHOR0-(.LPIC15+4)
	.word	.LANCHOR2-(.LPIC16+4)
	.size	gives, .-gives
	.global	__aeabi_d2lz
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%s\012\000"
	.align	2
.LC1:
	.ascii	": runtime error: \000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 336
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r1, lr
	ldr	r0, .L164+32
	vpush.64	{d8}
	sub	sp, sp, #340
	add	r7, sp, #0
	add	r9, r7, #72
.LPIC17:
	add	r0, pc
	mov	r10, lr
	bl	__cyg_profile_func_enter(PLT)
	mov	r0, r9
	bl	pipe(PLT)
	movs	r1, #2
	ldr	r0, [r9, #4]
	bl	dup2(PLT)
	ldr	r0, [r9, #4]
	bl	close(PLT)
	ldr	r2, .L164+36
	ldr	r3, .L164+40
.LPIC18:
	add	r2, pc
.LPIC19:
	add	r3, pc
	ldr	r6, [r2, #20]
	ldr	r1, [r3, #16]
	adds	r4, r1, #1
	bvs	.L122
.L25:
	ldr	r1, .L164+44
	mov	r2, r4
	asrs	r3, r4, #31
.LPIC21:
	add	r1, pc
	strd	r2, [r1]
	ldr	r3, .L164+48
.LPIC22:
	add	r3, pc
	ldr	r1, [r3, #20]
	ldr	r2, [r3, #16]
	smull	r5, r3, r1, r2
	asrs	r4, r5, #31
	cmp	r4, r3
	bne	.L123
.L27:
	ldr	r2, .L164+52
	mov	r1, r4
	ldr	r3, .L164+56
	mov	r0, r5
.LPIC25:
	add	r2, pc
.LPIC26:
	add	r3, pc
	strd	r0, [r2]
	ldr	r1, [r3, #24]
	subs	r4, r1, #1
	bvs	.L124
.L29:
	ldr	r1, .L164+60
	asrs	r3, r4, #31
	mov	r2, r4
.LPIC28:
	add	r1, pc
	strd	r2, [r1]
	ldr	r3, .L164+64
.LPIC29:
	add	r3, pc
	ldr	r1, [r3, #24]
	rsbs	r4, r1, #0
	bvs	.L125
.L31:
	ldr	r1, .L164+68
	asrs	r3, r4, #31
	mov	r2, r4
.LPIC31:
	add	r1, pc
	strd	r2, [r1]
	movs	r1, #1
	ldr	r3, .L164+72
.LPIC32:
	add	r3, pc
	ldr	r4, [r3, #28]
	rsb	r3, r4, #31
	lsr	r3, r1, r3
	ands	r3, r3, r1
	cmp	r4, #31
	it	hi
	orrhi	r3, r3, #1
	cmp	r3, #0
	bne	.L126
.L33:
	ldr	r5, .L164+76
	movs	r1, #1
	ldr	r0, .L164+80
.LPIC34:
	add	r5, pc
	lsl	r4, r1, r4
.LPIC35:
	add	r0, pc
	mov	r2, r4
	asrs	r3, r4, #31
	strd	r2, [r5]
	ldr	r4, [r0, #20]
	rsb	r3, r4, #31
	lsr	r3, r1, r3
	ands	r3, r3, r1
	cmp	r4, #31
	it	hi
	orrhi	r3, r3, #1
	cmp	r3, #0
	bne	.L127
.L34:
	movs	r3, #1
	lsls	r3, r3, r4
	mov	r0, r3
	asrs	r1, r3, #31
	ldr	r3, .L164+84
.LPIC37:
	add	r3, pc
	strd	r0, [r3]
	ldr	r3, .L164+88
.LPIC38:
	add	r3, pc
	ldr	r4, [r3, #20]
	lsrs	r3, r4, #29
	bne	.L128
.L35:
	ldr	r1, .L164+92
	lsls	r4, r4, #2
	mov	r2, r4
.LPIC40:
	add	r1, pc
	asrs	r3, r4, #31
	strd	r2, [r1]
	ldr	r3, .L164+96
.LPIC41:
	add	r3, pc
	ldr	r4, [r3, #16]
	lsrs	r3, r4, #30
	bne	.L129
.L36:
	ldr	r1, .L164+100
	lsls	r4, r4, #1
	mov	r2, r4
.LPIC43:
	add	r1, pc
	asrs	r3, r4, #31
	strd	r2, [r1]
	ldr	r3, .L164+104
.LPIC44:
	add	r3, pc
	ldr	r1, [r3, #28]
	adds	r8, r1, r1
	asr	r3, r1, #31
	adcs	r3, r3, r3
	cmp	r3, r8, asr #31
	bne	.L130
.L37:
	ldr	r3, .L164+108
	cmp	r8, #63
.LPIC46:
	add	r3, pc
	ldrd	r4, [r3, #32]
	bhi	.L131
.L39:
	ldr	r0, .L164+112
	rsb	lr, r8, #32
	ldr	r1, .L164+116
	sub	ip, r8, #32
.LPIC48:
	add	r0, pc
	lsl	lr, r5, lr
	lsr	r2, r4, r8
.LPIC49:
	add	r1, pc
	lsr	ip, r5, ip
	orr	r2, r2, lr
	lsr	r3, r5, r8
	orr	r2, r2, ip
	strd	r2, [r0]
	ldrd	r2, [r1, #40]
	subs	r5, r2, #1
	sbcs	r4, r3, #0
	bvs	.L132
.L40:
	ldr	r1, .L164+120
	mov	r3, r4
	ldr	r4, .L164+124
	mov	r2, r5
.LPIC51:
	add	r1, pc
.LPIC52:
	add	r4, pc
	strd	r2, [r1]
	ldr	r0, [r4, #48]
	bl	beyond(PLT)
	ldr	r0, [r4, #48]
	bl	beyond(PLT)
	ldr	r1, [r4, #48]
	subs	r5, r1, #5
	bvs	.L133
.L42:
	adds	r4, r5, #1
	bvs	.L134
.L44:
	cmp	r4, #0
	ble	.L135
.L46:
	lsl	r8, r4, #2
	add	r3, r8, #7
	bic	r3, r3, #7
	sub	sp, sp, r3
	mov	r5, sp
	cmp	r4, #0
	beq	.L136
.L47:
	cmp	r5, #0
	beq	.L137
.L48:
	cmp	r8, #4
	bcc	.L138
.L49:
	ldr	r3, .L164+128
	movs	r2, #1
	str	r2, [r5]
.LPIC61:
	add	r3, pc
	ldr	r2, [r3, #48]
	cmp	r2, #5
	bgt	.L50
	ldr	r1, [r3, #48]
	subs	r4, r1, #5
	bvs	.L139
.L51:
	cmp	r4, #0
	ble	.L140
.L50:
	ldr	r4, .L164+132
	movs	r1, #2
	ldr	r5, .L164+136
.LPIC65:
	add	r4, pc
.LPIC66:
	add	r5, pc
	add	r0, r5, #400
	strb	r1, [r4, #24]
	bl	__ubsan_handle_load_invalid_value(PLT)
	ldr	r3, .L164+140
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4]
.LPIC68:
	add	r3, pc
	vldr.64	d6, .L164
	vldr.64	d7, .L164+8
	vldr.64	d8, [r3, #56]
	vcmp.f64	d8, d6
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d8, d7
	ite	le
	movle	r3, #1
	movgt	r3, #0
	vmrs	APSR_nzcv, FPSCR
	it	pl
	orrpl	r3, r3, #1
	cmp	r3, #0
	bne	.L141
.L53:
	vcvt.s32.f64	s15, d8
	vldr.64	d6, .L164+16
	vmov	r3, s15	@ int
	vldr.64	d7, .L164+24
	mov	r0, r3
	asrs	r1, r3, #31
	ldr	r3, .L164+144
.LPIC70:
	add	r3, pc
	strd	r0, [r3]
	ldr	r3, .L164+148
.LPIC71:
	add	r3, pc
	vldr.64	d8, [r3, #64]
	vcmp.f64	d8, d6
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d8, d7
	ite	le
	movle	r3, #1
	movgt	r3, #0
	vmrs	APSR_nzcv, FPSCR
	it	pl
	orrpl	r3, r3, #1
	cmp	r3, #0
	bne	.L142
.L54:
	vmov	r0, r1, d8
	bl	__aeabi_d2lz(PLT)
	ldr	r3, .L164+152
.LPIC73:
	add	r3, pc
	strd	r0, [r3]
	cmp	r6, #0
	beq	.L143
.L55:
	mov	r0, r6
	add	r8, r7, #47
	bl	takes(PLT)
	mov	r3, r0
	mov	r4, r0
	mov	r0, r6
	ldr	r6, .L164+156
	asrs	r5, r3, #31
.LPIC75:
	add	r6, pc
	strd	r4, [r6]
	movs	r4, #0
	bl	gives(PLT)
	movs	r1, #2
	subs	r2, r0, r4
	mov	r0, #1
	mov	r3, r4
	it	ne
	movne	r2, #1
	strd	r2, [r6]
	bl	dup2(PLT)
	movs	r3, #1
	str	r3, [r7, #20]
	ldr	r3, .L164+160
	mov	r5, r4
.LPIC81:
	add	r3, pc
	str	r3, [r7, #12]
	ldr	r3, .L164+164
.LPIC84:
	add	r3, pc
	str	r3, [r7, #8]
	ldr	r3, .L164+168
.LPIC95:
	add	r3, pc
	str	r3, [r7, #4]
.L56:
	ldr	r0, [r9]
	movs	r2, #1
	mov	r1, r8
	bl	read(PLT)
	cmp	r0, #1
	bne	.L144
	ldrb	r6, [r8]	@ zero_extendqisi2
	cmp	r6, #10
	beq	.L145
	cmp	r5, #0
	blt	.L56
	ldr	r3, [r7, #12]
	adds	r2, r3, r5
	bcs	.L146
.L66:
	ldr	r3, [r7, #8]
	adds	r3, r3, r5
	str	r3, [r7, #16]
	beq	.L147
.L67:
	add	fp, r5, #1
	cmp	fp, #18
	bhi	.L148
.L68:
	ldr	r3, [r7, #16]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L70
	ldr	r3, [r7, #20]
	cbz	r3, .L71
	cmp	r6, #120
	beq	.L149
.L71:
	cmp	r6, #39
	it	eq
	moveq	r5, #-1
	beq	.L56
	add	fp, r7, #80
.L80:
	adds	r3, r4, #1
	bvs	.L150
.L81:
	cmp	r4, #256
	bcs	.L151
.L83:
	adds	r2, r4, #1
	add	r1, fp, r4
	cmp	r2, #256
	bhi	.L152
.L84:
	add	r2, fp, r4
	cmp	r4, #0
	blt	.L86
	cmp	r2, fp
	bcc	.L88
.L87:
	strb	r6, [fp, r4]
	mov	r4, r3
	b	.L56
.L145:
	cmp	r4, #256
	bcs	.L153
.L58:
	add	fp, r7, #80
	adds	r3, r4, #1
	add	r1, fp, r4
	cmp	r3, #256
	bhi	.L154
.L59:
	add	r2, fp, r4
	cmp	r4, #0
	blt	.L61
	cmp	r2, fp
	bcc	.L63
.L62:
	ldr	r3, [r7, #20]
	movs	r2, #0
	strb	r2, [fp, r4]
	cmp	r4, r2
	ite	eq
	moveq	r3, #0
	andne	r3, r3, #1
	cbnz	r3, .L155
.L64:
	movs	r4, #0
	movs	r3, #1
	mov	r5, r4
	str	r3, [r7, #20]
	b	.L56
.L61:
	cmp	r2, fp
	bls	.L62
.L63:
	ldr	r0, .L164+172
	mov	r1, fp
.LPIC79:
	add	r0, pc
	add	r0, r0, #524
	bl	__ubsan_handle_pointer_overflow(PLT)
	b	.L62
.L70:
	ldr	r2, [r7, #4]
	adds	r2, r2, r5
	bcs	.L156
.L89:
	cmp	fp, #18
	bhi	.L157
.L90:
	cmp	r6, r3
	beq	.L158
	sub	r5, r6, #58
	clz	r5, r5
	lsrs	r5, r5, #5
	b	.L56
.L86:
	cmp	r2, fp
	bls	.L87
.L88:
	ldr	r0, .L164+176
	mov	r1, fp
	str	r3, [r7, #16]
.LPIC94:
	add	r0, pc
	add	r0, r0, #712
	bl	__ubsan_handle_pointer_overflow(PLT)
	ldr	r3, [r7, #16]
	b	.L87
.L144:
	ldr	r0, .L164+180
	mov	r1, r10
.LPIC100:
	add	r0, pc
	bl	__cyg_profile_func_exit(PLT)
	movs	r0, #0
	add	r7, r7, #340
	mov	sp, r7
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L155:
	ldr	r0, .L164+184
	mov	r1, fp
.LPIC80:
	add	r0, pc
	bl	printf(PLT)
	b	.L64
.L158:
	adds	r6, r5, #1
	bvs	.L159
	mov	r5, r6
	b	.L56
.L149:
	subs	r3, r4, #1
	bvs	.L160
.L72:
	cmp	r3, #256
	bcs	.L161
.L74:
	add	fp, r7, #80
	adds	r2, r3, #1
	add	r1, fp, r3
	cmp	r2, #256
	bhi	.L162
.L75:
	add	r2, fp, r3
	cmp	r3, #0
	bge	.L163
	cmp	r2, fp
	bhi	.L79
.L78:
	ldrb	r3, [fp, r3]	@ zero_extendqisi2
	subs	r3, r3, #48
	it	ne
	movne	r3, #1
	str	r3, [r7, #20]
	b	.L80
.L163:
	cmp	r2, fp
	bcs	.L78
.L79:
	ldr	r0, .L164+188
	mov	r1, fp
	str	r3, [r7, #20]
.LPIC90:
	add	r0, pc
	add	r0, r0, #644
	bl	__ubsan_handle_pointer_overflow(PLT)
	ldr	r3, [r7, #20]
	b	.L78
.L136:
	ldr	r0, .L164+192
	mov	r1, r4
.LPIC58:
	add	r0, pc
	add	r0, r0, #308
	bl	__ubsan_handle_out_of_bounds(PLT)
	b	.L47
.L154:
	cmn	r1, r3
	bcs	.L59
	ldr	r0, .L164+196
.LPIC78:
	add	r0, pc
	add	r0, r0, #504
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	b	.L59
.L153:
	ldr	r0, .L164+200
	mov	r1, r4
.LPIC77:
	add	r0, pc
	add	r0, r0, #484
	bl	__ubsan_handle_out_of_bounds(PLT)
	b	.L58
.L148:
	ldr	r3, [r7, #16]
	cmn	r3, fp
	bcs	.L68
	ldr	r0, .L164+204
	mov	r1, r3
.LPIC86:
	add	r0, pc
	add	r0, r0, #568
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	b	.L68
.L147:
	ldr	r0, .L164+208
	mov	r1, r3
.LPIC85:
	add	r0, pc
	add	r0, r0, #548
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	b	.L67
.L146:
	ldr	r0, .L164+212
	mov	r1, r3
.LPIC83:
	add	r0, pc
	add	r0, r0, #536
	bl	__ubsan_handle_pointer_overflow(PLT)
	b	.L66
.L137:
	ldr	r0, .L164+216
	mov	r1, r5
.LPIC59:
	add	r0, pc
	add	r0, r0, #328
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	b	.L48
.L165:
	.align	3
.L164:
	.word	2097152
	.word	-1042284544
	.word	0
	.word	1105199104
	.word	1
	.word	-1008730112
	.word	0
	.word	1138753536
	.word	main-(.LPIC17+4)
	.word	.LANCHOR2-(.LPIC18+4)
	.word	.LANCHOR1-(.LPIC19+4)
	.word	.LANCHOR2-(.LPIC21+4)
	.word	.LANCHOR1-(.LPIC22+4)
	.word	.LANCHOR2-(.LPIC25+4)
	.word	.LANCHOR1-(.LPIC26+4)
	.word	.LANCHOR2-(.LPIC28+4)
	.word	.LANCHOR1-(.LPIC29+4)
	.word	.LANCHOR2-(.LPIC31+4)
	.word	.LANCHOR1-(.LPIC32+4)
	.word	.LANCHOR2-(.LPIC34+4)
	.word	.LANCHOR1-(.LPIC35+4)
	.word	.LANCHOR2-(.LPIC37+4)
	.word	.LANCHOR1-(.LPIC38+4)
	.word	.LANCHOR2-(.LPIC40+4)
	.word	.LANCHOR1-(.LPIC41+4)
	.word	.LANCHOR2-(.LPIC43+4)
	.word	.LANCHOR1-(.LPIC44+4)
	.word	.LANCHOR1-(.LPIC46+4)
	.word	.LANCHOR2-(.LPIC48+4)
	.word	.LANCHOR1-(.LPIC49+4)
	.word	.LANCHOR2-(.LPIC51+4)
	.word	.LANCHOR1-(.LPIC52+4)
	.word	.LANCHOR1-(.LPIC61+4)
	.word	.LANCHOR2-(.LPIC65+4)
	.word	.LANCHOR0-(.LPIC66+4)
	.word	.LANCHOR1-(.LPIC68+4)
	.word	.LANCHOR2-(.LPIC70+4)
	.word	.LANCHOR1-(.LPIC71+4)
	.word	.LANCHOR2-(.LPIC73+4)
	.word	.LANCHOR2-(.LPIC75+4)
	.word	.LC1-(.LPIC81+4)
	.word	.LC1-(.LPIC84+4)
	.word	.LC1-(.LPIC95+4)
	.word	.LANCHOR0-(.LPIC79+4)
	.word	.LANCHOR0-(.LPIC94+4)
	.word	main-(.LPIC100+4)
	.word	.LC0-(.LPIC80+4)
	.word	.LANCHOR0-(.LPIC90+4)
	.word	.LANCHOR0-(.LPIC58+4)
	.word	.LANCHOR0-(.LPIC78+4)
	.word	.LANCHOR0-(.LPIC77+4)
	.word	.LANCHOR0-(.LPIC86+4)
	.word	.LANCHOR0-(.LPIC85+4)
	.word	.LANCHOR0-(.LPIC83+4)
	.word	.LANCHOR0-(.LPIC59+4)
.L152:
	cmn	r1, r2
	bcs	.L84
	ldr	r0, .L166+8
	str	r3, [r7, #16]
.LPIC93:
	add	r0, pc
	add	r0, r0, #692
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	ldr	r3, [r7, #16]
	b	.L84
.L151:
	ldr	r0, .L166+12
	mov	r1, r4
	str	r3, [r7, #16]
.LPIC92:
	add	r0, pc
	add	r0, r0, #672
	bl	__ubsan_handle_out_of_bounds(PLT)
	ldr	r3, [r7, #16]
	b	.L83
.L134:
	ldr	r0, .L166+16
	mov	r1, r5
	movs	r2, #1
.LPIC56:
	add	r0, pc
	add	r0, r0, #276
	bl	__ubsan_handle_add_overflow(PLT)
	b	.L44
.L133:
	ldr	r3, .L166+20
	movs	r2, #5
.LPIC55:
	add	r3, pc
	add	r0, r3, #260
	bl	__ubsan_handle_sub_overflow(PLT)
	b	.L42
.L132:
	ldr	r0, .L166+24
	add	r1, r7, #24
	vldr.64	d7, .L166	@ int
.LPIC50:
	add	r0, pc
	strd	r2, [r7, #24]
	adds	r0, r0, #244
	add	r2, r7, #32
	vstr.64	d7, [r7, #32]	@ int
	bl	__ubsan_handle_sub_overflow(PLT)
	b	.L40
.L130:
	ldr	r3, .L166+28
	movs	r2, #2
.LPIC45:
	add	r3, pc
	add	r0, r3, #208
	bl	__ubsan_handle_mul_overflow(PLT)
	b	.L37
.L125:
	ldr	r3, .L166+32
.LPIC30:
	add	r3, pc
	add	r0, r3, #112
	bl	__ubsan_handle_negate_overflow(PLT)
	b	.L31
.L138:
	ldr	r0, .L166+36
	mov	r1, r5
.LPIC60:
	add	r0, pc
	add	r0, r0, #348
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	b	.L49
.L124:
	ldr	r3, .L166+40
	movs	r2, #1
.LPIC27:
	add	r3, pc
	add	r0, r3, #96
	bl	__ubsan_handle_sub_overflow(PLT)
	b	.L29
.L123:
	ldr	r0, .L166+44
.LPIC24:
	add	r0, pc
	adds	r0, r0, #80
	bl	__ubsan_handle_mul_overflow(PLT)
	b	.L27
.L122:
	ldr	r3, .L166+48
	movs	r2, #1
.LPIC20:
	add	r3, pc
	add	r0, r3, #64
	bl	__ubsan_handle_add_overflow(PLT)
	b	.L25
.L157:
	ldr	r2, [r7, #16]
	cmn	r2, fp
	bcs	.L90
	ldr	r0, .L166+52
	mov	r1, r2
	str	r3, [r7]
.LPIC98:
	add	r0, pc
	add	r0, r0, #736
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	ldr	r3, [r7]
	b	.L90
.L156:
	ldr	r0, .L166+56
	ldr	r1, [r7, #4]
.LPIC97:
	add	r0, pc
	str	r3, [r7]
	add	r0, r0, #724
	bl	__ubsan_handle_pointer_overflow(PLT)
	ldr	r3, [r7]
	b	.L89
.L150:
	ldr	r0, .L166+60
	movs	r2, #1
	mov	r1, r4
	str	r3, [r7, #16]
.LPIC91:
	add	r0, pc
	add	r0, r0, #656
	bl	__ubsan_handle_add_overflow(PLT)
	ldr	r3, [r7, #16]
	b	.L81
.L160:
	ldr	r0, .L166+64
	movs	r2, #1
	mov	r1, r4
	str	r3, [r7, #20]
.LPIC87:
	add	r0, pc
	add	r0, r0, #588
	bl	__ubsan_handle_sub_overflow(PLT)
	ldr	r3, [r7, #20]
	b	.L72
.L161:
	ldr	r0, .L166+68
	mov	r1, r3
	str	r3, [r7, #20]
.LPIC88:
	add	r0, pc
	add	r0, r0, #604
	bl	__ubsan_handle_out_of_bounds(PLT)
	ldr	r3, [r7, #20]
	b	.L74
.L139:
	ldr	r3, .L166+72
	movs	r2, #5
.LPIC63:
	add	r3, pc
	add	r0, r3, #368
	bl	__ubsan_handle_sub_overflow(PLT)
	b	.L51
.L159:
	ldr	r0, .L166+76
	mov	r1, r5
	movs	r2, #1
	mov	r5, r6
.LPIC99:
	add	r0, pc
	add	r0, r0, #756
	bl	__ubsan_handle_add_overflow(PLT)
	b	.L56
.L162:
	cmn	r1, r2
	bcs	.L75
	ldr	r0, .L166+80
	str	r3, [r7, #20]
.LPIC89:
	add	r0, pc
	add	r0, r0, #624
	bl	__ubsan_handle_type_mismatch_v1(PLT)
	ldr	r3, [r7, #20]
	b	.L75
.L135:
	ldr	r0, .L166+84
	mov	r1, r4
.LPIC57:
	add	r0, pc
	add	r0, r0, #292
	bl	__ubsan_handle_vla_bound_not_positive(PLT)
	b	.L46
.L126:
	ldr	r3, .L166+88
	mov	r2, r4
.LPIC33:
	add	r3, pc
	add	r0, r3, #128
	bl	__ubsan_handle_shift_out_of_bounds(PLT)
	b	.L33
.L140:
	ldr	r0, .L166+92
	mov	r1, r4
.LPIC64:
	add	r0, pc
	add	r0, r0, #384
	bl	__ubsan_handle_vla_bound_not_positive(PLT)
	b	.L50
.L142:
	ldr	r0, .L166+96
	add	r1, r7, #64
	vstr.64	d8, [r1]
.LPIC72:
	add	r0, pc
	add	r0, r0, #436
	bl	__ubsan_handle_float_cast_overflow(PLT)
	b	.L54
.L141:
	add	r1, r7, #56
	add	r0, r5, #416
	vstr.64	d8, [r7, #56]
	bl	__ubsan_handle_float_cast_overflow(PLT)
	b	.L53
.L131:
	ldr	r0, .L166+100
	mov	r2, r8
	add	r1, r7, #48
	strd	r4, [r7, #48]
.LPIC47:
	add	r0, pc
	adds	r0, r0, #224
	bl	__ubsan_handle_shift_out_of_bounds(PLT)
	b	.L39
.L129:
	ldr	r0, .L166+104
	movs	r2, #1
	mov	r1, r4
.LPIC42:
	add	r0, pc
	adds	r0, r0, #188
	bl	__ubsan_handle_shift_out_of_bounds(PLT)
	b	.L36
.L128:
	ldr	r0, .L166+108
	movs	r2, #2
	mov	r1, r4
.LPIC39:
	add	r0, pc
	adds	r0, r0, #168
	bl	__ubsan_handle_shift_out_of_bounds(PLT)
	b	.L35
.L143:
	ldr	r0, .L166+112
.LPIC74:
	add	r0, pc
	add	r0, r0, #456
	bl	__ubsan_handle_nonnull_arg(PLT)
	b	.L55
.L127:
	ldr	r3, .L166+116
	mov	r2, r4
.LPIC36:
	add	r3, pc
	add	r0, r3, #148
	bl	__ubsan_handle_shift_out_of_bounds(PLT)
	b	.L34
.L167:
	.align	3
.L166:
	.word	1
	.word	0
	.word	.LANCHOR0-(.LPIC93+4)
	.word	.LANCHOR0-(.LPIC92+4)
	.word	.LANCHOR0-(.LPIC56+4)
	.word	.LANCHOR0-(.LPIC55+4)
	.word	.LANCHOR0-(.LPIC50+4)
	.word	.LANCHOR0-(.LPIC45+4)
	.word	.LANCHOR0-(.LPIC30+4)
	.word	.LANCHOR0-(.LPIC60+4)
	.word	.LANCHOR0-(.LPIC27+4)
	.word	.LANCHOR0-(.LPIC24+4)
	.word	.LANCHOR0-(.LPIC20+4)
	.word	.LANCHOR0-(.LPIC98+4)
	.word	.LANCHOR0-(.LPIC97+4)
	.word	.LANCHOR0-(.LPIC91+4)
	.word	.LANCHOR0-(.LPIC87+4)
	.word	.LANCHOR0-(.LPIC88+4)
	.word	.LANCHOR0-(.LPIC63+4)
	.word	.LANCHOR0-(.LPIC99+4)
	.word	.LANCHOR0-(.LPIC89+4)
	.word	.LANCHOR0-(.LPIC57+4)
	.word	.LANCHOR0-(.LPIC33+4)
	.word	.LANCHOR0-(.LPIC64+4)
	.word	.LANCHOR0-(.LPIC72+4)
	.word	.LANCHOR0-(.LPIC47+4)
	.word	.LANCHOR0-(.LPIC42+4)
	.word	.LANCHOR0-(.LPIC39+4)
	.word	.LANCHOR0-(.LPIC74+4)
	.word	.LANCHOR0-(.LPIC36+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"sanitize.c\000"
	.global	bytes
	.global	numbers
	.global	odd
	.global	huge
	.global	result
	.global	wide
	.global	lowest
	.global	five
	.global	minus
	.global	forty
	.global	zero
	.global	least
	.global	most
	.data
	.align	3
	.set	.LANCHOR1,. + 0
	.type	numbers, %object
	.size	numbers, 16
numbers:
	.word	1
	.word	2
	.word	3
	.word	4
	.type	most, %object
	.size	most, 4
most:
	.word	2147483647
	.type	minus, %object
	.size	minus, 4
minus:
	.word	-5
	.type	least, %object
	.size	least, 4
least:
	.word	-2147483648
	.type	forty, %object
	.size	forty, 4
forty:
	.word	40
	.type	wide, %object
	.size	wide, 8
wide:
	.word	7
	.word	0
	.type	lowest, %object
	.size	lowest, 8
lowest:
	.word	0
	.word	-2147483648
	.type	five, %object
	.size	five, 4
five:
	.word	5
	.space	4
	.type	huge, %object
	.size	huge, 8
huge:
	.word	966823146
	.word	1177108057
	.type	odd, %object
	.size	odd, 8
odd:
	.word	2025163840
	.word	-1007309027
	.type	.Lubsan_type11, %object
	.size	.Lubsan_type11, 11
.Lubsan_type11:
	.short	-1
	.short	0
	.ascii	"'char'\000"
	.space	1
	.type	.Lubsan_type10, %object
	.size	.Lubsan_type10, 17
.Lubsan_type10:
	.short	0
	.short	6
	.ascii	"'char [256]'\000"
	.space	3
	.type	.Lubsan_type8, %object
	.size	.Lubsan_type8, 10
.Lubsan_type8:
	.short	-1
	.short	0
	.ascii	"'int'\000"
	.space	2
	.type	.Lubsan_type7, %object
	.size	.Lubsan_type7, 14
.Lubsan_type7:
	.short	0
	.short	11
	.ascii	"'int [*]'\000"
	.space	2
	.type	.Lubsan_type6, %object
	.size	.Lubsan_type6, 10
.Lubsan_type6:
	.short	-1
	.short	0
	.ascii	"'int'\000"
	.space	2
	.type	.Lubsan_type5, %object
	.size	.Lubsan_type5, 14
.Lubsan_type5:
	.short	0
	.short	11
	.ascii	"'int [4]'\000"
	.space	2
	.type	.Lubsan_type4, %object
	.size	.Lubsan_type4, 12
.Lubsan_type4:
	.short	0
	.short	6
	.ascii	"'_Bool'\000"
	.type	.Lubsan_type3, %object
	.size	.Lubsan_type3, 20
.Lubsan_type3:
	.short	0
	.short	13
	.ascii	"'long long int'\000"
	.type	.Lubsan_type2, %object
	.size	.Lubsan_type2, 13
.Lubsan_type2:
	.short	1
	.short	64
	.ascii	"'double'\000"
	.space	3
	.type	.Lubsan_type1, %object
	.size	.Lubsan_type1, 29
.Lubsan_type1:
	.short	0
	.short	12
	.ascii	"'long long unsigned int'\000"
	.space	3
	.type	.Lubsan_type0, %object
	.size	.Lubsan_type0, 10
.Lubsan_type0:
	.short	0
	.short	11
	.ascii	"'int'\000"
	.bss
	.align	3
	.set	.LANCHOR2,. + 0
	.type	result, %object
	.size	result, 8
result:
	.space	8
	.type	.Lubsan_data9, %object
	.size	.Lubsan_data9, 12
.Lubsan_data9:
	.space	12
	.type	zero, %object
	.size	zero, 4
zero:
	.space	4
	.type	bytes, %object
	.size	bytes, 16
bytes:
	.space	16
	.section	.data.rel.local,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	.Lubsan_data13, %object
	.size	.Lubsan_data13, 20
.Lubsan_data13:
	.word	.LC2
	.word	24
	.word	65
	.word	.Lubsan_type5
	.word	.Lubsan_type0
	.type	.Lubsan_data14, %object
	.size	.Lubsan_data14, 20
.Lubsan_data14:
	.word	.LC2
	.word	24
	.word	65
	.word	.Lubsan_type6
	.byte	0
	.byte	0
	.space	2
	.type	.Lubsan_data15, %object
	.size	.Lubsan_data15, 12
.Lubsan_data15:
	.word	.LC2
	.word	24
	.word	65
	.type	.Lubsan_data10, %object
	.size	.Lubsan_data10, 12
.Lubsan_data10:
	.word	.LC2
	.word	22
	.word	62
	.type	.Lubsan_data35, %object
	.size	.Lubsan_data35, 16
.Lubsan_data35:
	.word	.LC2
	.word	33
	.word	19
	.word	.Lubsan_type0
	.type	.Lubsan_data36, %object
	.size	.Lubsan_data36, 16
.Lubsan_data36:
	.word	.LC2
	.word	34
	.word	20
	.word	.Lubsan_type0
	.type	.Lubsan_data37, %object
	.size	.Lubsan_data37, 16
.Lubsan_data37:
	.word	.LC2
	.word	35
	.word	20
	.word	.Lubsan_type0
	.type	.Lubsan_data38, %object
	.size	.Lubsan_data38, 16
.Lubsan_data38:
	.word	.LC2
	.word	36
	.word	14
	.word	.Lubsan_type0
	.type	.Lubsan_data0, %object
	.size	.Lubsan_data0, 20
.Lubsan_data0:
	.word	.LC2
	.word	37
	.word	17
	.word	.Lubsan_type0
	.word	.Lubsan_type0
	.type	.Lubsan_data1, %object
	.size	.Lubsan_data1, 20
.Lubsan_data1:
	.word	.LC2
	.word	38
	.word	17
	.word	.Lubsan_type0
	.word	.Lubsan_type0
	.type	.Lubsan_data2, %object
	.size	.Lubsan_data2, 20
.Lubsan_data2:
	.word	.LC2
	.word	39
	.word	20
	.word	.Lubsan_type0
	.word	.Lubsan_type0
	.type	.Lubsan_data3, %object
	.size	.Lubsan_data3, 20
.Lubsan_data3:
	.word	.LC2
	.word	40
	.word	19
	.word	.Lubsan_type0
	.word	.Lubsan_type0
	.type	.Lubsan_data39, %object
	.size	.Lubsan_data39, 16
.Lubsan_data39:
	.word	.LC2
	.word	41
	.word	28
	.word	.Lubsan_type0
	.type	.Lubsan_data4, %object
	.size	.Lubsan_data4, 20
.Lubsan_data4:
	.word	.LC2
	.word	41
	.word	19
	.word	.Lubsan_type1
	.word	.Lubsan_type0
	.type	.Lubsan_data40, %object
	.size	.Lubsan_data40, 16
.Lubsan_data40:
	.word	.LC2
	.word	42
	.word	21
	.word	.Lubsan_type3
	.type	.Lubsan_data41, %object
	.size	.Lubsan_data41, 16
.Lubsan_data41:
	.word	.LC2
	.word	45
	.word	19
	.word	.Lubsan_type0
	.type	.Lubsan_data42, %object
	.size	.Lubsan_data42, 16
.Lubsan_data42:
	.word	.LC2
	.word	45
	.word	23
	.word	.Lubsan_type0
	.type	.Lubsan_data5, %object
	.size	.Lubsan_data5, 16
.Lubsan_data5:
	.word	.LC2
	.word	45
	.word	9
	.word	.Lubsan_type0
	.type	.Lubsan_data16, %object
	.size	.Lubsan_data16, 20
.Lubsan_data16:
	.word	.LC2
	.word	46
	.word	9
	.word	.Lubsan_type7
	.word	.Lubsan_type0
	.type	.Lubsan_data17, %object
	.size	.Lubsan_data17, 20
.Lubsan_data17:
	.word	.LC2
	.word	46
	.word	13
	.word	.Lubsan_type8
	.byte	2
	.byte	1
	.space	2
	.type	.Lubsan_data18, %object
	.size	.Lubsan_data18, 20
.Lubsan_data18:
	.word	.LC2
	.word	46
	.word	13
	.word	.Lubsan_type6
	.byte	0
	.byte	1
	.space	2
	.type	.Lubsan_data43, %object
	.size	.Lubsan_data43, 16
.Lubsan_data43:
	.word	.LC2
	.word	47
	.word	39
	.word	.Lubsan_type0
	.type	.Lubsan_data6, %object
	.size	.Lubsan_data6, 16
.Lubsan_data6:
	.word	.LC2
	.word	47
	.word	10
	.word	.Lubsan_type0
	.type	.Lubsan_data11, %object
	.size	.Lubsan_data11, 16
.Lubsan_data11:
	.word	.LC2
	.word	49
	.word	14
	.word	.Lubsan_type4
	.type	.Lubsan_data7, %object
	.size	.Lubsan_data7, 20
.Lubsan_data7:
	.word	.LC2
	.word	50
	.word	5
	.word	.Lubsan_type2
	.word	.Lubsan_type0
	.type	.Lubsan_data8, %object
	.size	.Lubsan_data8, 20
.Lubsan_data8:
	.word	.LC2
	.word	51
	.word	5
	.word	.Lubsan_type2
	.word	.Lubsan_type3
	.type	.Lubsan_data12, %object
	.size	.Lubsan_data12, 28
.Lubsan_data12:
	.word	.LC2
	.word	52
	.word	14
	.word	0
	.word	0
	.word	0
	.word	1
	.type	.Lubsan_data20, %object
	.size	.Lubsan_data20, 20
.Lubsan_data20:
	.word	.LC2
	.word	61
	.word	17
	.word	.Lubsan_type10
	.word	.Lubsan_type0
	.type	.Lubsan_data21, %object
	.size	.Lubsan_data21, 20
.Lubsan_data21:
	.word	.LC2
	.word	61
	.word	26
	.word	.Lubsan_type11
	.byte	0
	.byte	1
	.space	2
	.type	.Lubsan_data22, %object
	.size	.Lubsan_data22, 12
.Lubsan_data22:
	.word	.LC2
	.word	61
	.word	26
	.type	.Lubsan_data23, %object
	.size	.Lubsan_data23, 12
.Lubsan_data23:
	.word	.LC2
	.word	67
	.word	25
	.type	.Lubsan_data24, %object
	.size	.Lubsan_data24, 20
.Lubsan_data24:
	.word	.LC2
	.word	67
	.word	25
	.word	.Lubsan_type11
	.byte	0
	.byte	0
	.space	2
	.type	.Lubsan_data25, %object
	.size	.Lubsan_data25, 20
.Lubsan_data25:
	.word	.LC2
	.word	67
	.word	25
	.word	.Lubsan_type11
	.byte	0
	.byte	0
	.space	2
	.type	.Lubsan_data44, %object
	.size	.Lubsan_data44, 16
.Lubsan_data44:
	.word	.LC2
	.word	68
	.word	58
	.word	.Lubsan_type0
	.type	.Lubsan_data26, %object
	.size	.Lubsan_data26, 20
.Lubsan_data26:
	.word	.LC2
	.word	68
	.word	50
	.word	.Lubsan_type10
	.word	.Lubsan_type0
	.type	.Lubsan_data27, %object
	.size	.Lubsan_data27, 20
.Lubsan_data27:
	.word	.LC2
	.word	68
	.word	50
	.word	.Lubsan_type11
	.byte	0
	.byte	0
	.space	2
	.type	.Lubsan_data28, %object
	.size	.Lubsan_data28, 12
.Lubsan_data28:
	.word	.LC2
	.word	68
	.word	50
	.type	.Lubsan_data45, %object
	.size	.Lubsan_data45, 16
.Lubsan_data45:
	.word	.LC2
	.word	72
	.word	28
	.word	.Lubsan_type0
	.type	.Lubsan_data29, %object
	.size	.Lubsan_data29, 20
.Lubsan_data29:
	.word	.LC2
	.word	72
	.word	21
	.word	.Lubsan_type10
	.word	.Lubsan_type0
	.type	.Lubsan_data30, %object
	.size	.Lubsan_data30, 20
.Lubsan_data30:
	.word	.LC2
	.word	72
	.word	32
	.word	.Lubsan_type11
	.byte	0
	.byte	1
	.space	2
	.type	.Lubsan_data31, %object
	.size	.Lubsan_data31, 12
.Lubsan_data31:
	.word	.LC2
	.word	72
	.word	32
	.type	.Lubsan_data32, %object
	.size	.Lubsan_data32, 12
.Lubsan_data32:
	.word	.LC2
	.word	74
	.word	30
	.type	.Lubsan_data33, %object
	.size	.Lubsan_data33, 20
.Lubsan_data33:
	.word	.LC2
	.word	74
	.word	30
	.word	.Lubsan_type11
	.byte	0
	.byte	0
	.space	2
	.type	.Lubsan_data46, %object
	.size	.Lubsan_data46, 16
.Lubsan_data46:
	.word	.LC2
	.word	74
	.word	44
	.word	.Lubsan_type0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
