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
	.file	"parallel.cpp"
	.text
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",%progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6thread24_M_thread_deps_never_runEv, %function
_ZNSt6thread24_M_thread_deps_never_runEv:
	.fnstart
.LFB3793:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .-_ZNSt6thread24_M_thread_deps_never_runEv
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,"axG",%progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv, %function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv:
	.fnstart
.LFB5558:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrd	r0, r3, [r0, #4]
	bx	r3	@ indirect register sibling call
	.cantunwind
	.fnend
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.global	__aeabi_idivmod
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4worki, %function
_ZL4worki:
	.fnstart
.LFB4385:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L24+20
	vmov	s15, r0	@ int
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, #1000
.LPIC0:
	add	r3, pc
	add	ip, r3, r0, lsl #13
	vpush.64	{d8, d9, d10}
	.vsave {d8, d9, d10}
	ldr	lr, .L24+24
	.pad #44
	sub	sp, sp, #44
	add	fp, ip, #8160
	mul	r6, r6, r0
	add	fp, fp, #31
	vcvt.f64.s32	d8, s15
.LPIC1:
	add	lr, pc
	movw	r8, #26125
	movt	r8, 25
	movw	r7, #62303
	movt	r7, 15470
	adds	r5, r0, #1
	mov	r10, fp
	adds	r3, r6, #2
	str	lr, [sp, #32]
	add	r6, r6, #8192
	str	r3, [sp, #12]
	add	r3, lr, r0, lsl #3
	strd	ip, r6, [sp, #24]
	str	r3, [sp, #20]
	movs	r3, #4
	str	r3, [sp, #4]
	add	r3, ip, #1
	str	r3, [sp, #16]
	mrc	p15, 0, r3, c13, c0, 3	@ load_tp_hard
	str	r3, [sp, #8]
.L14:
	ldr	r0, [sp, #24]
	mov	r2, #8192
	movs	r1, #1
	bl	memset(PLT)
	ldr	r6, [sp, #16]
	str	r5, [sp, #36]
	ldr	r9, [sp, #12]
	mov	fp, r6
	ldr	r5, [sp, #28]
.L9:
	cmp	r9, #3
	ble	.L22
	ands	r1, r9, #1
	beq	.L6
	movs	r4, #2
	b	.L7
.L8:
	mov	r1, r4
	mov	r0, r9
	bl	__aeabi_idivmod(PLT)
	cbz	r1, .L6
.L7:
	adds	r4, r4, #1
	mul	r3, r4, r4
	cmp	r3, r9
	ble	.L8
	movs	r1, #1
.L6:
	add	r9, r9, #1
	strb	r1, [r6, #1]!
	cmp	r9, r5
	bne	.L9
	ldr	r5, [sp, #36]
	mov	r9, #1
	vldr.64	d10, .L24
	movw	r4, #20000
	vldr.64	d9, .L24+8
.L10:
	vmov	s15, r9	@ int
	mla	r5, r8, r5, r7
	add	r9, r9, #1
	vcvt.f64.s32	d0, s15
	vmul.f64	d0, d0, d9
	vmul.f64	d0, d0, d8
	bl	sin(PLT)
	lsrs	r3, r5, #20
	vmov	s14, r3	@ int
	cmp	r9, r4
	vcvt.f64.s32	d7, s14
	vadd.f64	d7, d7, d0
	vadd.f64	d10, d10, d7
	bne	.L10
	ldr	r3, .L24+16
	ldr	r2, [sp, #8]
	str	r5, [r3, r2]
	movs	r2, #0
.L11:
	ldrb	r3, [fp, #1]!	@ zero_extendqisi2
	add	r2, r2, r3
	cmp	r10, fp
	bne	.L11
	ldr	r3, [sp, #32]
	dmb	ish
.L20:
	ldrex	r1, [r3]
	add	r1, r1, r2
	strex	r0, r1, [r3]
	cmp	r0, #0
	bne	.L20
	adds	r4, r3, #4
	dmb	ish
	mov	r0, r4
	bl	pthread_mutex_lock(PLT)
	cbnz	r0, .L23
	ldr	r3, [sp, #20]
	mov	r0, r4
	vldr.64	d7, [r3, #32]
	vadd.f64	d7, d7, d10
	vstr.64	d7, [r3, #32]
	bl	pthread_mutex_unlock(PLT)
	ldr	r3, [sp, #4]
	subs	r3, r3, #1
	str	r3, [sp, #4]
	beq	.L4
	ldr	r3, .L24+16
	ldr	r2, [sp, #8]
	ldr	r5, [r3, r2]
	b	.L14
.L22:
	cmp	r9, #1
	ite	le
	movle	r1, #0
	movgt	r1, #1
	b	.L6
.L4:
	add	sp, sp, #44
	@ sp needed
	vldm	sp!, {d8-d10}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L23:
	bl	_ZSt20__throw_system_errori(PLT)
.L25:
	.align	3
.L24:
	.word	0
	.word	0
	.word	-755914244
	.word	1062232653
	.word	.LANCHOR0(tpoff)
	.word	_ZL5sieve-(.LPIC0+4)
	.word	.LANCHOR1-(.LPIC1+4)
	.fnend
	.size	_ZL4worki, .-_ZL4worki
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev,"axG",%progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev, %function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev:
	.fnstart
.LFB5551:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L28
	ldr	r2, .L28+4
.LPIC6:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt6thread6_StateD2Ev(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L29:
	.align	2
.L28:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC6+4)
	.word	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED1Ev
	.thumb_set _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED1Ev,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,"axG",%progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev, %function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev:
	.fnstart
.LFB5553:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L32
	ldr	r2, .L32+4
.LPIC7:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt6thread6_StateD2Ev(PLT)
	mov	r0, r4
	movs	r1, #12
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L33:
	.align	2
.L32:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC7+4)
	.word	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev, %function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev:
	.fnstart
.LFB5555:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L36
	push	{r4, lr}
	mov	r4, r0
.LPIC8:
	add	r3, pc
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt6thread6_StateD2Ev(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L37:
	.align	2
.L36:
	.word	.LANCHOR2-(.LPIC8+4)
	.cantunwind
	.fnend
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev
	.thumb_set _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED1Ev,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev, %function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev:
	.fnstart
.LFB5557:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L40
	push	{r4, lr}
	mov	r4, r0
.LPIC9:
	add	r3, pc
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt6thread6_StateD2Ev(PLT)
	mov	r0, r4
	movs	r1, #8
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L41:
	.align	2
.L40:
	.word	.LANCHOR2-(.LPIC9+4)
	.cantunwind
	.fnend
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorISt6threadSaIS0_EED1Ev.isra.0, %function
_ZNSt6vectorISt6threadSaIS0_EED1Ev.isra.0:
	.fnstart
.LFB5589:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	ip, r0
	ldr	r0, [r0]
	ldr	r1, [ip, #4]
	cmp	r0, r1
	beq	.L49
	push	{r3, lr}
	mov	r3, r0
.L45:
	ldr	r2, [r3], #4
	cbnz	r2, .L54
	cmp	r1, r3
	bne	.L45
	cbz	r0, .L42
	ldr	r1, [ip, #8]
	pop	{r3, lr}
	subs	r1, r1, r0
	b	_ZdlPvj(PLT)
.L42:
	pop	{r3, pc}
.L49:
	cbz	r0, .L51
	ldr	r1, [ip, #8]
	subs	r1, r1, r0
	b	_ZdlPvj(PLT)
.L51:
	bx	lr
.L54:
	bl	_ZSt9terminatev(PLT)
	.cantunwind
	.fnend
	.size	_ZNSt6vectorISt6threadSaIS0_EED1Ev.isra.0, .-_ZNSt6vectorISt6threadSaIS0_EED1Ev.isra.0
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"basic_string::_M_create\000"
	.align	2
.LC1:
	.ascii	"ab\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv, %function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv:
	.fnstart
.LFB5559:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, #97
	ldr	r3, .L78
	.pad #12
	sub	sp, sp, #12
	mov	r10, r0
.LPIC11:
	add	r3, pc
	mov	r8, #0
	mov	fp, r9
	str	r3, [sp]
	b	.L68
.L57:
	strb	fp, [r6, r9]
	add	r8, r8, #1
	movs	r2, #0
	str	r5, [r4, #4]
	ldr	r3, [r4]
	cmp	r8, #2000
	strb	r2, [r3, r5]
	beq	.L55
	ldr	r2, [sp]
	and	r3, r8, #1
	ldrb	fp, [r2, r3]	@ zero_extendqisi2
.L68:
	ldr	r4, [r10, #4]
	mov	r7, r4
	ldr	r9, [r4, #4]
	ldr	r6, [r7], #8
	add	r5, r9, #1
	cmp	r6, r7
	beq	.L74
	ldr	r1, [r4, #8]
	cmp	r5, r1
	bls	.L57
	cmp	r5, #0
	blt	.L75
	lsls	r3, r1, #1
	str	r3, [sp, #4]
	cmp	r5, r3
	bcc	.L76
	adds	r0, r9, #2
	bmi	.L61
	str	r5, [sp, #4]
.L62:
	bl	_Znwj(PLT)
	mov	r6, r0
	cmp	r9, #0
	bne	.L58
.L63:
	ldr	r0, [r4]
	cmp	r7, r0
	beq	.L66
	ldr	r1, [r4, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L66:
	ldr	r3, [sp, #4]
	str	r6, [r4]
	str	r3, [r4, #8]
	b	.L57
.L74:
	cmp	r5, #16
	bne	.L57
	movs	r0, #31
	bl	_Znwj(PLT)
	mov	r6, r0
	movs	r3, #30
	str	r3, [sp, #4]
.L58:
	ldr	r1, [r4]
	cmp	r9, #1
	itt	eq
	ldrbeq	r1, [r1]	@ zero_extendqisi2
	strbeq	r1, [r6]
	beq	.L63
	mov	r2, r9
	mov	r0, r6
	bl	memcpy(PLT)
	b	.L63
.L76:
	cmp	r3, #0
	bge	.L77
.L61:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L55:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L77:
	adds	r0, r3, #1
	b	.L62
.L75:
	ldr	r0, .L78+4
.LPIC10:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L79:
	.align	2
.L78:
	.word	.LC1-(.LPIC11+4)
	.word	.LC0-(.LPIC10+4)
	.fnend
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv:
	.fnstart
.LFB3089:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	mov	r3, r0
	ldr	r0, [r2], #8
	cmp	r0, r2
	beq	.L80
	ldr	r1, [r3, #8]
	adds	r1, r1, #1
	b	_ZdlPvj(PLT)
.L80:
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.section	.text._ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev,"axG",%progbits,_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev, %function
_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev:
	.fnstart
.LFB5170:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	cbz	r0, .L83
	ldr	r3, [r0]
	ldr	r3, [r3, #4]
	blx	r3
.L83:
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev, .-_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev
	.weak	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev
	.thumb_set _ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev,_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev
	.section	.rodata._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_.str1.4,"aMS",%progbits,1
	.align	2
.LC2:
	.ascii	"vector::_M_realloc_insert\000"
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"axG",%progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, %function
_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_:
	.fnstart
.LFB4936:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	fp, .L128
	ldrd	r7, r9, [r0]
	.pad #28
	sub	sp, sp, #28
.LPIC13:
	add	fp, pc
	strd	r2, r3, [sp, #4]
	sub	r3, r9, r7
	mvn	r2, #-536870912
	asrs	r3, r3, #2
	cmp	r3, r2
	beq	.L124
	mov	r6, r0
	mov	r4, r1
	subs	r5, r1, r7
	cmp	r7, r9
	beq	.L125
	lsl	r10, r3, #1
	cmp	r3, r10
	bhi	.L107
	mov	r8, r10
	cmp	r10, #0
	bne	.L126
.L94:
	movs	r3, #0
	movs	r0, #12
	str	r3, [r8, r5]
	add	r3, r8, r5
	str	r3, [sp, #12]
.LEHB0:
	bl	_Znwj(PLT)
.LEHE0:
	ldr	r3, .L128+4
	ldr	r2, [sp, #8]
	ldr	r3, [fp, r3]
	ldr	r2, [r2]
	adds	r3, r3, #8
	str	r3, [r0]
	ldr	r3, .L128+8
	str	r2, [r0, #4]
	ldr	r2, [sp, #4]
	str	r2, [r0, #8]
	str	r0, [sp, #20]
	ldr	r0, [sp, #12]
	ldr	r2, [fp, r3]
	add	fp, sp, #20
	mov	r1, fp
	str	r2, [sp, #4]
.LEHB1:
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE(PLT)
.LEHE1:
	ldr	r0, [sp, #20]
	cbz	r0, .L95
	ldr	r3, [r0]
	ldr	r3, [r3, #4]
	blx	r3
.L95:
	cmp	r4, r7
	it	eq
	moveq	r5, r8
	beq	.L97
	mov	r2, r8
	mov	r3, r7
	movs	r0, #0
.L100:
	str	r0, [r2]
	ldr	r1, [r3], #4
	str	r1, [r2], #4
	cmp	r3, r4
	bne	.L100
	add	r5, r5, r8
.L97:
	adds	r5, r5, #4
	cmp	r4, r9
	beq	.L101
	sub	r9, r9, r4
	mov	r0, r5
	add	r5, r5, r9
	mov	r1, r4
	mov	r2, r9
	bl	memcpy(PLT)
.L101:
	cbz	r7, .L102
	ldr	r1, [r6, #8]
	mov	r0, r7
	subs	r1, r1, r7
	bl	_ZdlPvj(PLT)
.L102:
	add	r3, r8, r10, lsl #2
	strd	r8, r5, [r6]
	str	r3, [r6, #8]
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L107:
	movw	r0, #65532
	movt	r0, 32767
	mov	r10, r2
.L93:
.LEHB2:
	bl	_Znwj(PLT)
	mov	r8, r0
	b	.L94
.L125:
	adds	r3, r3, #1
	bcs	.L107
	cmp	r3, r2
	it	cs
	movcs	r3, r2
	mov	r10, r3
	lsls	r0, r3, #2
	b	.L93
.L126:
	cmp	r10, r2
	it	cs
	movcs	r10, r2
	lsl	r0, r10, #2
	b	.L93
.L124:
	ldr	r0, .L128+12
.LPIC12:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE2:
.L109:
.L99:
	bl	__cxa_begin_catch(PLT)
	cmp	r8, #0
	beq	.L127
	lsl	r1, r10, #2
	mov	r0, r8
	bl	_ZdlPvj(PLT)
.L104:
.LEHB3:
	bl	__cxa_rethrow(PLT)
.LEHE3:
.L111:
	mov	r4, r0
	mov	r0, fp
	bl	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev(PLT)
	mov	r0, r4
	b	.L99
.L127:
	ldr	r3, [sp, #12]
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L104
	bl	_ZSt9terminatev(PLT)
.L110:
	bl	__cxa_end_catch(PLT)
.LEHB4:
	bl	__cxa_end_cleanup(PLT)
.LEHE4:
.L129:
	.align	2
.L128:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC13+4)
	.word	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE(GOT)
	.word	_ZNSt6thread24_M_thread_deps_never_runEv(GOT)
	.word	.LC2-(.LPIC12+4)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA4936:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT4936-.LLSDATTD4936
.LLSDATTD4936:
	.byte	0x1
	.uleb128 .LLSDACSE4936-.LLSDACSB4936
.LLSDACSB4936:
	.uleb128 .LEHB0-.LFB4936
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L109-.LFB4936
	.uleb128 0x1
	.uleb128 .LEHB1-.LFB4936
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L111-.LFB4936
	.uleb128 0x3
	.uleb128 .LEHB2-.LFB4936
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB4936
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L110-.LFB4936
	.uleb128 0
	.uleb128 .LEHB4-.LFB4936
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
.LLSDACSE4936:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align	2
	.word	0
.LLSDATT4936:
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"axG",%progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.fnend
	.size	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, .-_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"%d\012\000"
	.align	2
.LC4:
	.ascii	"%.6f\012\000"
	.align	2
.LC5:
	.ascii	"%zu %c\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	.fnstart
.LFB4386:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #0
	ldr	r7, .L166
	.pad #60
	sub	sp, sp, #60
	ldr	fp, .L166+4
	add	r9, sp, #20
	ldr	r8, .L166+8
.LPIC14:
	add	r7, pc
	mov	r3, r2
	mov	r4, r2
	mov	r5, r2
.LPIC16:
	add	fp, pc
.LPIC15:
	add	r8, pc
	add	r10, sp, #16
	str	r2, [sp, #20]
	str	r2, [sp, #16]
	strd	r2, r2, [r9, #4]
	b	.L137
.L164:
	movs	r3, #0
	movs	r0, #12
	str	r3, [r4]
.LEHB5:
	bl	_Znwj(PLT)
.LEHE5:
	ldr	r2, .L166+12
	add	r6, sp, #32
	ldr	r3, .L166+16
	mov	r1, r6
	ldr	r2, [r7, r2]
	strd	r5, r8, [r0, #4]
	adds	r2, r2, #8
	str	r0, [sp, #32]
	str	r2, [r0]
	mov	r0, r4
	ldr	r3, [r7, r3]
	str	r3, [sp, #4]
	mov	r2, r3
.LEHB6:
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE(PLT)
.LEHE6:
	ldr	r0, [sp, #32]
	cbz	r0, .L132
	ldr	r3, [r0]
	ldr	r3, [r3, #4]
	blx	r3
.L132:
	adds	r5, r5, #1
	adds	r4, r4, #4
	cmp	r5, #4
	str	r4, [sp, #24]
	str	r5, [sp, #16]
	beq	.L136
.L165:
	ldr	r3, [sp, #28]
.L137:
	cmp	r4, r3
	bne	.L164
	mov	r3, r10
	mov	r2, fp
	mov	r1, r4
	mov	r0, r9
.LEHB7:
	bl	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_(PLT)
	adds	r5, r5, #1
	ldr	r4, [sp, #24]
	cmp	r5, #4
	str	r5, [sp, #16]
	bne	.L165
.L136:
	ldr	r5, [sp, #20]
	cmp	r5, r4
	beq	.L141
.L140:
	mov	r0, r5
	bl	_ZNSt6thread4joinEv(PLT)
	adds	r5, r5, #4
	cmp	r4, r5
	bne	.L140
.L141:
	ldr	r3, .L166+20
	dmb	ish
	ldr	r1, .L166+24
	movs	r0, #2
.LPIC17:
	add	r3, pc
.LPIC18:
	add	r1, pc
	ldr	r2, [r3]
	dmb	ish
	bl	__printf_chk(PLT)
	ldr	r5, .L166+28
	ldr	r6, .L166+32
.LPIC19:
	add	r5, pc
	add	r4, r5, #32
.LPIC20:
	add	r6, pc
	adds	r5, r5, #64
.L142:
	ldrd	r2, [r4], #8
	mov	r1, r6
	movs	r0, #2
	bl	__printf_chk(PLT)
.LEHE7:
	cmp	r4, r5
	bne	.L142
	movs	r0, #8
	movs	r3, #0
	add	r2, sp, #40
	add	r6, sp, #32
	str	r3, [sp, #36]
	str	r2, [sp, #32]
	strb	r3, [sp, #40]
	str	r3, [sp, #12]
.LEHB8:
	bl	_Znwj(PLT)
.LEHE8:
	ldr	r3, .L166+36
	add	r4, sp, #16
	ldr	r2, .L166+16
	add	r5, sp, #12
.LPIC21:
	add	r3, pc
	str	r0, [sp, #16]
	adds	r3, r3, #8
	strd	r3, r6, [r0]
	mov	r1, r4
	mov	r0, r5
	ldr	r3, [r7, r2]
	str	r3, [sp, #4]
	mov	r2, r3
.LEHB9:
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE(PLT)
.LEHE9:
	mov	r0, r4
	bl	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev(PLT)
	mov	r0, r5
.LEHB10:
	bl	_ZNSt6thread4joinEv(PLT)
.LEHE10:
	ldr	r3, [sp, #12]
	cbnz	r3, .L148
	ldrd	r3, r2, [sp, #32]
	movs	r0, #2
	ldr	r1, .L166+40
	ldrb	r3, [r3, #1999]	@ zero_extendqisi2
.LPIC22:
	add	r1, pc
.LEHB11:
	bl	__printf_chk(PLT)
.LEHE11:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt6vectorISt6threadSaIS0_EED1Ev.isra.0(PLT)
	movs	r0, #0
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L150:
	ldr	r3, [sp, #12]
	cbz	r3, .L145
.L148:
	bl	_ZSt9terminatev(PLT)
.L153:
	mov	r0, r4
	bl	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev(PLT)
.L145:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L135:
	mov	r0, r9
	bl	_ZNSt6vectorISt6threadSaIS0_EED1Ev.isra.0(PLT)
.LEHB12:
	bl	__cxa_end_cleanup(PLT)
.LEHE12:
.L152:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev(PLT)
	b	.L135
.L151:
	b	.L145
.L149:
	b	.L135
.L167:
	.align	2
.L166:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC14+4)
	.word	_ZL4worki-(.LPIC16+4)
	.word	_ZL4worki-(.LPIC15+4)
	.word	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE(GOT)
	.word	_ZNSt6thread24_M_thread_deps_never_runEv(GOT)
	.word	.LANCHOR1-(.LPIC17+4)
	.word	.LC3-(.LPIC18+4)
	.word	.LANCHOR1-(.LPIC19+4)
	.word	.LC4-(.LPIC20+4)
	.word	.LANCHOR2-(.LPIC21+4)
	.word	.LC5-(.LPIC22+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA4386:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE4386-.LLSDACSB4386
.LLSDACSB4386:
	.uleb128 .LEHB5-.LFB4386
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L149-.LFB4386
	.uleb128 0
	.uleb128 .LEHB6-.LFB4386
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L152-.LFB4386
	.uleb128 0
	.uleb128 .LEHB7-.LFB4386
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L149-.LFB4386
	.uleb128 0
	.uleb128 .LEHB8-.LFB4386
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L151-.LFB4386
	.uleb128 0
	.uleb128 .LEHB9-.LFB4386
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L153-.LFB4386
	.uleb128 0
	.uleb128 .LEHB10-.LFB4386
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L150-.LFB4386
	.uleb128 0
	.uleb128 .LEHB11-.LFB4386
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L151-.LFB4386
	.uleb128 0
	.uleb128 .LEHB12-.LFB4386
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
.LLSDACSE4386:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.weak	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",%progbits,_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.align	2
	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, %object
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 60
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.ascii	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvi"
	.ascii	"EiEEEEEE\000"
	.weak	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.data.rel.ro._ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"awG",%progbits,_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.align	2
	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, %object
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 12
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.word	_ZTINSt6thread6_StateE
	.weak	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.data.rel.ro.local._ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"awG",%progbits,_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.align	2
	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, %object
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 20
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED1Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.global	state
	.section	.rodata
	.align	2
	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, %object
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, 67
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE:
	.ascii	"*NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4m"
	.ascii	"ainEUlvE_EEEEEE\000"
	.bss
	.align	3
	.set	.LANCHOR1,. + 0
	.type	_ZL6primes, %object
	.size	_ZL6primes, 4
_ZL6primes:
	.space	4
	.type	_ZL4lock, %object
	.size	_ZL4lock, 24
_ZL4lock:
	.space	24
	.space	4
	.type	_ZL4sums, %object
	.size	_ZL4sums, 32
_ZL4sums:
	.space	32
	.type	_ZL5sieve, %object
	.size	_ZL5sieve, 32768
_ZL5sieve:
	.space	32768
	.section	.data.rel.ro,"aw"
	.align	2
	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, %object
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, 12
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE
	.word	_ZTINSt6thread6_StateE
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR2,. + 0
	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, %object
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, 20
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED1Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv
	.section	.tbss,"awT",%nobits
	.align	2
	.set	.LANCHOR0,. + 0
	.type	state, %object
	.size	state, 4
state:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
