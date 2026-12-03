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
	.file	"folders_cpp.cpp"
	.text
	.syntax unified
	.globl _ZSt21ios_base_library_initv
	.thumb
	.syntax unified
	.section	.text._ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",%progbits,_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, %function
_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
	.fnstart
.LFB3849:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .-_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",%progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, %function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
.LFB6868:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r3, [r3, #4]
	bx	r3
	.cantunwind
	.fnend
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.section	.text.unlikely,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt13basic_filebufIcSt11char_traitsIcEED2Ev.isra.0, %function
_ZNSt13basic_filebufIcSt11char_traitsIcEED2Ev.isra.0:
	.fnstart
.LFB8353:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, .L9
	ldr	r3, .L9+4
.LPIC0:
	add	r5, pc
	ldr	r3, [r5, r3]
	adds	r3, r3, #8
	str	r3, [r0]
.LEHB0:
	bl	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv(PLT)
.LEHE0:
.L6:
	add	r0, r4, #56
	bl	_ZNSt12__basic_fileIcED1Ev(PLT)
	ldr	r3, .L9+8
	mov	r0, r4
	ldr	r3, [r5, r3]
	adds	r3, r3, #8
	str	r3, [r0], #28
	pop	{r3, r4, r5, lr}
	b	_ZNSt6localeD1Ev(PLT)
.L7:
	bl	__cxa_begin_catch(PLT)
	bl	__cxa_end_catch(PLT)
	b	.L6
.L10:
	.align	2
.L9:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC0+4)
	.word	_ZTVSt13basic_filebufIcSt11char_traitsIcEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA8353:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT8353-.LLSDATTD8353
.LLSDATTD8353:
	.byte	0x1
	.uleb128 .LLSDACSE8353-.LLSDACSB8353
.LLSDACSB8353:
	.uleb128 .LEHB0-.LFB8353
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L7-.LFB8353
	.uleb128 0x1
.LLSDACSE8353:
	.byte	0x1
	.byte	0
	.align	2
	.word	0
.LLSDATT8353:
	.section	.text.unlikely
	.fnend
	.size	_ZNSt13basic_filebufIcSt11char_traitsIcEED2Ev.isra.0, .-_ZNSt13basic_filebufIcSt11char_traitsIcEED2Ev.isra.0
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev.isra.0, %function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev.isra.0:
	.fnstart
.LFB8354:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldrd	r4, r6, [r0]
	cmp	r4, r6
	beq	.L12
	add	r5, r4, #8
.L14:
	ldr	r0, [r5, #-8]
	cmp	r0, r5
	beq	.L13
	ldr	r1, [r4, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L13:
	adds	r4, r4, #24
	adds	r5, r5, #24
	cmp	r6, r4
	bne	.L14
.L12:
	ldr	r0, [r7]
	cbz	r0, .L11
	ldr	r1, [r7, #8]
	pop	{r3, r4, r5, r6, r7, lr}
	subs	r1, r1, r0
	b	_ZdlPvj(PLT)
.L11:
	pop	{r3, r4, r5, r6, r7, pc}
	.cantunwind
	.fnend
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev.isra.0, .-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0, %function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0:
	.fnstart
.LFB8357:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	cmp	r0, r1
	sub	sp, sp, #60
	str	r0, [sp, #12]
	beq	.L18
	add	r3, r0, #24
	cmp	r1, r3
	beq	.L18
	add	r3, sp, #40
	add	r6, r0, #32
	add	r10, r0, #48
	mov	r8, #0
	str	r3, [sp, #8]
	strd	r3, r3, [sp, #24]
	str	r6, [sp, #4]
	str	r1, [sp, #20]
	b	.L79
.L63:
	mov	r2, r5
	cbz	r5, .L66
	mov	r0, r9
	str	r1, [sp]
	bl	memcmp(PLT)
	ldr	r1, [sp]
	cmp	r0, #0
	bne	.L65
.L66:
	subs	r0, r5, r7
	bne	.L65
.L67:
	add	r2, fp, #8
	ldr	r3, [sp, #8]
	cmp	r6, r2
	beq	.L130
	cmp	r9, r3
	beq	.L71
	ldr	r2, [sp, #40]
	ldr	r1, [fp, #8]
	strd	r9, r5, [fp]
	str	r2, [fp, #8]
	cmp	r6, #0
	beq	.L77
	str	r1, [sp, #40]
	str	r6, [sp, #32]
.L76:
	str	r8, [sp, #36]
	strb	r8, [r6]
	ldr	r0, [sp, #32]
	ldr	r3, [sp, #8]
	cmp	r0, r3
	beq	.L53
.L129:
	ldr	r1, [sp, #40]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L53:
	ldr	r3, [sp, #4]
	add	r10, r10, #24
	adds	r3, r3, #24
	str	r3, [sp, #4]
	ldrd	r2, r3, [sp, #16]
	cmp	r3, r2
	beq	.L18
.L79:
	ldr	r3, [sp, #12]
	ldr	r5, [r10, #-20]
	ldr	r9, [r10, #-24]
	ldr	r4, [r3, #4]
	ldr	r1, [r3]
	cmp	r5, r4
	str	r10, [sp, #16]
	bhi	.L131
	mov	r2, r5
	cmp	r5, #0
	beq	.L132
.L22:
	mov	r0, r9
	bl	memcmp(PLT)
	cmp	r0, #0
	bne	.L23
	subs	r0, r5, r4
	bne	.L23
.L32:
	ldr	r3, [sp, #8]
	str	r3, [sp, #32]
	ldr	r3, [sp, #4]
.L128:
	mov	r6, r3
	cmp	r9, r3
	beq	.L30
	ldr	r3, [r10, #-16]
	str	r9, [sp, #32]
	str	r3, [sp, #40]
.L54:
	ldr	r3, [sp, #4]
	sub	r4, r10, #40
	str	r5, [sp, #36]
	strd	r3, r8, [r10, #-24]
	strb	r8, [r10, #-16]
.L55:
	ldrd	r1, r7, [r4, #-8]
	add	fp, r4, #16
	cmp	r7, r5
	bcs	.L63
	mov	r0, r5
	cbz	r7, .L65
	mov	r2, r7
	mov	r0, r9
	str	r1, [sp]
	bl	memcmp(PLT)
	ldr	r1, [sp]
	cmp	r0, #0
	beq	.L66
.L65:
	cmp	r0, #0
	bge	.L67
	add	r3, r4, #24
	cmp	r6, r3
	beq	.L133
	cmp	r1, r4
	beq	.L56
	ldr	r3, [r4]
	ldr	r2, [r4, #24]
	str	r1, [r4, #16]
	str	r7, [r4, #20]
	str	r3, [r4, #24]
	cbz	r6, .L62
	str	r6, [r4, #-8]
	str	r2, [r4]
.L59:
	str	r8, [r4, #-4]
	subs	r4, r4, #24
	strb	r8, [r6]
	ldr	r6, [r4, #16]
	ldrd	r9, r5, [sp, #32]
	b	.L55
.L133:
	cmp	r1, r4
	beq	.L56
	ldr	r3, [r4]
	str	r1, [r4, #16]
	strd	r7, r3, [r4, #20]
.L62:
	mov	r6, r4
	str	r4, [r4, #-8]
	b	.L59
.L56:
	sub	r3, r4, #8
	cmp	fp, r3
	beq	.L82
	cbz	r7, .L60
	cmp	r7, #1
	beq	.L134
	mov	r2, r7
	mov	r0, r6
	bl	memcpy(PLT)
	ldr	r7, [r4, #-4]
	ldr	r6, [r4, #16]
.L60:
	str	r7, [r4, #20]
	strb	r8, [r6, r7]
	ldr	r6, [r4, #-8]
	b	.L59
.L23:
	cmp	r0, #0
	bge	.L32
	ldr	r3, [sp, #8]
	str	r3, [sp, #32]
	ldr	r3, [sp, #4]
.L125:
	cmp	r9, r3
	beq	.L28
	ldr	r3, [r10, #-16]
	str	r9, [sp, #32]
	str	r3, [sp, #40]
.L33:
	ldr	r3, [sp, #12]
	sub	r7, r10, #24
	str	r5, [sp, #36]
	subs	r7, r7, r3
	ldr	r3, [sp, #4]
	cmp	r7, #0
	strd	r3, r8, [r10, #-24]
	strb	r8, [r10, #-16]
	ble	.L127
	sub	r7, r10, r7
	sub	r5, r10, #40
	mov	r4, r10
	b	.L43
.L35:
	cmp	r5, r1
	beq	.L36
	ldr	r3, [r4, #-44]
	str	r3, [r4, #-20]
	ldr	r3, [r4, #-40]
	ldr	r2, [r4, #-16]
	str	r1, [r4, #-24]
	str	r3, [r4, #-16]
	cbz	r0, .L42
	mov	r1, r0
	sub	r6, r4, #24
	str	r2, [r4, #-40]
	str	r0, [r4, #-48]
.L39:
	str	r8, [r4, #-44]
	subs	r5, r5, #24
	mov	r4, r6
	cmp	r7, r6
	strb	r8, [r1]
	beq	.L127
.L43:
	ldr	r0, [r4, #-24]
	sub	r3, r4, #16
	ldr	r1, [r4, #-48]
	cmp	r0, r3
	bne	.L35
	cmp	r5, r1
	beq	.L36
	ldr	r3, [r4, #-44]
	str	r3, [r4, #-20]
	ldr	r3, [r4, #-40]
	str	r1, [r4, #-24]
	str	r3, [r4, #-16]
.L42:
	mov	r1, r5
	sub	r6, r4, #24
	str	r5, [r4, #-48]
	b	.L39
.L36:
	ldr	r2, [r4, #-44]
	sub	r6, r4, #24
	cbz	r2, .L40
	cmp	r2, #1
	beq	.L135
	bl	memcpy(PLT)
	ldr	r0, [r4, #-24]
	ldr	r2, [r4, #-44]
.L40:
	str	r2, [r4, #-20]
	strb	r8, [r0, r2]
	ldr	r1, [r4, #-48]
	b	.L39
.L127:
	ldr	r3, [sp, #12]
	ldr	r0, [r3], #8
	cmp	r0, r3
	mov	r1, r0
	ldrd	r3, r2, [sp, #32]
	beq	.L136
	ldr	r4, [sp, #8]
	cmp	r3, r4
	beq	.L45
	ldr	r4, [sp, #12]
	strd	r3, r2, [r4]
	ldr	r3, [sp, #40]
	ldr	r2, [r4, #8]
	str	r3, [r4, #8]
	cmp	r0, #0
	beq	.L51
	str	r0, [sp, #32]
	str	r2, [sp, #40]
.L50:
	str	r8, [sp, #36]
	strb	r8, [r1]
	ldr	r0, [sp, #32]
	ldr	r3, [sp, #8]
	cmp	r0, r3
	bne	.L129
	b	.L53
.L131:
	mov	r0, r5
	cmp	r4, #0
	beq	.L23
	mov	r2, r4
	b	.L22
.L132:
	rsbs	r4, r4, #0
	cmp	r4, #0
	beq	.L32
	ldr	r3, [sp, #8]
	str	r3, [sp, #32]
	ldr	r3, [sp, #4]
	bge	.L128
	b	.L125
.L18:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L130:
	cmp	r9, r3
	beq	.L71
	ldr	r2, [sp, #40]
	strd	r9, r5, [fp]
	str	r2, [fp, #8]
.L77:
	ldr	r3, [sp, #8]
	str	r3, [sp, #32]
	ldrd	r3, r6, [sp, #24]
	str	r3, [sp, #8]
	b	.L76
.L134:
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [r6]
	ldr	r7, [r4, #-4]
	ldr	r6, [r4, #16]
	b	.L60
.L30:
	ldrd	r1, r9, [sp, #4]
	adds	r2, r5, #1
	mov	r0, r9
	bl	memcpy(PLT)
	b	.L54
.L136:
	ldr	r1, [sp, #8]
	cmp	r3, r1
	beq	.L45
	ldr	r1, [sp, #12]
	strd	r3, r2, [r1]
	ldr	r3, [sp, #40]
	str	r3, [r1, #8]
.L51:
	ldr	r3, [sp, #8]
	str	r3, [sp, #32]
	add	r3, sp, #40
	mov	r1, r3
	str	r3, [sp, #8]
	b	.L50
.L71:
	cbz	r5, .L74
	cmp	r5, #1
	beq	.L137
	mov	r2, r5
	mov	r1, r9
	mov	r0, r6
	bl	memcpy(PLT)
.L74:
	ldr	r2, [sp, #36]
	movs	r1, #0
	ldr	r3, [fp]
	str	r2, [fp, #4]
	strb	r1, [r3, r2]
	ldr	r6, [sp, #32]
	b	.L76
.L135:
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [r0]
	ldr	r0, [r4, #-24]
	ldr	r2, [r4, #-44]
	b	.L40
.L82:
	mov	r6, r1
	b	.L59
.L45:
	cbz	r2, .L48
	cmp	r2, #1
	beq	.L138
	ldr	r1, [sp, #8]
	bl	memcpy(PLT)
	ldr	r3, [sp, #12]
	ldr	r2, [sp, #36]
	ldr	r0, [r3]
.L48:
	ldr	r3, [sp, #12]
	str	r2, [r3, #4]
	movs	r3, #0
	strb	r3, [r0, r2]
	ldr	r1, [sp, #32]
	b	.L50
.L28:
	ldrd	r1, r0, [sp, #4]
	adds	r2, r5, #1
	bl	memcpy(PLT)
	b	.L33
.L138:
	ldrb	r3, [sp, #40]	@ zero_extendqisi2
	strb	r3, [r0]
	ldr	r3, [sp, #12]
	ldr	r2, [sp, #36]
	ldr	r0, [r3]
	b	.L48
.L137:
	ldrb	r2, [r9]	@ zero_extendqisi2
	strb	r2, [r6]
	b	.L74
	.cantunwind
	.fnend
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0, .-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0, %function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0:
	.fnstart
.LFB8363:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	ip, r2, #-1
	mov	r7, r2
	sub	sp, sp, #60
	add	ip, ip, ip, lsr #31
	mov	fp, r0
	mov	r6, r3
	asr	ip, ip, #1
	cmp	r1, ip
	str	r1, [sp, #16]
	bge	.L140
	mov	r5, r1
	mov	r9, #24
	strd	ip, r2, [sp, #20]
	str	r3, [sp, #28]
	b	.L154
.L141:
	mov	r2, r7
	cbz	r7, .L144
	mov	r0, r8
	strd	r1, r3, [sp, #8]
	bl	memcmp(PLT)
	ldrd	r1, r3, [sp, #8]
	cmp	r0, #0
	bne	.L143
.L144:
	subs	r0, r7, r10
	bne	.L143
.L145:
	mul	r5, r9, r5
	add	r1, r4, #8
	add	r10, fp, r5
	add	r3, r10, #8
	ldr	r0, [fp, r5]
	cmp	r0, r3
	beq	.L238
	cmp	r8, r1
	beq	.L147
	ldr	r2, [r10, #8]
	str	r8, [fp, r5]
	str	r7, [r10, #4]
	ldr	r3, [r4, #8]
	str	r3, [r10, #8]
	cmp	r0, #0
	beq	.L199
	str	r0, [r4]
	str	r2, [r4, #8]
.L150:
	movs	r3, #0
	str	r3, [r4, #4]
	strb	r3, [r0]
	ldr	r3, [sp, #20]
	cmp	r6, r3
	bge	.L239
	mov	r5, r6
.L154:
	adds	r6, r5, #1
	lsls	r6, r6, #1
	subs	r3, r6, #1
	str	r3, [sp, #4]
	mov	r2, r3
	mul	r3, r9, r6
	mul	r2, r9, r2
	add	r4, fp, r3
	ldr	r8, [fp, r3]
	add	r3, fp, r2
	ldr	r7, [r4, #4]
	ldr	r1, [fp, r2]
	ldr	r10, [r3, #4]
	cmp	r7, r10
	bls	.L141
	mov	r0, r7
	cmp	r10, #0
	beq	.L143
	mov	r2, r10
	mov	r0, r8
	strd	r1, r3, [sp, #8]
	bl	memcmp(PLT)
	ldrd	r1, r3, [sp, #8]
	cmp	r0, #0
	beq	.L144
.L143:
	cmp	r0, #0
	it	lt
	movlt	r4, r3
	ldr	r3, [sp, #4]
	itee	ge
	movge	r3, r6
	movlt	r8, r1
	movlt	r7, r10
	mov	r6, r3
	b	.L145
.L238:
	cmp	r8, r1
	beq	.L147
	str	r8, [fp, r5]
	mov	r0, r1
	str	r7, [r10, #4]
	ldr	r3, [r4, #8]
	str	r3, [r10, #8]
.L153:
	str	r1, [r4]
	b	.L150
.L147:
	cmp	r10, r4
	beq	.L198
	cbz	r7, .L151
	cmp	r7, #1
	beq	.L240
	mov	r2, r7
	bl	memcpy(PLT)
	ldr	r0, [fp, r5]
	ldr	r7, [r4, #4]
.L151:
	str	r7, [r10, #4]
	mov	r3, #0
	strb	r3, [r0, r7]
	ldr	r0, [r4]
	b	.L150
.L239:
	mov	r3, r6
	ldrd	r7, r6, [sp, #24]
.L155:
	lsls	r2, r7, #31
	bmi	.L157
	subs	r7, r7, #2
	add	r7, r7, r7, lsr #31
	cmp	r3, r7, asr #1
	beq	.L241
.L157:
	mov	r7, r6
	add	r5, sp, #40
	ldr	r2, [r6, #4]
	str	r5, [sp, #32]
	ldr	r1, [r7], #8
	cmp	r1, r7
	beq	.L166
	ldr	r0, [r6, #8]
	str	r1, [sp, #32]
	str	r0, [sp, #40]
.L167:
	str	r7, [r6]
	subs	r7, r3, #1
	mov	r8, r2
	str	r2, [sp, #36]
	add	r7, r7, r7, lsr #31
	movs	r2, #0
	str	r2, [r6, #4]
	strb	r2, [r6, #8]
	asrs	r7, r7, #1
	ldr	r2, [sp, #16]
	cmp	r2, r3
	bge	.L168
	mov	r10, r3
	str	r5, [sp, #12]
.L184:
	movs	r3, #24
	mul	r9, r3, r7
	add	r6, fp, r9
	ldr	r3, [fp, r9]
	ldr	r5, [r6, #4]
	cmp	r5, r8
	bhi	.L242
	mov	r2, r5
	cbz	r5, .L172
.L170:
	mov	r0, r3
	str	r1, [sp, #8]
	str	r3, [sp, #4]
	bl	memcmp(PLT)
	ldrd	r3, r1, [sp, #4]
	mov	r2, r0
	cbnz	r0, .L171
.L172:
	subs	r2, r5, r8
	bne	.L171
	movs	r4, #24
	ldr	r5, [sp, #12]
	mla	r4, r4, r10, fp
.L174:
	mov	r3, r4
	ldr	r0, [r3], #8
	cmp	r0, r3
	beq	.L194
.L185:
	cmp	r1, r5
	beq	.L186
	ldr	r3, [sp, #40]
	ldr	r2, [r4, #8]
	str	r1, [r4]
	str	r8, [r4, #4]
	str	r3, [r4, #8]
	cbz	r0, .L192
	str	r0, [sp, #32]
	str	r2, [sp, #40]
.L191:
	movs	r3, #0
	str	r3, [sp, #36]
	strb	r3, [r0]
	ldr	r0, [sp, #32]
	cmp	r0, r5
	beq	.L139
	ldr	r1, [sp, #40]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L139:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L171:
	movs	r0, #24
	cmp	r2, #0
	mul	r10, r0, r10
	add	r4, fp, r10
	ldr	r0, [fp, r10]
	blt	.L243
	mov	r3, r4
	ldr	r5, [sp, #12]
	ldr	r0, [r3], #8
	cmp	r0, r3
	bne	.L185
.L194:
	cmp	r1, r5
	beq	.L244
	ldr	r3, [sp, #40]
	strd	r1, r8, [r4]
	str	r3, [r4, #8]
.L192:
	str	r5, [sp, #32]
	add	r5, sp, #40
	mov	r0, r5
	b	.L191
.L243:
	add	r2, r4, #8
	cmp	r0, r2
	add	r2, r6, #8
	beq	.L245
	cmp	r3, r2
	beq	.L176
	ldr	r1, [r4, #8]
	str	r3, [fp, r10]
	str	r5, [r4, #4]
	ldr	r3, [r6, #8]
	str	r3, [r4, #8]
	cbz	r0, .L205
	str	r0, [fp, r9]
	str	r1, [r6, #8]
.L179:
	subs	r3, r7, #1
	movs	r2, #0
	str	r2, [r6, #4]
	add	r3, r3, r3, lsr #31
	strb	r2, [r0]
	ldr	r2, [sp, #16]
	asrs	r3, r3, #1
	cmp	r2, r7
	bge	.L246
	mov	r10, r7
	mov	r7, r3
	ldrd	r1, r8, [sp, #32]
	b	.L184
.L242:
	mov	r2, r5
	cmp	r8, #0
	beq	.L171
	mov	r2, r8
	b	.L170
.L176:
	cmp	r6, r4
	beq	.L204
	cbz	r5, .L180
	cmp	r5, #1
	beq	.L247
	mov	r2, r5
	mov	r1, r3
	bl	memcpy(PLT)
	ldr	r0, [fp, r10]
	ldr	r5, [r6, #4]
.L180:
	str	r5, [r4, #4]
	mov	r3, #0
	strb	r3, [r0, r5]
	ldr	r0, [fp, r9]
	b	.L179
.L245:
	cmp	r2, r3
	beq	.L176
	str	r3, [fp, r10]
	mov	r0, r2
	str	r5, [r4, #4]
	ldr	r3, [r6, #8]
	str	r3, [r4, #8]
.L182:
	str	r0, [fp, r9]
	b	.L179
.L205:
	mov	r0, r2
	b	.L182
.L199:
	mov	r0, r1
	b	.L153
.L247:
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r0]
	mov	r3, #0
	ldr	r0, [fp, r10]
	ldr	r5, [r6, #4]
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	ldr	r0, [fp, r9]
	b	.L179
.L240:
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [r0]
	mov	r3, #0
	ldr	r0, [fp, r5]
	ldr	r7, [r4, #4]
	str	r7, [r10, #4]
	strb	r3, [r0, r7]
	ldr	r0, [r4]
	b	.L150
.L246:
	ldr	r5, [sp, #12]
	mov	r4, r6
	ldrd	r1, r8, [sp, #32]
	b	.L174
.L241:
	lsls	r3, r3, #1
	movs	r5, #24
	mov	ip, r4
	mla	r5, r3, r5, r5
	adds	r3, r3, #1
	ldr	r0, [ip], #8
	add	r7, fp, r5
	cmp	r0, ip
	add	ip, r7, #8
	ldr	r1, [fp, r5]
	ldr	r2, [r7, #4]
	beq	.L248
	cmp	ip, r1
	beq	.L159
	strd	r1, r2, [r4]
	ldr	r1, [r4, #8]
	ldr	r2, [r7, #8]
	str	r2, [r4, #8]
	cmp	r0, #0
	beq	.L202
	str	r0, [fp, r5]
	str	r1, [r7, #8]
.L162:
	movs	r2, #0
	mov	r4, r7
	str	r2, [r7, #4]
	strb	r2, [r0]
	b	.L157
.L166:
	adds	r2, r2, #1
	mov	r1, r7
	mov	r0, r5
	str	r3, [sp, #4]
	bl	memcpy(PLT)
	ldr	r2, [r6, #4]
	ldr	r3, [sp, #4]
	mov	r1, r5
	b	.L167
.L244:
	mov	r0, r3
.L186:
	cmp	r8, #0
	beq	.L189
	cmp	r8, #1
	beq	.L249
	mov	r2, r8
	mov	r1, r5
	bl	memcpy(PLT)
	ldr	r8, [sp, #36]
.L189:
	ldr	r3, [r4]
	movs	r2, #0
	str	r8, [r4, #4]
	strb	r2, [r3, r8]
	ldr	r0, [sp, #32]
	b	.L191
.L204:
	mov	r0, r3
	b	.L179
.L198:
	mov	r0, r8
	b	.L150
.L140:
	ldr	r3, [sp, #16]
	movs	r4, #24
	mla	r4, r4, r3, r0
	b	.L155
.L168:
	mov	r3, r4
	ldr	r0, [r3], #8
	cmp	r0, r3
	bne	.L185
	mov	r3, r0
	b	.L194
.L249:
	ldrb	r3, [sp, #40]	@ zero_extendqisi2
	strb	r3, [r0]
	ldr	r8, [sp, #36]
	b	.L189
.L159:
	cmp	r7, r4
	beq	.L201
	cbz	r2, .L163
	cmp	r2, #1
	beq	.L250
	str	r3, [sp, #4]
	bl	memcpy(PLT)
	ldr	r2, [r7, #4]
	ldr	r0, [r4]
	ldr	r3, [sp, #4]
.L163:
	movs	r1, #0
	str	r2, [r4, #4]
	strb	r1, [r0, r2]
	ldr	r0, [fp, r5]
	b	.L162
.L248:
	cmp	ip, r1
	beq	.L159
	strd	r1, r2, [r4]
	mov	r0, ip
	ldr	r2, [r7, #8]
	str	r2, [r4, #8]
.L165:
	str	r0, [fp, r5]
	b	.L162
.L202:
	mov	r0, ip
	b	.L165
.L250:
	ldrb	r2, [r1]	@ zero_extendqisi2
	strb	r2, [r0]
	ldr	r2, [r7, #4]
	ldr	r0, [r4]
	b	.L163
.L201:
	mov	r0, r1
	b	.L162
	.cantunwind
	.fnend
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0, .-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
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
.LFB2333:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	mov	r3, r0
	ldr	r0, [r2], #8
	cmp	r0, r2
	beq	.L251
	ldr	r1, [r3, #8]
	adds	r1, r1, #1
	b	_ZdlPvj(PLT)
.L251:
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%s: %d %s\012\000"
	.align	2
.LC1:
	.ascii	"ok\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4toldPKcRKSt10error_code.isra.0, %function
_ZL4toldPKcRKSt10error_code.isra.0:
	.fnstart
.LFB8366:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	.pad #32
	sub	sp, sp, #32
	cbnz	r1, .L254
	ldr	ip, .L261
	mov	r2, r0
	ldr	r1, .L261+4
	mov	r3, r4
.LPIC2:
	add	ip, pc
	movs	r0, #2
.LPIC1:
	add	r1, pc
	str	ip, [sp]
.LEHB1:
	bl	__printf_chk(PLT)
.L253:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L254:
	ldr	r3, [r2]
	add	r6, sp, #8
	mov	r1, r2
	mov	r0, r6
	mov	r2, r4
	ldr	r3, [r3, #16]
	blx	r3
.LEHE1:
	ldr	r1, .L261+8
	ldr	r0, [sp, #8]
	mov	r3, r4
	str	r0, [sp]
.LPIC3:
	add	r1, pc
	mov	r2, r5
	movs	r0, #2
.LEHB2:
	bl	__printf_chk(PLT)
.LEHE2:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L253
.L258:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB3:
	bl	__cxa_end_cleanup(PLT)
.LEHE3:
.L262:
	.align	2
.L261:
	.word	.LC1-(.LPIC2+4)
	.word	.LC0-(.LPIC1+4)
	.word	.LC0-(.LPIC3+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA8366:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE8366-.LLSDACSB8366
.LLSDACSB8366:
	.uleb128 .LEHB1-.LFB8366
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB2-.LFB8366
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L258-.LFB8366
	.uleb128 0
	.uleb128 .LEHB3-.LFB8366
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
.LLSDACSE8366:
	.text
	.fnend
	.size	_ZL4toldPKcRKSt10error_code.isra.0, .-_ZL4toldPKcRKSt10error_code.isra.0
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv,"axG",%progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv, %function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv:
	.fnstart
.LFB3839:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L278
	ldr	r3, .L278+4
	sub	sp, sp, #12
.LPIC4:
	add	r5, pc
	ldr	r4, [r5, r3]
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L264
	ldr	r3, [r0, #4]
	subs	r2, r3, #1
	cmp	r3, #1
	str	r2, [r0, #4]
	beq	.L276
.L263:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L264:
	adds	r2, r0, #4
	dmb	ish
.L274:
	ldrex	r3, [r2]
	subs	r1, r3, #1
	strex	ip, r1, [r2]
	cmp	ip, #0
	bne	.L274
	cmp	r3, #1
	dmb	ish
	bne	.L263
.L276:
	ldr	r3, .L278+8
	ldr	r2, [r0]
	ldr	r3, [r5, r3]
	ldr	r2, [r2, #8]
	cmp	r2, r3
	bne	.L277
.L268:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L269
	ldr	r3, [r0, #8]
	subs	r2, r3, #1
	str	r2, [r0, #8]
.L270:
	cmp	r3, #1
	bne	.L263
	ldr	r3, .L278+12
	ldr	r2, [r0]
	ldr	r3, [r5, r3]
	ldr	r1, [r2, #12]
	cmp	r1, r3
	bne	.L272
	ldr	r3, [r2, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	bx	r3
.L269:
	add	r2, r0, #8
	dmb	ish
.L273:
	ldrex	r3, [r2]
	subs	r1, r3, #1
	strex	r4, r1, [r2]
	cmp	r4, #0
	bne	.L273
	dmb	ish
	b	.L270
.L277:
	str	r0, [sp, #4]
	blx	r2
	ldr	r0, [sp, #4]
	b	.L268
.L272:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	bx	r1	@ indirect register sibling call
.L279:
	.align	2
.L278:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC4+4)
	.word	__libc_single_threaded(GOT)
	.word	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv(GOT)
	.word	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv, .-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
	.section	.rodata._ZNKSt10filesystem7__cxx114path8filenameEv.str1.4,"aMS",%progbits,1
	.align	2
.LC2:
	.ascii	"basic_string::_M_create\000"
	.section	.text._ZNKSt10filesystem7__cxx114path8filenameEv,"axG",%progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNKSt10filesystem7__cxx114path8filenameEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt10filesystem7__cxx114path8filenameEv, %function
_ZNKSt10filesystem7__cxx114path8filenameEv:
	.fnstart
.LFB5726:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r5, [r1, #4]
	cbz	r5, .L310
	ldr	r3, [r1, #24]
	mov	r6, r1
	and	r3, r3, #3
	cmp	r3, #3
	beq	.L311
	cbnz	r3, .L290
	ldr	r2, [r1]
	add	r2, r2, r5
	ldrb	r2, [r2, #-1]	@ zero_extendqisi2
	cmp	r2, #47
	beq	.L312
	add	r0, r1, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List3endEv(PLT)
	ldr	r3, [r6, #24]
	ands	r3, r3, #3
	ittt	eq
	subeq	r6, r0, #32
	ldreq	r3, [r0, #-8]
	andeq	r3, r3, #3
	cmp	r3, #3
	beq	.L313
.L290:
	movs	r3, #0
	add	r2, r4, #8
	add	r0, r4, #24
	strd	r2, r3, [r4]
	strb	r3, [r4, #8]
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.L280:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L310:
	add	r3, r0, #8
	strb	r5, [r4, #8]
	strd	r3, r5, [r4]
	adds	r0, r0, #24
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L311:
	adds	r0, r0, #8
	str	r0, [r4]
	cmp	r5, #15
	ldr	r7, [r1]
	bhi	.L314
	cmp	r5, #1
	bne	.L287
	ldrb	r3, [r7]	@ zero_extendqisi2
	strb	r3, [r4, #8]
.L288:
	movs	r3, #0
	str	r5, [r4, #4]
	add	r1, r6, #24
	strb	r3, [r0, r5]
	add	r0, r4, #24
.LEHB4:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_(PLT)
.LEHE4:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L312:
	add	r2, r0, #8
	strb	r3, [r4, #8]
	strd	r2, r3, [r4]
	adds	r0, r0, #24
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L314:
	cmp	r5, #0
	blt	.L295
	adds	r0, r5, #1
	bmi	.L296
.LEHB5:
	bl	_Znwj(PLT)
.LEHE5:
	str	r5, [r4, #8]
	str	r0, [r4]
.L287:
	mov	r1, r7
	mov	r2, r5
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L288
.L313:
	ldr	r5, [r6, #4]
	add	r0, r4, #8
	str	r0, [r4]
	cmp	r5, #15
	ldr	r7, [r6]
	bhi	.L315
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r7]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L299
	cbnz	r5, .L297
.L299:
	movs	r3, #0
	str	r5, [r4, #4]
	add	r1, r6, #24
	strb	r3, [r0, r5]
	add	r0, r4, #24
.LEHB6:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_(PLT)
.LEHE6:
	b	.L280
.L315:
	cmp	r5, #0
	blt	.L295
	adds	r0, r5, #1
	bmi	.L296
.LEHB7:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L297:
	mov	r1, r7
	mov	r2, r5
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L299
.L296:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L295:
	ldr	r0, .L316
.LPIC5:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L303:
.L309:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE7:
.L304:
	b	.L309
.L317:
	.align	2
.L316:
	.word	.LC2-(.LPIC5+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5726:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5726-.LLSDACSB5726
.LLSDACSB5726:
	.uleb128 .LEHB4-.LFB5726
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L303-.LFB5726
	.uleb128 0
	.uleb128 .LEHB5-.LFB5726
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB6-.LFB5726
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L304-.LFB5726
	.uleb128 0
	.uleb128 .LEHB7-.LFB5726
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
.LLSDACSE5726:
	.section	.text._ZNKSt10filesystem7__cxx114path8filenameEv,"axG",%progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.fnend
	.size	_ZNKSt10filesystem7__cxx114path8filenameEv, .-_ZNKSt10filesystem7__cxx114path8filenameEv
	.section	.text._ZNSt10filesystem6existsERKNS_7__cxx114pathE,"axG",%progbits,_ZNSt10filesystem6existsERKNS_7__cxx114pathE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem6existsERKNS_7__cxx114pathE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem6existsERKNS_7__cxx114pathE, %function
_ZNSt10filesystem6existsERKNS_7__cxx114pathE:
	.fnstart
.LFB5887:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.save {lr}
	mov	r1, r0
	.pad #12
	sub	sp, sp, #12
	mov	r0, sp
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE(PLT)
	ldrb	r0, [sp]	@ zero_extendqisi2
	adds	r0, r0, #1
	uxtb	r0, r0
	cmp	r0, #1
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.fnend
	.size	_ZNSt10filesystem6existsERKNS_7__cxx114pathE, .-_ZNSt10filesystem6existsERKNS_7__cxx114pathE
	.section	.text._ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev,"axG",%progbits,_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev, %function
_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev:
	.fnstart
.LFB6550:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0]
	push	{r4, lr}
	mov	r4, r0
	cbz	r1, .L321
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE(PLT)
.L321:
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev, .-_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev
	.weak	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	.thumb_set _ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev,_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev
	.section	.text._ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_,"axG",%progbits,_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_, %function
_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_:
	.fnstart
.LFB5659:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	adds	r0, r0, #8
	mov	r6, r1
	mov	r7, r2
	str	r0, [r4]
	ldrd	r8, r5, [r1]
	cmp	r5, #15
	bhi	.L346
	cmp	r5, #1
	bne	.L331
	ldrb	r3, [r8]	@ zero_extendqisi2
	strb	r3, [r4, #8]
.L332:
	add	r1, r6, #24
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB8:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_(PLT)
.LEHE8:
	mov	r1, r7
	mov	r0, r4
.LEHB9:
	bl	_ZNSt10filesystem7__cxx114pathdVERKS1_(PLT)
.LEHE9:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L331:
	cmp	r5, #0
	beq	.L332
	mov	r1, r8
	mov	r2, r5
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L332
.L346:
	cmp	r5, #0
	blt	.L347
	adds	r0, r5, #1
	bmi	.L348
.LEHB10:
	bl	_Znwj(PLT)
	mov	r1, r8
	mov	r2, r5
	str	r5, [r4, #8]
	str	r0, [r4]
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L332
.L348:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L347:
	ldr	r0, .L349
.LPIC6:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L338:
	b	.L345
.L337:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L345:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE10:
.L350:
	.align	2
.L349:
	.word	.LC2-(.LPIC6+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5659:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5659-.LLSDACSB5659
.LLSDACSB5659:
	.uleb128 .LEHB8-.LFB5659
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L338-.LFB5659
	.uleb128 0
	.uleb128 .LEHB9-.LFB5659
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L337-.LFB5659
	.uleb128 0
	.uleb128 .LEHB10-.LFB5659
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
.LLSDACSE5659:
	.section	.text._ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_,"axG",%progbits,_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_, .-_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_
	.section	.text._ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE,"axG",%progbits,_ZNSt10filesystem7__cxx1115directory_entryC5ERKNS0_4pathE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE, %function
_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE:
	.fnstart
.LFB5756:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r5, [r1, #4]
	.pad #12
	sub	sp, sp, #12
	adds	r0, r0, #8
	str	r0, [r4]
	mov	r6, r1
	cmp	r5, #15
	ldr	r7, [r1]
	bhi	.L372
	cmp	r5, #1
	bne	.L356
	ldrb	r3, [r7]	@ zero_extendqisi2
	strb	r3, [r4, #8]
.L357:
	str	r5, [r4, #4]
	movs	r3, #0
	strb	r3, [r0, r5]
	add	r5, r4, #24
	add	r1, r6, #24
	mov	r0, r5
.LEHB11:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_(PLT)
.LEHE11:
	movs	r3, #0
	mov	r1, r4
	mov	r0, sp
	strb	r3, [r4, #28]
.LEHB12:
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE(PLT)
.LEHE12:
	ldrb	r3, [sp]	@ zero_extendqisi2
	mov	r0, r4
	strb	r3, [r4, #28]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L356:
	cmp	r5, #0
	beq	.L357
	mov	r1, r7
	mov	r2, r5
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L357
.L372:
	cmp	r5, #0
	blt	.L373
	adds	r0, r5, #1
	bmi	.L374
.LEHB13:
	bl	_Znwj(PLT)
	mov	r1, r7
	mov	r2, r5
	str	r5, [r4, #8]
	str	r0, [r4]
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L357
.L374:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L373:
	ldr	r0, .L375
.LPIC7:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L363:
	b	.L371
.L362:
	mov	r0, r5
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L371:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE13:
.L376:
	.align	2
.L375:
	.word	.LC2-(.LPIC7+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5756:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5756-.LLSDACSB5756
.LLSDACSB5756:
	.uleb128 .LEHB11-.LFB5756
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L363-.LFB5756
	.uleb128 0
	.uleb128 .LEHB12-.LFB5756
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L362-.LFB5756
	.uleb128 0
	.uleb128 .LEHB13-.LFB5756
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
.LLSDACSE5756:
	.section	.text._ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE,"axG",%progbits,_ZNSt10filesystem7__cxx1115directory_entryC5ERKNS0_4pathE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE, .-_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE
	.weak	_ZNSt10filesystem7__cxx1115directory_entryC1ERKNS0_4pathE
	.thumb_set _ZNSt10filesystem7__cxx1115directory_entryC1ERKNS0_4pathE,_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.str1.4,"aMS",%progbits,1
	.align	2
.LC3:
	.ascii	"basic_string: construction from null is not valid\000"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC5IS3_EEPKcRKS3_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_:
	.fnstart
.LFB6571:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	add	r7, r0, #8
	str	r7, [r0]
	cbz	r1, .L388
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	cmp	r0, #15
	bhi	.L389
	cmp	r0, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L382
	cbnz	r0, .L380
.L382:
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r7, r5]
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L389:
	adds	r0, r0, #1
	bl	_Znwj(PLT)
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.L380:
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl	memcpy(PLT)
	ldr	r7, [r4]
	movs	r3, #0
	str	r5, [r4, #4]
	mov	r0, r4
	strb	r3, [r7, r5]
	pop	{r3, r4, r5, r6, r7, pc}
.L388:
	ldr	r0, .L390
.LPIC8:
	add	r0, pc
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L391:
	.align	2
.L390:
	.word	.LC3-(.LPIC8+4)
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	.thumb_set _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_:
	.fnstart
.LFB6580:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, r1
	beq	.L411
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	ldr	r6, [r1]
	sub	sp, sp, #24
	mov	r8, r0
	ldr	r7, [r5], #8
	mov	r4, r1
	cmp	r5, r7
	beq	.L414
	add	r3, r1, #8
	ldr	r9, [r0, #8]
	cmp	r6, r3
	beq	.L415
	str	r6, [r0]
	str	r7, [r1]
	ldr	r3, [r1, #8]
	str	r3, [r0, #8]
.L405:
	str	r9, [r4, #8]
	ldr	r6, [r4, #4]
	ldr	r3, [r8, #4]
.L401:
	str	r6, [r8, #4]
	str	r3, [r4, #4]
.L392:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L411:
	bx	lr
.L414:
	add	r7, r1, #8
	ldr	r3, [r0, #4]
	cmp	r7, r6
	beq	.L416
	adds	r2, r3, #1
	mov	r1, r5
	mov	r0, r7
	ldr	r5, [r4, #8]
	bl	memcpy(PLT)
	str	r6, [r8]
	str	r7, [r4]
	str	r5, [r8, #8]
	ldr	r3, [r8, #4]
	ldr	r6, [r4, #4]
	b	.L401
.L415:
	ldr	r2, [r4, #4]
	mov	r1, r6
	mov	r0, r5
	adds	r2, r2, #1
	bl	memcpy(PLT)
	str	r7, [r4]
	str	r5, [r8]
	b	.L405
.L416:
	ldr	r6, [r1, #4]
	cbz	r3, .L417
	add	r9, r3, #1
	cbnz	r6, .L418
	mov	r2, r9
	mov	r1, r5
	mov	r0, r7
	bl	memcpy(PLT)
	ldrd	r3, r2, [r8]
	str	r2, [r4, #4]
	str	r6, [r8, #4]
	strb	r6, [r3]
	b	.L392
.L417:
	cbz	r6, .L419
	adds	r2, r6, #1
	mov	r1, r7
	mov	r0, r5
	str	r3, [sp, #4]
	bl	memcpy(PLT)
	ldr	r3, [sp, #4]
	ldrd	r2, r1, [r4]
	str	r1, [r8, #4]
	str	r3, [r4, #4]
	strb	r3, [r2]
	b	.L392
.L419:
	mov	r3, r6
	b	.L401
.L418:
	add	r10, r6, #1
	add	r6, sp, #8
	mov	r2, r10
	mov	r1, r7
	mov	r0, r6
	bl	memcpy(PLT)
	mov	r2, r9
	mov	r1, r5
	mov	r0, r7
	bl	memcpy(PLT)
	mov	r1, r6
	mov	r2, r10
	mov	r0, r5
	bl	memcpy(PLT)
	ldr	r6, [r4, #4]
	ldr	r3, [r8, #4]
	b	.L401
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0, %function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0:
	.fnstart
.LFB8373:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r3, r1, r0
	cmp	r3, #384
	ble	.L572
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	mov	fp, r2
	sub	sp, sp, #76
	cmp	r2, #0
	beq	.L573
	mov	r10, r1
	add	r2, r5, #24
	movw	lr, #43691
	movt	lr, 43690
	str	r2, [sp, #4]
	str	lr, [sp, #16]
.L423:
	sub	r1, r10, #24
	str	r1, [sp, #12]
	ldr	r1, [sp, #16]
	asrs	r2, r3, #3
	ldrd	r3, r4, [r5, #24]
	add	fp, fp, #-1
	ldr	r7, [r10, #-20]
	mul	r2, r1, r2
	movs	r1, #24
	asrs	r2, r2, #1
	mul	r2, r1, r2
	add	r8, r5, r2
	ldr	r9, [r5, r2]
	ldr	r6, [r8, #4]
	ldr	r2, [r10, #-24]
	cmp	r4, r6
	str	r2, [sp]
	bhi	.L574
	mov	r2, r4
	cmp	r4, #0
	beq	.L575
.L450:
	mov	r0, r3
	mov	r1, r9
	str	r3, [sp, #8]
	bl	memcmp(PLT)
	ldr	r3, [sp, #8]
	cmp	r0, #0
	bne	.L457
	subs	r0, r4, r6
	bne	.L457
	cmp	r7, r4
	bcc	.L505
.L564:
	ldr	r1, [sp]
	mov	r2, r4
	mov	r0, r3
	bl	memcmp(PLT)
	cmp	r0, #0
	bne	.L568
.L482:
	subs	r4, r4, r7
	bne	.L460
.L485:
	cmp	r7, r6
	bcc	.L576
	cbz	r6, .L487
	mov	r2, r6
.L483:
	ldr	r1, [sp]
	mov	r0, r9
	bl	memcmp(PLT)
	cmp	r0, #0
	bne	.L486
.L487:
	subs	r0, r6, r7
	bne	.L486
.L479:
	mov	r1, r8
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
.L476:
	ldr	r9, [sp, #4]
	mov	r8, r10
	b	.L502
.L494:
	cbz	r4, .L497
.L495:
	mov	r0, r7
	bl	memcmp(PLT)
	cbnz	r0, .L496
.L497:
	subs	r0, r4, r6
	bne	.L496
	cmp	r9, r8
	bcs	.L577
.L500:
	mov	r0, r9
	add	r9, r9, #24
	mov	r1, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
.L502:
	ldrd	r7, r4, [r5]
.L493:
	ldr	r6, [r9, #4]
	cmp	r6, r4
	bhi	.L578
	mov	r2, r6
	cbz	r6, .L491
.L489:
	ldr	r0, [r9]
	mov	r1, r7
	bl	memcmp(PLT)
	cmp	r0, #0
	bne	.L490
.L491:
	subs	r0, r6, r4
	bne	.L490
.L492:
	sub	r8, r8, #24
	mov	r2, r4
	ldrd	r1, r6, [r8]
	cmp	r4, r6
	bls	.L494
	mov	r2, r6
	mov	r0, r4
	cmp	r6, #0
	bne	.L495
.L496:
	cmp	r0, #0
	blt	.L492
	cmp	r9, r8
	bcc	.L500
.L577:
	mov	r2, fp
	mov	r1, r10
	mov	r0, r9
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0(PLT)
	sub	r3, r9, r5
	mov	r6, r3
	cmp	r3, #384
	ble	.L420
	cmp	fp, #0
	beq	.L579
	mov	r10, r9
	b	.L423
.L457:
	cmp	r0, #0
	blt	.L580
	cmp	r7, r4
	bcs	.L564
	cmp	r7, #0
	beq	.L581
.L515:
	mov	r2, r7
.L585:
	ldr	r1, [sp]
	mov	r0, r3
	bl	memcmp(PLT)
	cmp	r0, #0
	beq	.L482
.L568:
	bge	.L485
.L480:
	ldr	r1, [sp, #4]
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
	b	.L476
.L580:
	cmp	r7, r6
	bcc	.L582
	cbz	r6, .L583
.L511:
	mov	r2, r6
.L469:
	ldr	r1, [sp]
	mov	r0, r9
	str	r3, [sp, #8]
	bl	memcmp(PLT)
	ldr	r3, [sp, #8]
	cbnz	r0, .L472
	subs	r0, r6, r7
	bne	.L472
	cmp	r7, r4
	bcc	.L513
.L474:
	mov	r2, r4
	cbz	r4, .L478
.L454:
	ldr	r1, [sp]
	mov	r0, r3
	bl	memcmp(PLT)
	cbz	r0, .L478
.L477:
	cmp	r0, #0
	bge	.L480
.L461:
	ldr	r1, [sp, #12]
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
	b	.L476
.L583:
	rsbs	r0, r7, #0
	cmp	r7, #0
	beq	.L470
.L472:
	cmp	r0, #0
	blt	.L479
	cmp	r7, r4
	bcs	.L474
	cmp	r7, #0
	beq	.L470
.L513:
	ldr	r1, [sp]
	mov	r2, r7
	mov	r0, r3
	bl	memcmp(PLT)
	cmp	r0, #0
	bne	.L477
.L478:
	subs	r0, r4, r7
	bne	.L477
	ldr	r1, [sp, #4]
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
	b	.L476
.L578:
	mov	r2, r4
	mov	r0, r6
	cmp	r4, #0
	bne	.L489
.L490:
	cmp	r0, #0
	bge	.L492
	add	r9, r9, #24
	b	.L493
.L574:
	mov	r2, r6
	cmp	r6, #0
	bne	.L450
	cmp	r4, #0
	blt	.L584
	cmp	r7, r4
	bcs	.L564
	cmp	r7, #0
	beq	.L479
	mov	r2, r7
	b	.L585
.L420:
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L575:
	rsbs	r2, r6, #0
	cmp	r2, #0
	bne	.L586
	rsbs	r3, r7, #0
	cmp	r3, #0
	beq	.L479
	blt	.L480
	subs	r0, r6, r7
	beq	.L479
	b	.L486
.L505:
	cmp	r7, #0
	bne	.L515
	cmp	r4, #0
	blt	.L480
	mov	r0, r6
.L486:
	cmp	r0, #0
	bge	.L479
	ldr	r1, [sp, #12]
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
	b	.L476
.L582:
	cmp	r7, #0
	beq	.L587
.L510:
	mov	r2, r7
	b	.L469
.L579:
	mov	r4, r9
.L503:
	asrs	r3, r3, #3
	movw	r2, #43691
	movt	r2, 43690
	movs	r7, #24
	add	r8, sp, #32
	str	r6, [sp, #12]
	str	r4, [sp, #4]
	mov	r9, #0
	mul	fp, r2, r3
	add	r3, sp, #56
	mov	r6, r3
	str	r3, [sp]
	sub	r2, fp, #2
	mov	r3, r8
	mov	r8, r5
	asr	r10, r2, #1
	add	r2, sp, #48
	mov	r4, r10
	str	r2, [sp, #8]
	mla	r7, r7, r10, r5
	mov	r10, r2
	mov	r5, r3
	adds	r7, r7, #8
	b	.L434
.L424:
	ldr	r1, [r7]
	cmp	r2, r5
	strd	r2, r3, [sp, #24]
	it	eq
	addeq	r2, r3, #1
	strd	r7, r9, [r7, #-8]
	strb	r9, [r7]
	str	r1, [sp, #32]
	it	eq
	streq	r6, [sp, #48]
	beq	.L425
	str	r2, [sp, #48]
	str	r1, [sp, #56]
.L427:
	mov	r0, r8
	str	r3, [sp, #52]
	mov	r2, fp
	mov	r3, r10
	mov	r1, r4
	strd	r5, r9, [sp, #24]
	strb	r9, [sp, #32]
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0(PLT)
	ldr	r0, [sp, #48]
	cmp	r0, r6
	beq	.L428
	ldr	r1, [sp, #56]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L428:
	ldr	r0, [sp, #24]
	cbz	r4, .L588
	subs	r4, r4, #1
	cmp	r0, r5
	beq	.L433
	ldr	r1, [sp, #32]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L433:
	subs	r7, r7, #24
.L434:
	ldrd	r2, r3, [r7, #-8]
	cmp	r2, r7
	bne	.L424
	adds	r2, r3, #1
	mov	r1, r7
	mov	r0, r5
	str	r3, [sp, #20]
	str	r2, [sp, #16]
	bl	memcpy(PLT)
	ldrd	r2, r3, [sp, #16]
	movs	r1, #0
	str	r6, [sp, #48]
	str	r1, [r7, #-4]
	strb	r1, [r7]
.L425:
	mov	r1, r5
	mov	r0, r6
	str	r3, [sp, #16]
	bl	memcpy(PLT)
	ldr	r3, [sp, #16]
	b	.L427
.L576:
	mov	r2, r7
	b	.L483
.L588:
	mov	r3, r5
	ldr	r4, [sp, #4]
	mov	r5, r8
	ldr	r6, [sp, #12]
	mov	r8, r3
	cmp	r0, r3
	beq	.L430
	ldr	r1, [sp, #32]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L430:
	cmp	r6, #24
	ble	.L420
	mov	r6, r4
	subs	r4, r4, #24
	add	r3, r5, #8
	mov	r10, r4
	movw	ip, #43691
	movt	ip, 43690
	sub	r9, r6, #16
	movs	r7, #0
	mov	r4, r8
	str	r3, [sp, #4]
	str	ip, [sp, #12]
	b	.L447
.L435:
	str	r3, [sp, #24]
	ldr	r3, [r6, #-16]
	str	r3, [sp, #32]
.L436:
	str	r9, [r6, #-24]
	strb	r7, [r6, #-16]
	ldr	r3, [r6, #-20]
	ldr	r2, [sp, #4]
	str	r3, [sp, #28]
	ldr	r3, [r5]
	mov	r1, r2
	str	r7, [r6, #-20]
	cmp	r3, r2
	beq	.L589
	str	r3, [r6, #-24]
	ldr	r3, [r5, #4]
	str	r3, [r6, #-20]
	ldr	r3, [r5, #8]
	str	r3, [r6, #-16]
	ldr	r3, [sp, #4]
	str	r3, [r5]
.L439:
	sub	fp, r10, r5
	ldr	r2, [sp, #12]
	ldr	r3, [sp]
	asr	r8, fp, #3
	str	r7, [r5, #4]
	strb	r7, [r1]
	str	r3, [sp, #48]
	ldr	r3, [sp, #24]
	mul	r8, r2, r8
	cmp	r3, r4
	beq	.L590
	str	r3, [sp, #48]
	ldrd	r3, r2, [sp, #28]
	str	r2, [sp, #56]
.L444:
	mov	r0, r5
	str	r3, [sp, #52]
	mov	r2, r8
	ldr	r3, [sp, #8]
	movs	r1, #0
	strd	r4, r7, [sp, #24]
	strb	r7, [sp, #32]
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0(PLT)
	ldr	r0, [sp, #48]
	ldr	r3, [sp]
	cmp	r0, r3
	beq	.L445
	ldr	r1, [sp, #56]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L445:
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.L446
	ldr	r1, [sp, #32]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L446:
	sub	r10, r10, #24
	subs	r6, r6, #24
	sub	r9, r9, #24
	cmp	fp, #24
	ble	.L420
.L447:
	ldr	r3, [r6, #-24]
	str	r4, [sp, #24]
	cmp	r3, r9
	bne	.L435
	ldr	r2, [r6, #-20]
	mov	r1, r9
	mov	r0, r4
	adds	r2, r2, #1
	bl	memcpy(PLT)
	b	.L436
.L590:
	ldr	r3, [sp, #28]
	mov	r1, r4
	ldr	r0, [sp]
	adds	r2, r3, #1
	str	r3, [sp, #16]
	bl	memcpy(PLT)
	ldr	r3, [sp, #16]
	b	.L444
.L589:
	ldr	r2, [r5, #4]
	cmp	r10, r5
	beq	.L439
	cbz	r2, .L440
	cmp	r2, #1
	beq	.L591
	ldr	r1, [sp, #4]
	mov	r0, r9
	bl	memcpy(PLT)
	ldr	r2, [r5, #4]
.L440:
	ldr	r3, [r6, #-24]
	str	r2, [r6, #-20]
	strb	r7, [r3, r2]
	ldr	r1, [r5]
	b	.L439
.L587:
	cmp	r6, #0
	blt	.L479
.L470:
	mov	r0, r4
	b	.L477
.L581:
	cmp	r4, #0
	blt	.L480
	cmp	r6, #0
	beq	.L479
	mov	r0, r6
	b	.L486
.L584:
	rsbs	r2, r7, #0
	cmp	r2, #0
	beq	.L461
	blt	.L479
	cmp	r7, r4
	mov	r2, r7
	it	cs
	movcs	r2, r4
	b	.L454
.L572:
	bx	lr
.L573:
	mov	r4, r1
	mov	r6, r3
	b	.L503
.L591:
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	strb	r3, [r6, #-16]
	ldr	r2, [r5, #4]
	b	.L440
.L586:
	blt	.L459
	rsbs	r4, r7, #0
	cmp	r7, #0
	beq	.L461
.L460:
	cmp	r4, #0
	bge	.L485
	b	.L480
.L459:
	cmp	r7, r6
	bcs	.L511
	cmp	r7, #0
	bne	.L510
	cmp	r6, #0
	bge	.L480
	b	.L479
	.cantunwind
	.fnend
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0, .-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, %function
_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
	.fnstart
.LFB6026:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r3, r0
	ldr	r6, .L605
	.pad #292
	sub	sp, sp, #292
	mov	r5, r1
	add	r7, sp, #148
	ldr	r8, [r3]
	mov	r0, r7
.LPIC9:
	add	r6, pc
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L605+4
	add	r4, sp, #8
	movs	r1, #0
	ldr	r3, [r6, r3]
	str	r3, [sp, #4]
	mov	r2, r3
	ldr	r3, .L605+8
	strh	r1, [r4, #256]	@ movhi
	adds	r2, r2, #8
	strd	r1, r1, [sp, #268]
	strd	r1, r1, [sp, #276]
	str	r1, [r4, #252]
	str	r2, [r4, #140]
	ldr	r3, [r6, r3]
	ldrd	r9, r3, [r3, #4]
	str	r9, [r4]
	str	r3, [sp]
	ldr	r0, [r9, #-12]
	str	r3, [r4, r0]
	add	r0, r0, r4
.LEHB14:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE14:
	ldr	r3, .L605+12
	ldr	r3, [r6, r3]
	add	r6, sp, #12
	mov	r0, r6
	add	r2, r3, #12
	adds	r3, r3, #32
	str	r2, [r4]
	str	r3, [r4, #140]
.LEHB15:
	bl	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev(PLT)
.LEHE15:
	mov	r1, r6
	mov	r0, r7
.LEHB16:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
	mov	r1, r8
	movs	r2, #16
	mov	r0, r4
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode(PLT)
.LEHE16:
	ldrd	r1, r2, [r5]
	mov	r0, r4
.LEHB17:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.LEHE17:
	mov	r0, r4
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev(PLT)
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L599:
.L596:
	ldr	r3, [sp, #4]
	mov	r0, r7
	adds	r3, r3, #8
	str	r3, [r4, #140]
	bl	_ZNSt8ios_baseD2Ev(PLT)
.LEHB18:
	bl	__cxa_end_cleanup(PLT)
.L598:
	mov	r0, r4
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE18:
.L601:
	mov	r0, r6
	bl	_ZNSt13basic_filebufIcSt11char_traitsIcEED2Ev.isra.0(PLT)
.L595:
	ldr	r3, [r9, #-12]
	ldr	r2, [sp]
	str	r9, [r4]
	str	r2, [r4, r3]
	b	.L596
.L600:
	b	.L595
.L606:
	.align	2
.L605:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC9+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE(GOT)
	.word	_ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6026:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6026-.LLSDACSB6026
.LLSDACSB6026:
	.uleb128 .LEHB14-.LFB6026
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L599-.LFB6026
	.uleb128 0
	.uleb128 .LEHB15-.LFB6026
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L600-.LFB6026
	.uleb128 0
	.uleb128 .LEHB16-.LFB6026
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L601-.LFB6026
	.uleb128 0
	.uleb128 .LEHB17-.LFB6026
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L598-.LFB6026
	.uleb128 0
	.uleb128 .LEHB18-.LFB6026
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
.LLSDACSE6026:
	.text
	.fnend
	.size	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, .-_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL3getRKNSt10filesystem7__cxx114pathE, %function
_ZL3getRKNSt10filesystem7__cxx114pathE:
	.fnstart
.LFB6027:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	ldr	r9, .L671+8
	.pad #292
	sub	sp, sp, #292
	ldr	r5, [r1]
	add	r8, sp, #152
.LPIC10:
	add	r9, pc
	mov	r0, r8
	add	r10, sp, #8
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L671+12
	vldr.64	d7, .L671	@ int
	movs	r1, #0
	ldr	r4, [r9, r3]
	ldr	r3, .L671+16
	strh	r1, [r10, #260]	@ movhi
	add	r2, r4, #8
	str	r1, [r10, #256]
	str	r2, [r10, #144]
	vstr.64	d7, [sp, #272]	@ int
	vstr.64	d7, [sp, #280]	@ int
	ldr	r3, [r9, r3]
	ldrd	r6, r3, [r3, #4]
	str	r3, [sp]
	str	r6, [r10]
	mov	r2, r3
	ldr	r3, [r6, #-12]
	str	r2, [r10, r3]
	str	r1, [r10, #4]
	ldr	r0, [r6, #-12]
	add	r0, r0, r10
.LEHB19:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE19:
	ldr	r3, .L671+20
	ldr	r3, [r9, r3]
	add	r9, sp, #16
	mov	r0, r9
	add	r2, r3, #12
	adds	r3, r3, #32
	str	r2, [r10]
	str	r3, [r10, #144]
.LEHB20:
	bl	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev(PLT)
.LEHE20:
	mov	r1, r9
	mov	r0, r8
.LEHB21:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
	mov	r1, r5
	movs	r2, #8
	mov	r0, r10
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode(PLT)
.LEHE21:
	ldr	r3, [r10]
	add	r1, r7, #8
	movs	r2, #0
	str	r1, [sp, #4]
	ldr	r3, [r3, #-12]
	strd	r1, r2, [r7]
	add	r3, r3, r10
	ldr	r4, [r3, #120]
	cmp	r4, #0
	beq	.L647
	ldr	r2, [r4, #12]
	adds	r6, r7, #7
	add	r8, r7, #22
	b	.L613
.L668:
	adds	r3, r3, #1
	str	r3, [r4, #8]
.L613:
	ldr	r3, [r4, #8]
	cmp	r3, r2
	bcs	.L667
.L614:
	cmp	r6, r8
	beq	.L646
.L644:
	ldrb	r3, [r3]	@ zero_extendqisi2
.L618:
	strb	r3, [r6, #1]!
	ldrd	r3, r2, [r4, #8]
	cmp	r3, r2
	bcc	.L668
	ldr	r3, [r4]
	mov	r0, r4
	ldr	r3, [r3, #40]
.LEHB22:
	blx	r3
	ldr	r2, [r4, #12]
	ldr	r3, [r4, #8]
	cmp	r3, r2
	bcc	.L614
.L667:
	ldr	r3, [r4]
	mov	r0, r4
	ldr	r3, [r3, #36]
	blx	r3
	subs	r5, r6, r7
	adds	r0, r0, #1
	sub	r5, r5, #7
	beq	.L612
	ldrd	r3, r2, [r4, #8]
	cmp	r6, r8
	beq	.L646
	cmp	r3, r2
	bcc	.L644
	ldr	r3, [r4]
	mov	r0, r4
	ldr	r3, [r3, #36]
	blx	r3
.LEHE22:
	adds	r2, r0, #1
	beq	.L619
	uxtb	r3, r0
	b	.L618
.L646:
	movs	r6, #15
	mov	r9, #30
	mov	fp, r6
	mov	r5, r6
	b	.L616
.L641:
	ldrd	r2, r1, [r4, #8]
	add	r5, r5, r3
	cmp	r2, r1
	bcs	.L632
.L670:
	ldrb	r3, [r2]	@ zero_extendqisi2
.L633:
	strb	r3, [r5]
	ldrd	r3, r2, [r4, #8]
	cmp	r3, r2
	bcs	.L635
	adds	r3, r3, #1
	str	r3, [r4, #8]
.L636:
	ldr	r3, [r4, #8]
	adds	r6, r6, #1
	add	r9, r9, #2
	mov	r5, r8
.L616:
	cmp	r3, r2
	bcs	.L637
.L640:
	cmp	r6, fp
	add	r8, r5, #1
	it	ne
	ldrne	r3, [r7]
	bne	.L641
	cmp	r8, #0
	blt	.L669
	cmp	r8, r6
	bls	.L623
	cmp	r8, r9
	bcs	.L624
	cmp	r9, #0
	blt	.L625
	add	r0, r9, #1
	mov	fp, r9
	b	.L626
.L623:
	movs	r0, #1
.LEHB23:
	bl	_Znwj(PLT)
	ldr	r1, [r7]
	mov	r3, r0
	mov	fp, #0
.L627:
	mov	r0, r3
	mov	r2, r5
	str	r1, [sp]
	bl	memcpy(PLT)
	ldr	r1, [sp]
	mov	r3, r0
.L629:
	ldr	r2, [sp, #4]
	cmp	r2, r1
	beq	.L631
	mov	r0, r1
	ldr	r1, [r7, #8]
	str	r3, [sp]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
	ldr	r3, [sp]
.L631:
	str	r3, [r7]
	add	r5, r5, r3
	str	fp, [r7, #8]
	ldrd	r2, r1, [r4, #8]
	cmp	r2, r1
	bcc	.L670
.L632:
	ldr	r3, [r4]
	mov	r0, r4
	ldr	r3, [r3, #36]
	blx	r3
	adds	r3, r0, #1
	beq	.L634
	uxtb	r3, r0
	b	.L633
.L635:
	ldr	r3, [r4]
	mov	r0, r4
	ldr	r3, [r3, #40]
	blx	r3
	ldr	r2, [r4, #12]
	b	.L636
.L624:
	adds	r0, r5, #2
	bmi	.L625
	mov	fp, r8
.L626:
	bl	_Znwj(PLT)
	ldr	r1, [r7]
	mov	r3, r0
	cmp	r6, #1
	bne	.L628
	ldrb	r2, [r1]	@ zero_extendqisi2
	strb	r2, [r0]
	b	.L629
.L625:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L628:
	cmp	r6, #0
	beq	.L629
	b	.L627
.L647:
	mov	r5, r4
.L612:
	ldr	r3, [r7]
	movs	r2, #0
	str	r5, [r7, #4]
	mov	r0, r10
	strb	r2, [r3, r5]
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev(PLT)
	mov	r0, r7
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L637:
	ldr	r3, [r4]
	mov	r0, r4
	ldr	r3, [r3, #36]
	blx	r3
	adds	r0, r0, #1
	bne	.L640
	b	.L612
.L669:
	ldr	r0, .L671+24
.LPIC11:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE23:
.L634:
	movs	r3, #0
	strb	r0, [r5]
	ldr	r3, [r3, #8]
	.inst	0xdeff
.L619:
	add	r5, r5, r7
	movs	r3, #0
	strb	r0, [r5, #8]
	ldr	r3, [r3, #8]
	.inst	0xdeff
.L653:
	mov	r0, r9
	bl	_ZNSt13basic_filebufIcSt11char_traitsIcEED2Ev.isra.0(PLT)
.L610:
	ldr	r3, [r6, #-12]
	ldr	r2, [sp]
	str	r6, [r10]
	str	r2, [r10, r3]
	movs	r3, #0
	str	r3, [r10, #4]
.L611:
	mov	r0, r8
	adds	r4, r4, #8
	str	r4, [r10, #144]
	bl	_ZNSt8ios_baseD2Ev(PLT)
.LEHB24:
	bl	__cxa_end_cleanup(PLT)
.L649:
	b	.L643
.L651:
	b	.L611
.L652:
	b	.L610
.L650:
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L643:
	mov	r0, r10
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE24:
.L672:
	.align	3
.L671:
	.word	0
	.word	0
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC10+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(GOT)
	.word	_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(GOT)
	.word	.LC2-(.LPIC11+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6027:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6027-.LLSDACSB6027
.LLSDACSB6027:
	.uleb128 .LEHB19-.LFB6027
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L651-.LFB6027
	.uleb128 0
	.uleb128 .LEHB20-.LFB6027
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L652-.LFB6027
	.uleb128 0
	.uleb128 .LEHB21-.LFB6027
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L653-.LFB6027
	.uleb128 0
	.uleb128 .LEHB22-.LFB6027
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L649-.LFB6027
	.uleb128 0
	.uleb128 .LEHB23-.LFB6027
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L650-.LFB6027
	.uleb128 0
	.uleb128 .LEHB24-.LFB6027
	.uleb128 .LEHE24-.LEHB24
	.uleb128 0
	.uleb128 0
.LLSDACSE6027:
	.text
	.fnend
	.size	_ZL3getRKNSt10filesystem7__cxx114pathE, .-_ZL3getRKNSt10filesystem7__cxx114pathE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA11_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6661:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L688
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L677
	cbnz	r5, .L675
.L677:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB25:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE25:
	mov	r0, r4
.LEHB26:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE26:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L688:
	adds	r0, r5, #1
.LEHB27:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L675:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L677
.L682:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L680:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE27:
.L681:
	b	.L680
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6661:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6661-.LLSDACSB6661
.LLSDACSB6661:
	.uleb128 .LEHB25-.LFB6661
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L681-.LFB6661
	.uleb128 0
	.uleb128 .LEHB26-.LFB6661
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L682-.LFB6661
	.uleb128 0
	.uleb128 .LEHB27-.LFB6661
	.uleb128 .LEHE27-.LEHB27
	.uleb128 0
	.uleb128 0
.LLSDACSE6661:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA11_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA11_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA11_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA7_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6668:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L704
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L693
	cbnz	r5, .L691
.L693:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB28:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE28:
	mov	r0, r4
.LEHB29:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE29:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L704:
	adds	r0, r5, #1
.LEHB30:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L691:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L693
.L698:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L696:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE30:
.L697:
	b	.L696
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6668:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6668-.LLSDACSB6668
.LLSDACSB6668:
	.uleb128 .LEHB28-.LFB6668
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L697-.LFB6668
	.uleb128 0
	.uleb128 .LEHB29-.LFB6668
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L698-.LFB6668
	.uleb128 0
	.uleb128 .LEHB30-.LFB6668
	.uleb128 .LEHE30-.LEHB30
	.uleb128 0
	.uleb128 0
.LLSDACSE6668:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA7_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA8_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6672:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L720
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L709
	cbnz	r5, .L707
.L709:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB31:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE31:
	mov	r0, r4
.LEHB32:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE32:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L720:
	adds	r0, r5, #1
.LEHB33:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L707:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L709
.L714:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L712:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE33:
.L713:
	b	.L712
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6672:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6672-.LLSDACSB6672
.LLSDACSB6672:
	.uleb128 .LEHB31-.LFB6672
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L713-.LFB6672
	.uleb128 0
	.uleb128 .LEHB32-.LFB6672
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L714-.LFB6672
	.uleb128 0
	.uleb128 .LEHB33-.LFB6672
	.uleb128 .LEHE33-.LEHB33
	.uleb128 0
	.uleb128 0
.LLSDACSE6672:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA8_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA10_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6676:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L736
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L725
	cbnz	r5, .L723
.L725:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB34:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE34:
	mov	r0, r4
.LEHB35:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE35:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L736:
	adds	r0, r5, #1
.LEHB36:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L723:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L725
.L730:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L728:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE36:
.L729:
	b	.L728
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6676:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6676-.LLSDACSB6676
.LLSDACSB6676:
	.uleb128 .LEHB34-.LFB6676
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L729-.LFB6676
	.uleb128 0
	.uleb128 .LEHB35-.LFB6676
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L730-.LFB6676
	.uleb128 0
	.uleb128 .LEHB36-.LFB6676
	.uleb128 .LEHE36-.LEHB36
	.uleb128 0
	.uleb128 0
.LLSDACSE6676:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA10_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA5_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6680:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L752
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L741
	cbnz	r5, .L739
.L741:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB37:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE37:
	mov	r0, r4
.LEHB38:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE38:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L752:
	adds	r0, r5, #1
.LEHB39:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L739:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L741
.L746:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L744:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE39:
.L745:
	b	.L744
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6680:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6680-.LLSDACSB6680
.LLSDACSB6680:
	.uleb128 .LEHB37-.LFB6680
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L745-.LFB6680
	.uleb128 0
	.uleb128 .LEHB38-.LFB6680
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L746-.LFB6680
	.uleb128 0
	.uleb128 .LEHB39-.LFB6680
	.uleb128 .LEHE39-.LEHB39
	.uleb128 0
	.uleb128 0
.LLSDACSE6680:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA5_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA2_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6684:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L768
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L757
	cbnz	r5, .L755
.L757:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB40:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE40:
	mov	r0, r4
.LEHB41:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE41:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L768:
	adds	r0, r5, #1
.LEHB42:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L755:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L757
.L762:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L760:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE42:
.L761:
	b	.L760
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6684:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6684-.LLSDACSB6684
.LLSDACSB6684:
	.uleb128 .LEHB40-.LFB6684
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L761-.LFB6684
	.uleb128 0
	.uleb128 .LEHB41-.LFB6684
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L762-.LFB6684
	.uleb128 0
	.uleb128 .LEHB42-.LFB6684
	.uleb128 .LEHE42-.LEHB42
	.uleb128 0
	.uleb128 0
.LLSDACSE6684:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA2_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA4_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6688:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L784
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L773
	cbnz	r5, .L771
.L773:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB43:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE43:
	mov	r0, r4
.LEHB44:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE44:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L784:
	adds	r0, r5, #1
.LEHB45:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L771:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L773
.L778:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L776:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE45:
.L777:
	b	.L776
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6688:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6688-.LLSDACSB6688
.LLSDACSB6688:
	.uleb128 .LEHB43-.LFB6688
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L777-.LFB6688
	.uleb128 0
	.uleb128 .LEHB44-.LFB6688
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L778-.LFB6688
	.uleb128 0
	.uleb128 .LEHB45-.LFB6688
	.uleb128 .LEHE45-.LEHB45
	.uleb128 0
	.uleb128 0
.LLSDACSE6688:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA4_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA12_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6692:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L800
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L789
	cbnz	r5, .L787
.L789:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB46:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE46:
	mov	r0, r4
.LEHB47:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE47:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L800:
	adds	r0, r5, #1
.LEHB48:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L787:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L789
.L794:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L792:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE48:
.L793:
	b	.L792
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6692:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6692-.LLSDACSB6692
.LLSDACSB6692:
	.uleb128 .LEHB46-.LFB6692
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L793-.LFB6692
	.uleb128 0
	.uleb128 .LEHB47-.LFB6692
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L794-.LFB6692
	.uleb128 0
	.uleb128 .LEHB48-.LFB6692
	.uleb128 .LEHE48-.LEHB48
	.uleb128 0
	.uleb128 0
.LLSDACSE6692:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA12_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA12_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA12_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA6_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6696:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L816
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L805
	cbnz	r5, .L803
.L805:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB49:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE49:
	mov	r0, r4
.LEHB50:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE50:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L816:
	adds	r0, r5, #1
.LEHB51:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L803:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L805
.L810:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L808:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE51:
.L809:
	b	.L808
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6696:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6696-.LLSDACSB6696
.LLSDACSB6696:
	.uleb128 .LEHB49-.LFB6696
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L809-.LFB6696
	.uleb128 0
	.uleb128 .LEHB50-.LFB6696
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L810-.LFB6696
	.uleb128 0
	.uleb128 .LEHB51-.LFB6696
	.uleb128 .LEHE51-.LEHB51
	.uleb128 0
	.uleb128 0
.LLSDACSE6696:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA6_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA17_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6704:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L832
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L821
	cbnz	r5, .L819
.L821:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB52:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE52:
	mov	r0, r4
.LEHB53:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE53:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L832:
	adds	r0, r5, #1
.LEHB54:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L819:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L821
.L826:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L824:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE54:
.L825:
	b	.L824
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6704:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6704-.LLSDACSB6704
.LLSDACSB6704:
	.uleb128 .LEHB52-.LFB6704
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L825-.LFB6704
	.uleb128 0
	.uleb128 .LEHB53-.LFB6704
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L826-.LFB6704
	.uleb128 0
	.uleb128 .LEHB54-.LFB6704
	.uleb128 .LEHE54-.LEHB54
	.uleb128 0
	.uleb128 0
.LLSDACSE6704:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA17_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA17_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA17_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA9_cS1_EERKT_NS1_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE, %function
_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE:
	.fnstart
.LFB6710:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	add	r0, r4, #8
	cmp	r5, #15
	str	r0, [r4]
	bhi	.L848
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L837
	cbnz	r5, .L835
.L837:
	add	r6, r4, #24
	movs	r3, #0
	str	r5, [r4, #4]
	strb	r3, [r0, r5]
	mov	r0, r6
.LEHB55:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE55:
	mov	r0, r4
.LEHB56:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE56:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L848:
	adds	r0, r5, #1
.LEHB57:
	bl	_Znwj(PLT)
	str	r5, [r4, #8]
	str	r0, [r4]
.L835:
	mov	r2, r5
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r0, [r4]
	b	.L837
.L842:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L840:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE57:
.L841:
	b	.L840
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6710:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6710-.LLSDACSB6710
.LLSDACSB6710:
	.uleb128 .LEHB55-.LFB6710
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L841-.LFB6710
	.uleb128 0
	.uleb128 .LEHB56-.LFB6710
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L842-.LFB6710
	.uleb128 0
	.uleb128 .LEHB57-.LFB6710
	.uleb128 .LEHE57-.LEHB57
	.uleb128 0
	.uleb128 0
.LLSDACSE6710:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC5IA9_cS1_EERKT_NS1_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
	.thumb_set _ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj:
	.fnstart
.LFB7028:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r0
	add	r9, r1, r2
	mov	r6, r1
	ldr	r1, [sp, #40]
	mov	r7, r3
	ldr	r3, [r0, #4]
	subs	r4, r1, r2
	mov	r5, r0
	add	r4, r4, r3
	sub	fp, r3, r9
	ldr	r3, [r10], #8
	cmp	r10, r3
	ite	eq
	moveq	r3, #15
	ldrne	r3, [r0, #8]
	cmp	r4, #0
	blt	.L873
	cmp	r4, r3
	bls	.L852
	lsls	r3, r3, #1
	cmp	r4, r3
	bcs	.L852
	cmp	r3, #0
	itt	ge
	addge	r0, r3, #1
	movge	r4, r3
	bge	.L854
.L853:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L852:
	adds	r0, r4, #1
	bmi	.L853
.L854:
	bl	_Znwj(PLT)
	mov	r8, r0
	cbz	r6, .L855
	cmp	r6, #1
	ldr	r1, [r5]
	itt	eq
	ldrbeq	r2, [r1]	@ zero_extendqisi2
	strbeq	r2, [r0]
	beq	.L855
	mov	r2, r6
	bl	memcpy(PLT)
.L855:
	ldr	r3, [sp, #40]
	cmp	r7, #0
	it	ne
	cmpne	r3, #0
	beq	.L857
	cmp	r3, #1
	add	r0, r8, r6
	itt	eq
	ldrbeq	r2, [r7]	@ zero_extendqisi2
	strbeq	r2, [r8, r6]
	beq	.L857
	ldr	r2, [sp, #40]
	mov	r1, r7
	bl	memcpy(PLT)
.L857:
	ldr	r7, [r5]
	cmp	fp, #0
	bne	.L874
.L859:
	cmp	r7, r10
	beq	.L861
	ldr	r1, [r5, #8]
	mov	r0, r7
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L861:
	str	r4, [r5, #8]
	str	r8, [r5]
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L874:
	ldr	r3, [sp, #40]
	cmp	fp, #1
	add	r1, r7, r9
	add	r6, r6, r3
	it	eq
	ldrbeq	r2, [r7, r9]	@ zero_extendqisi2
	add	r0, r8, r6
	it	eq
	strbeq	r2, [r8, r6]
	beq	.L859
	mov	r2, fp
	bl	memcpy(PLT)
	b	.L859
.L873:
	ldr	r0, .L875
.LPIC12:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L876:
	.align	2
.L875:
	.word	.LC2-(.LPIC12+4)
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.section	.rodata._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_.str1.4,"aMS",%progbits,1
	.align	2
.LC4:
	.ascii	"vector::_M_realloc_insert\000"
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",%progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, %function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_:
	.fnstart
.LFB7085:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	fp, r2
	movw	r2, #43691
	movt	r2, 43690
	mov	r5, r1
	ldrd	r6, r4, [r0]
	movw	r1, #21845
	movt	r1, 1365
	.pad #12
	sub	sp, sp, #12
	subs	r3, r4, r6
	asrs	r3, r3, #3
	mul	r3, r2, r3
	cmp	r3, r1
	beq	.L920
	mov	r7, r0
	subs	r2, r5, r6
	cmp	r6, r4
	beq	.L921
	lsl	r10, r3, #1
	cmp	r3, r10
	bhi	.L905
	mov	r8, r10
	cmp	r10, #0
	bne	.L922
.L883:
	ldrd	r3, r9, [fp]
	add	fp, r8, r2
	add	r0, fp, #8
	str	r3, [sp]
	cmp	r9, #15
	str	r0, [r8, r2]
	bhi	.L923
	cmp	r9, #1
	beq	.L924
	cmp	r9, #0
	bne	.L887
.L889:
	movs	r3, #0
	str	r9, [fp, #4]
	cmp	r5, r6
	strb	r3, [r0, r9]
	beq	.L907
.L929:
	add	r3, r8, #8
	add	fp, r6, #8
	mov	r9, r6
	b	.L894
.L892:
	ldr	r0, [r9, #8]
	str	r1, [r3, #-8]
	str	r0, [r3]
.L893:
	add	r9, r9, #24
	str	r2, [r3, #-4]
	add	fp, fp, #24
	adds	r3, r3, #24
	cmp	r5, r9
	beq	.L925
.L894:
	str	r3, [r3, #-8]
	ldrd	r1, r2, [r9]
	cmp	r1, fp
	bne	.L892
	adds	r2, r2, #1
	mov	r0, r3
	mov	r1, fp
	bl	memcpy(PLT)
	ldr	r2, [r9, #4]
	mov	r3, r0
	b	.L893
.L905:
	movw	r0, #65528
	movt	r0, 32767
	mov	r10, r1
.L882:
	str	r2, [sp]
.LEHB58:
	bl	_Znwj(PLT)
.LEHE58:
	ldr	r2, [sp]
	mov	r8, r0
	b	.L883
.L925:
	sub	r2, r5, #24
	movw	r3, #43691
	movt	r3, 2730
	subs	r2, r2, r6
	lsrs	r2, r2, #3
	mul	r2, r3, r2
	movs	r3, #24
	bic	r2, r2, #-536870912
	mla	r3, r2, r3, r3
	add	r3, r3, r8
.L891:
	add	r2, r3, #24
	cmp	r5, r4
	beq	.L895
	add	fp, r5, #8
	mov	r9, r5
	str	r8, [sp]
	adds	r3, r3, #32
	str	r5, [sp, #4]
	mov	r8, r2
	mov	r5, fp
	mov	fp, r4
	b	.L898
.L896:
	str	r2, [r3, #-8]
	ldr	r2, [r9, #8]
	str	r2, [r3]
.L897:
	add	r9, r9, #24
	str	r4, [r3, #-4]
	adds	r5, r5, #24
	adds	r3, r3, #24
	cmp	fp, r9
	beq	.L926
.L898:
	ldr	r2, [r9]
	ldr	r4, [r9, #4]
	cmp	r2, r5
	str	r3, [r3, #-8]
	bne	.L896
	mov	r0, r3
	adds	r2, r4, #1
	mov	r1, r5
	bl	memcpy(PLT)
	mov	r3, r0
	b	.L897
.L926:
	mov	r2, r8
	mov	r4, fp
	ldrd	r8, r5, [sp]
	movw	r1, #43691
	movt	r1, 2730
	subs	r3, r4, r5
	subs	r3, r3, #24
	lsrs	r3, r3, #3
	mul	r3, r1, r3
	movs	r1, #24
	bic	r3, r3, #-536870912
	mla	r1, r3, r1, r1
	add	r2, r2, r1
.L895:
	cbz	r6, .L899
	ldr	r1, [r7, #8]
	mov	r0, r6
	str	r2, [sp]
	subs	r1, r1, r6
	bl	_ZdlPvj(PLT)
	ldr	r2, [sp]
.L899:
	movs	r3, #24
	strd	r8, r2, [r7]
	mla	r3, r3, r10, r8
	str	r3, [r7, #8]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L921:
	adds	r3, r3, #1
	bcs	.L905
	cmp	r3, r1
	mov	r0, #24
	it	cs
	movcs	r3, r1
	mov	r10, r3
	mul	r0, r0, r3
	b	.L882
.L923:
	cmp	r9, #0
	blt	.L927
	adds	r0, r9, #1
	bmi	.L928
.LEHB59:
	bl	_Znwj(PLT)
	str	r9, [fp, #8]
	str	r0, [fp]
.L887:
	ldr	r1, [sp]
	mov	r2, r9
	bl	memcpy(PLT)
	ldr	r0, [fp]
	movs	r3, #0
	str	r9, [fp, #4]
	cmp	r5, r6
	strb	r3, [r0, r9]
	bne	.L929
.L907:
	mov	r3, r8
	b	.L891
.L924:
	ldr	r3, [sp]
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [fp, #8]
	b	.L889
.L928:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L922:
	cmp	r10, r1
	mov	r0, #24
	it	cs
	movcs	r10, r1
	mul	r0, r0, r10
	b	.L882
.L927:
	ldr	r0, .L930
.LPIC14:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE59:
.L920:
	ldr	r0, .L930+4
.LPIC13:
	add	r0, pc
.LEHB60:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE60:
.L908:
	bl	__cxa_begin_catch(PLT)
	cmp	r8, #0
	bne	.L901
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L902:
.LEHB61:
	bl	__cxa_rethrow(PLT)
.LEHE61:
.L901:
	movs	r1, #24
	mov	r0, r8
	mul	r1, r1, r10
	bl	_ZdlPvj(PLT)
	b	.L902
.L909:
	bl	__cxa_end_catch(PLT)
.LEHB62:
	bl	__cxa_end_cleanup(PLT)
.LEHE62:
.L931:
	.align	2
.L930:
	.word	.LC2-(.LPIC14+4)
	.word	.LC4-(.LPIC13+4)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA7085:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT7085-.LLSDATTD7085
.LLSDATTD7085:
	.byte	0x1
	.uleb128 .LLSDACSE7085-.LLSDACSB7085
.LLSDACSB7085:
	.uleb128 .LEHB58-.LFB7085
	.uleb128 .LEHE58-.LEHB58
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB59-.LFB7085
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L908-.LFB7085
	.uleb128 0x1
	.uleb128 .LEHB60-.LFB7085
	.uleb128 .LEHE60-.LEHB60
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB61-.LFB7085
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L909-.LFB7085
	.uleb128 0
	.uleb128 .LEHB62-.LFB7085
	.uleb128 .LEHE62-.LEHB62
	.uleb128 0
	.uleb128 0
.LLSDACSE7085:
	.byte	0x1
	.byte	0
	.align	2
	.word	0
.LLSDATT7085:
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",%progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.fnend
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj.str1.4,"aMS",%progbits,1
	.align	2
.LC5:
	.ascii	"basic_string::replace\000"
	.align	2
.LC6:
	.ascii	"%s: __pos (which is %zu) > this->size() (which is %"
	.ascii	"zu)\000"
	.align	2
.LC7:
	.ascii	"basic_string::_M_replace\000"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj:
	.fnstart
.LFB7194:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	ldr	r6, [r0, #4]
	.pad #12
	sub	sp, sp, #12
	cmp	r1, r6
	ldr	r8, [sp, #48]
	bhi	.L951
	subs	r1, r6, r1
	mov	r9, r3
	cmp	r2, r1
	it	cs
	movcs	r2, r1
	subs	r3, r2, r6
	add	r3, r3, #-2147483648
	subs	r3, r3, #1
	cmp	r8, r3
	bhi	.L952
	mov	r3, r0
	add	r7, r8, r6
	subs	r7, r7, r2
	mov	r4, r0
	ldr	fp, [r3], #8
	cmp	fp, r3
	ite	eq
	moveq	r3, #15
	ldrne	r3, [r0, #8]
	cmp	r7, r3
	bhi	.L936
	subs	r3, r1, r2
	add	r10, fp, r5
	cmp	fp, r9
	bls	.L953
.L937:
	cmp	r3, #0
	it	ne
	cmpne	r8, r2
	beq	.L939
	cmp	r3, #1
	add	r0, r10, r8
	add	r1, r10, r2
	itt	eq
	ldrbeq	r3, [r10, r2]	@ zero_extendqisi2
	strbeq	r3, [r10, r8]
	beq	.L939
	mov	r2, r3
	bl	memmove(PLT)
.L939:
	cmp	r8, #0
	beq	.L941
	cmp	r8, #1
	itt	eq
	ldrbeq	r3, [r9]	@ zero_extendqisi2
	strbeq	r3, [fp, r5]
	beq	.L941
	mov	r2, r8
	mov	r1, r9
	mov	r0, r10
	bl	memcpy(PLT)
.L941:
	ldr	r3, [r4]
	movs	r2, #0
	mov	r0, r4
	str	r7, [r4, #4]
	strb	r2, [r3, r7]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L953:
	add	r6, r6, fp
	cmp	r9, r6
	bhi	.L937
	strd	r8, r3, [sp]
	mov	r1, r10
	mov	r3, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcjPKcjj(PLT)
	b	.L941
.L936:
	mov	r3, r9
	mov	r1, r5
	str	r8, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj(PLT)
	b	.L941
.L952:
	ldr	r0, .L954
.LPIC17:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L951:
	ldr	r1, .L954+4
	mov	r3, r6
	ldr	r0, .L954+8
	mov	r2, r5
.LPIC15:
	add	r1, pc
.LPIC16:
	add	r0, pc
	bl	_ZSt24__throw_out_of_range_fmtPKcz(PLT)
.L955:
	.align	2
.L954:
	.word	.LC7-(.LPIC17+4)
	.word	.LC5-(.LPIC15+4)
	.word	.LC6-(.LPIC16+4)
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj
	.section	.rodata.str1.4
	.align	2
.LC8:
	.ascii	"basic_string::append\000"
	.align	2
.LC9:
	.ascii	" link\000"
	.align	2
.LC10:
	.ascii	" folder\000"
	.global	__aeabi_uldivmod
	.align	2
.LC12:
	.ascii	" file \000"
	.align	2
.LC13:
	.ascii	" \000"
	.align	2
.LC11:
	.ascii	"000102030405060708091011121314151617181920212223242"
	.ascii	"526272829303132333435363738394041424344454647484950"
	.ascii	"515253545556575859606162636465666768697071727374757"
	.ascii	"67778798081828384858687888990919293949596979899\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE, %function
_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE:
	.fnstart
.LFB6030:
	@ args = 0, pretend = 0, frame = 384
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r3, #0
	mov	r2, r1
	.pad #396
	sub	sp, sp, #396
	mov	r1, r0
	add	r4, sp, #80
	str	r0, [sp, #44]
	add	r0, sp, #64
	str	r4, [sp, #32]
	str	r0, [sp, #20]
	strd	r3, r3, [r4]
	str	r3, [r4, #8]
.LEHB63:
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code(PLT)
.LEHE63:
	add	r3, sp, #72
	str	r3, [sp, #40]
	mov	r2, r3
	movs	r3, #0
	movw	r10, #34079
	movt	r10, 20971
	strd	r3, r3, [r2]
	movw	r2, #57599
	movt	r2, 1525
	str	r2, [sp, #8]
	movw	r2, #51711
	movt	r2, 15258
	str	r2, [sp, #12]
	ldr	r2, [sp, #20]
	ldr	r2, [r2, #4]
	cmp	r3, r2
	beq	.L1178
.L1033:
	ldr	r0, [sp, #20]
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iterator5depthEv(PLT)
	subs	r6, r0, #0
	blt	.L1179
	cmp	r6, #9
	it	hi
	movhi	r9, #0
	bls	.L1180
.L1070:
	cmp	r6, #99
	bls	.L1181
	cmp	r6, #1000
	bcc	.L1182
	movw	r3, #9999
	cmp	r6, r3
	bls	.L1183
	movw	r3, #34463
	movt	r3, 1
	cmp	r6, r3
	it	ls
	movls	r8, #5
	bls	.L1078
	movw	r3, #16959
	movt	r3, 15
	cmp	r6, r3
	bls	.L1184
	movw	r3, #38528
	movt	r3, 152
	cmp	r6, r3
	bcc	.L1112
	ldr	r3, [sp, #8]
	cmp	r6, r3
	bls	.L1113
	ldr	r3, [sp, #12]
	cmp	r6, r3
	bls	.L1114
	mov	r8, #5
.L1079:
	add	r8, r8, #5
.L1078:
	add	r4, sp, #116
	add	r7, r8, r9
	add	r5, sp, #124
	str	r5, [r4]
.L1072:
	mov	r2, r7
	movs	r1, #45
	mov	r0, r5
	add	fp, sp, #188
	bl	memset(PLT)
	ldr	r3, [r4]
	str	r7, [r4, #4]
	movs	r2, #0
	ldr	r1, .L1221
	mov	r0, fp
	strb	r2, [r3, r7]
	movs	r2, #201
.LPIC29:
	add	r1, pc
	ldr	r7, [r4]
	bl	memcpy(PLT)
	cmp	r6, #99
	add	r7, r7, r9
	bls	.L1081
	sub	r2, r8, #2
	mov	lr, #100
	add	r2, r2, r7
	movw	ip, #9999
.L1082:
	umull	r1, r3, r10, r6
	mov	r1, r6
	cmp	r1, ip
	lsr	r3, r3, #5
	mls	r0, lr, r3, r6
	mov	r6, r3
	ldrh	r3, [fp, r0, lsl #1]
	strh	r3, [r2], #-2	@ unaligned
	bhi	.L1082
.L1081:
	cmp	r6, #9
	bls	.L1071
	add	r3, sp, #392
	add	r6, r3, r6, lsl #1
	ldrb	r3, [r6, #-203]	@ zero_extendqisi2
	strb	r3, [r7, #1]
	ldrb	r6, [r6, #-204]	@ zero_extendqisi2
.L1083:
	strb	r6, [r7]
	mvn	r3, #-2147483648
	ldr	r1, [r4, #4]
	cmp	r1, r3
	beq	.L1185
	ldr	r3, [r4]
	adds	r6, r1, #1
	cmp	r3, r5
	ite	eq
	moveq	r2, #15
	ldrne	r2, [r4, #8]
	cmp	r6, r2
	bhi	.L1086
	movs	r2, #32
	strb	r2, [r3, r1]
.L1087:
	ldr	r3, [r4]
	movs	r2, #0
	str	r6, [r4, #4]
	strb	r2, [r3, r6]
	add	r6, sp, #148
	str	r6, [sp, #140]
	ldr	r3, [r4]
	cmp	r3, r5
	beq	.L1186
	str	r3, [sp, #140]
	ldr	r3, [r4, #8]
	str	r3, [sp, #148]
.L958:
	ldr	r3, [r4, #4]
	add	fp, sp, #188
	ldr	r0, [sp, #20]
	str	r3, [sp, #144]
	movs	r3, #0
	str	r5, [r4]
	str	r3, [r4, #4]
	strb	r3, [r4, #8]
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv(PLT)
	ldr	r2, [sp, #44]
	mov	r1, r0
	mov	r0, fp
.LEHB64:
	bl	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_(PLT)
.LEHE64:
	ldrd	r8, r7, [sp, #188]
	add	r3, sp, #172
	str	r3, [sp, #28]
	clz	r9, r8
	cmp	r7, #0
	str	r3, [sp, #164]
	lsr	r9, r9, #5
	it	eq
	moveq	r9, #0
	cmp	r9, #0
	bne	.L1187
	cmp	r7, #15
	bhi	.L1188
	cmp	r7, #1
	bne	.L964
	ldrb	r3, [r8]	@ zero_extendqisi2
	strb	r3, [sp, #172]
.L966:
	ldr	r2, [sp, #28]
.L965:
	str	r7, [sp, #168]
	movs	r3, #0
	strb	r3, [r2, r7]
	ldr	r1, [sp, #144]
	ldr	r2, [sp, #168]
	ldr	r7, [sp, #140]
	add	r8, r1, r2
	cmp	r7, r6
	beq	.L1189
	ldr	r3, [sp, #148]
	ldr	r0, [sp, #164]
	cmp	r8, r3
	str	r3, [sp, #16]
	bls	.L968
	ldr	r3, [sp, #28]
	cmp	r0, r3
	beq	.L1190
.L969:
	ldr	ip, [sp, #172]
.L973:
	cmp	r8, ip
	bls	.L1191
	mvn	ip, #-2147483648
	mov	lr, r0
	sub	ip, ip, r1
	cmp	r2, ip
	bhi	.L970
	ldr	r3, [sp, #16]
	cmp	r8, r3
	bls	.L1100
.L971:
	str	r2, [sp]
	add	r2, sp, #140
	mov	r0, r2
	str	r2, [sp, #16]
	mov	r3, lr
	movs	r2, #0
	add	r7, sp, #164
	str	r7, [sp, #48]
.LEHB65:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj(PLT)
.LEHE65:
	ldr	r7, [sp, #140]
.L981:
	movs	r3, #0
	str	r8, [sp, #144]
	strb	r3, [r7, r8]
	add	r1, sp, #100
	ldr	r3, [sp, #140]
	add	r2, sp, #92
	str	r1, [sp, #36]
	cmp	r3, r6
	str	r2, [sp, #16]
	str	r1, [sp, #92]
	beq	.L1192
	ldr	r2, [sp, #16]
	str	r3, [r2]
	ldr	r3, [sp, #148]
	str	r3, [r2, #8]
.L983:
	ldr	r2, [sp, #16]
	ldr	r3, [sp, #144]
	str	r6, [sp, #140]
	str	r3, [r2, #4]
	movs	r3, #0
	str	r3, [sp, #144]
	strb	r3, [sp, #148]
.L977:
	ldr	r0, [sp, #164]
	ldr	r3, [sp, #28]
	cmp	r0, r3
	beq	.L984
	ldr	r1, [sp, #172]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L984:
	ldr	r1, [sp, #212]
	cbz	r1, .L985
	add	r0, sp, #212
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE(PLT)
.L985:
	ldr	r0, [sp, #188]
	add	r3, sp, #196
	str	r3, [sp, #24]
	cmp	r0, r3
	beq	.L986
	ldr	r1, [sp, #196]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L986:
	ldr	r0, [sp, #140]
	cmp	r0, r6
	beq	.L987
	ldr	r1, [sp, #148]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L987:
	ldr	r0, [r4]
	cmp	r0, r5
	beq	.L988
	ldr	r1, [r4, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L988:
	ldr	r0, [sp, #20]
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv(PLT)
	ldrsb	r3, [r0, #28]
	cbnz	r3, .L1177
	mov	r1, r0
	add	r0, sp, #164
.LEHB66:
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE(PLT)
.LEHE66:
	ldrsb	r3, [sp, #164]
.L1177:
	sub	r3, #3
	clz	r3, r3
	lsrs	r3, r3, #5
	cmp	r3, #0
	beq	.L1193
	ldr	r3, [sp, #24]
	add	r4, sp, #196
	str	r3, [sp, #188]
	movs	r1, #0
	ldr	r3, .L1221+4
	movs	r2, #5
	strb	r1, [sp, #201]
.LPIC21:
	add	r3, pc
	str	r2, [sp, #192]
	str	r4, [sp, #24]
	ldm	r3, {r0, r1}
	mov	r3, r4
	str	r0, [sp, #196]
	strb	r1, [sp, #200]
.L991:
	ldr	r1, [sp, #16]
	mvn	r0, #-2147483648
	ldr	r1, [r1, #4]
	subs	r0, r0, r1
	cmp	r0, r2
	bcc	.L1194
	ldr	r0, [sp, #16]
	adds	r4, r1, r2
	ldr	r6, [sp, #36]
	ldr	r5, [r0]
	cmp	r5, r6
	ite	eq
	moveq	r0, #15
	ldrne	r0, [r0, #8]
	cmp	r4, r0
	bhi	.L1019
	cbz	r2, .L1020
	adds	r0, r5, r1
	cmp	r2, #1
	beq	.L1195
	mov	r1, r3
	bl	memcpy(PLT)
	ldr	r3, [sp, #16]
	ldr	r5, [r3]
.L1020:
	ldr	r3, [sp, #16]
	str	r4, [r3, #4]
	movs	r3, #0
	strb	r3, [r5, r4]
	ldr	r0, [sp, #188]
	ldr	r3, [sp, #24]
	cmp	r0, r3
	beq	.L1022
	ldr	r1, [sp, #196]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1022:
	cmp	r9, #0
	bne	.L1196
	ldr	r3, [sp, #32]
	ldrd	r4, r3, [r3, #4]
	cmp	r4, r3
	beq	.L1024
.L1212:
	ldr	r3, [sp, #16]
	add	r0, r4, #8
	str	r0, [r4]
	ldrd	r6, r5, [r3]
	cmp	r5, #15
	bhi	.L1197
	cmp	r5, #1
	itt	eq
	ldrbeq	r3, [r6]	@ zero_extendqisi2
	strbeq	r3, [r4, #8]
	beq	.L1030
	cmp	r5, #0
	bne	.L1028
.L1030:
	ldr	r3, [r4]
	movs	r2, #0
	str	r5, [r4, #4]
	strb	r2, [r3, r5]
	ldr	r2, [sp, #32]
	ldr	r3, [r2, #4]
	adds	r3, r3, #24
	str	r3, [r2, #4]
.L1031:
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #36]
	ldr	r0, [r3]
	cmp	r0, r2
	beq	.L1032
	ldr	r1, [r3, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1032:
	ldr	r0, [sp, #20]
.LEHB67:
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv(PLT)
.LEHE67:
	ldr	r3, [sp, #40]
	ldr	r2, [sp, #20]
	ldr	r3, [r3, #4]
	ldr	r2, [r2, #4]
	cmp	r3, r2
	bne	.L1033
.L1178:
	ldr	r0, [sp, #40]
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	ldr	r0, [sp, #20]
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	ldr	r3, [sp, #32]
	ldrd	r5, r3, [r3]
	cmp	r3, r5
	beq	.L1067
	subs	r4, r3, r5
	movw	r1, #43691
	movt	r1, 43690
	mov	r0, r5
	asrs	r2, r4, #3
	str	r3, [sp, #8]
	mul	r2, r1, r2
	mov	r1, r3
	clz	r2, r2
	rsb	r2, r2, #31
	lsls	r2, r2, #1
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0(PLT)
	ldr	r3, [sp, #8]
	cmp	r4, #384
	ble	.L1035
	add	r4, r5, #384
	mov	r0, r5
	mov	r1, r4
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0(PLT)
	ldr	r3, [sp, #8]
	cmp	r3, r4
	beq	.L1037
	add	fp, r5, #392
	add	r5, r5, #360
	add	r2, sp, #196
	mov	r8, #0
	mov	r6, r5
	str	r2, [sp, #24]
	strd	r3, r2, [sp, #16]
	b	.L1064
.L1048:
	mov	r2, r6
	cbz	r6, .L1051
	mov	r0, r9
	str	r1, [sp, #8]
	bl	memcmp(PLT)
	ldr	r1, [sp, #8]
	cmp	r0, #0
	bne	.L1050
.L1051:
	subs	r0, r6, r5
	bne	.L1050
.L1052:
	add	r3, r10, #8
	mov	r5, r6
	cmp	r7, r3
	ldr	r6, [sp, #12]
	ldr	r3, [sp, #24]
	beq	.L1198
	cmp	r9, r3
	beq	.L1056
	strd	r9, r5, [r10]
	ldr	r2, [r10, #8]
	ldr	r3, [sp, #196]
	str	r3, [r10, #8]
	cmp	r7, #0
	beq	.L1062
	str	r2, [sp, #196]
	str	r7, [sp, #188]
.L1059:
	str	r8, [sp, #192]
	strb	r8, [r7]
	ldr	r0, [sp, #188]
	ldr	r3, [sp, #24]
	cmp	r0, r3
	beq	.L1063
	ldr	r1, [sp, #196]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1063:
	ldr	r2, [sp, #16]
	add	r3, r6, #48
	add	fp, fp, #24
	adds	r6, r6, #24
	cmp	r2, r3
	beq	.L1037
.L1064:
	ldr	r3, [sp, #24]
	mov	r7, fp
	str	r3, [sp, #188]
	ldr	r2, [r6, #28]
	ldr	r3, [r6, #24]
	cmp	r3, fp
	beq	.L1199
	str	r3, [sp, #188]
	ldr	r3, [r6, #32]
	str	r3, [sp, #196]
.L1039:
	ldr	r3, [r6, #28]
	add	r4, r6, #8
	str	r3, [sp, #192]
	str	r6, [sp, #12]
	strd	fp, r8, [r6, #24]
	strb	r8, [r6, #32]
.L1040:
	ldr	r6, [sp, #192]
	add	r10, r4, #16
	ldr	r5, [r4, #-4]
	ldr	r9, [sp, #188]
	ldr	r1, [r4, #-8]
	cmp	r6, r5
	bls	.L1048
	mov	r0, r6
	cbz	r5, .L1050
	mov	r2, r5
	mov	r0, r9
	str	r1, [sp, #8]
	bl	memcmp(PLT)
	ldr	r1, [sp, #8]
	cmp	r0, #0
	beq	.L1051
.L1050:
	cmp	r0, #0
	bge	.L1052
	add	r2, r4, #24
	cmp	r7, r2
	beq	.L1200
	cmp	r4, r1
	beq	.L1041
	ldr	r3, [r4]
	ldr	r2, [r4, #24]
	strd	r1, r5, [r4, #16]
	str	r3, [r4, #24]
	cmp	r7, #0
	beq	.L1047
	str	r7, [r4, #-8]
	str	r2, [r4]
.L1044:
	str	r8, [r4, #-4]
	subs	r4, r4, #24
	strb	r8, [r7]
	ldr	r7, [r4, #16]
	b	.L1040
.L968:
	mvn	r3, #-2147483648
	subs	r3, r3, r1
	cmp	r2, r3
	bhi	.L970
.L1100:
	cmp	r2, #0
	beq	.L981
	adds	r3, r7, r1
	cmp	r2, #1
	beq	.L1201
	mov	r1, r0
	mov	r0, r3
	bl	memcpy(PLT)
	ldr	r7, [sp, #140]
	b	.L981
.L1180:
	add	r4, sp, #116
	add	r5, sp, #124
	mov	r7, r5
	movs	r3, #45
	str	r5, [r4]
	strb	r3, [r4, #8]
	movs	r3, #1
	str	r3, [r4, #4]
	movs	r3, #0
	strb	r3, [r5, #1]
.L1071:
	adds	r6, r6, #48
	uxtb	r6, r6
	b	.L1083
.L1193:
	ldr	r0, [sp, #20]
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv(PLT)
	ldrsb	r3, [r0, #28]
	cmp	r3, #0
	it	ne
	cmpne	r3, #3
	bne	.L992
	mov	r1, r0
	mov	r0, fp
.LEHB68:
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE(PLT)
	ldrsb	r3, [sp, #188]
.L992:
	cmp	r3, #2
	beq	.L1202
	ldr	r0, [sp, #20]
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv(PLT)
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE(PLT)
.LEHE68:
	cmp	r0, #10
	mov	r4, r0
	sbcs	r3, r1, #0
	mov	r5, r1
	itt	cc
	ldrcc	r3, [sp, #28]
	strcc	r3, [sp, #164]
	bcc	.L995
	cmp	r0, #100
	sbcs	r3, r1, #0
	itttt	cc
	movcc	r6, #2
	addcc	r0, sp, #172
	ldrcc	r3, [sp, #28]
	strcc	r3, [sp, #164]
	bcc	.L997
	cmp	r4, #1000
	sbcs	r3, r1, #0
	bcc	.L1203
	movw	r3, #10000
	cmp	r4, r3
	sbcs	r3, r1, #0
	bcc	.L999
	movw	r3, #16959
	movt	r3, 15
	movw	r2, #57599
	movt	r2, 1525
	str	r3, [sp, #48]
	movw	r3, #38528
	movt	r3, 152
	ldr	r8, [sp, #48]
	movw	r7, #34463
	movt	r7, 1
	str	fp, [sp, #60]
	mov	r0, r4
	str	r10, [sp, #48]
	movs	r6, #1
	mov	r9, #0
	mov	fp, r2
	mov	r10, r3
	strd	r4, r1, [sp, #52]
	b	.L1000
.L1005:
	cmp	r8, r5
	sbcs	r3, r9, r4
	bcs	.L1204
	cmp	r5, r10
	sbcs	r3, r4, #0
	bcc	.L1205
	cmp	fp, r5
	sbcs	r4, r9, r4
	bcs	.L1206
.L1000:
	mov	r5, r0
	movs	r3, #0
	movw	r2, #10000
	mov	r4, r1
	bl	__aeabi_uldivmod(PLT)
	cmp	r7, r5
	mov	ip, r6
	sbcs	r3, r9, r4
	add	r6, r6, #4
	bcc	.L1005
	ldrd	r4, r5, [sp, #52]
	ldr	fp, [sp, #60]
	ldr	r10, [sp, #48]
.L1002:
	ldr	r3, [sp, #28]
	cmp	r6, #15
	str	r3, [sp, #164]
	bhi	.L1207
	cmp	r6, #0
	bne	.L1208
	ldr	r1, .L1221+8
	movs	r2, #201
	mov	r0, fp
	ldr	r8, [sp, #28]
.LPIC32:
	add	r1, pc
	str	r6, [sp, #168]
	strb	r6, [sp, #172]
	bl	memcpy(PLT)
.L1010:
	subs	r6, r6, #2
	movw	r9, #34079
	movt	r9, 20971
	add	r1, r8, r6
	movw	r0, #23593
	movt	r0, 49807
	movw	lr, #10485
	movt	lr, 36700
	movs	r6, #25
	str	r8, [sp, #28]
.L1013:
	lsrs	r3, r4, #20
	mov	ip, r4
	orr	r3, r3, r5, lsl #12
	mov	r7, r5
	ubfx	r2, r3, #0, #20
	ubfx	r3, r4, #0, #20
	add	r3, r3, r2
	ubfx	r2, r5, #8, #20
	add	r3, r3, r2
	add	r3, r3, r5, lsr #28
	umull	r8, r2, r9, r3
	lsrs	r2, r2, #3
	mls	r2, r6, r2, r3
	subs	r4, r4, r2
	sbc	r3, r5, #0
	mul	r5, lr, r4
	umull	r8, r4, r4, r0
	mla	r5, r0, r3, r5
	and	r3, r8, #3
	add	r5, r5, r4
	lsr	r8, r8, #2
	orr	r4, r8, r5, lsl #30
	umull	r3, r8, r3, r6
	lsrs	r5, r5, #2
	adds	r3, r3, r2
	adds	r3, r3, r3
	ldrh	r3, [fp, r3]
	strh	r3, [r1], #-2	@ unaligned
	movw	r3, #10000
	cmp	ip, r3
	sbcs	r3, r7, #0
	bcs	.L1013
	cmp	ip, #1000
	ldr	r8, [sp, #28]
	sbcs	r7, r7, #0
	bcc	.L1011
.L1012:
	adds	r4, r4, r4
	adds	r3, r4, #1
	ldrb	r3, [fp, r3]	@ zero_extendqisi2
	strb	r3, [r8, #1]
	ldrb	r3, [fp, r4]	@ zero_extendqisi2
.L1014:
	strb	r3, [r8]
	add	r3, sp, #164
	mov	r0, r3
	str	r3, [sp, #48]
	movs	r3, #6
	str	r3, [sp]
	ldr	r3, .L1221+12
	movs	r2, #0
	mov	r1, r2
.LPIC26:
	add	r3, pc
.LEHB69:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj(PLT)
.LEHE69:
	ldr	r3, [sp, #24]
	mov	r5, r0
	str	r3, [sp, #188]
	mov	r4, r0
	ldr	r2, [r0, #4]
	ldr	r3, [r5], #8
	cmp	r3, r5
	ittt	ne
	strne	r3, [sp, #188]
	ldrne	r3, [r0, #8]
	strne	r3, [sp, #196]
	beq	.L1209
.L1016:
	ldr	r3, [r4, #4]
	mov	r9, #1
	str	r3, [sp, #192]
	movs	r3, #0
	str	r5, [r4]
	strb	r3, [r4, #8]
	str	r3, [r4, #4]
	ldrd	r3, r2, [sp, #188]
	b	.L991
.L1179:
	rsbs	r6, r6, #0
	cmp	r6, #9
	bls	.L1069
	mov	r9, #1
	b	.L1070
.L1035:
	mov	r1, r3
	mov	r0, r5
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0(PLT)
.L1037:
	ldr	r3, [sp, #32]
	ldrd	r4, r5, [r3]
	cmp	r5, r4
	beq	.L1067
.L1066:
	ldr	r0, [r4]
.LEHB70:
	bl	puts(PLT)
.LEHE70:
	adds	r4, r4, #24
	cmp	r5, r4
	bne	.L1066
.L1067:
	ldr	r0, [sp, #32]
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev.isra.0(PLT)
	add	sp, sp, #396
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L964:
	cmp	r7, #0
	beq	.L966
	ldr	r0, [sp, #28]
	b	.L963
.L1086:
	movs	r3, #1
	str	r3, [sp]
	ldr	r3, .L1221+16
	movs	r2, #0
	mov	r0, r4
.LPIC31:
	add	r3, pc
.LEHB71:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj(PLT)
.LEHE71:
	b	.L1087
.L1188:
	cmp	r7, #0
	blt	.L1210
	adds	r0, r7, #1
	bmi	.L1211
.LEHB72:
	bl	_Znwj(PLT)
.LEHE72:
	str	r7, [sp, #172]
	str	r0, [sp, #164]
.L963:
	mov	r2, r7
	mov	r1, r8
	bl	memcpy(PLT)
	ldr	r2, [sp, #164]
	b	.L965
.L1019:
	ldr	r5, [sp, #16]
	str	r2, [sp]
	movs	r2, #0
	mov	r0, r5
.LEHB73:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj(PLT)
.LEHE73:
	ldr	r5, [r5]
	b	.L1020
.L1196:
	add	r0, sp, #164
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r3, [sp, #32]
	ldrd	r4, r3, [r3, #4]
	cmp	r4, r3
	bne	.L1212
.L1024:
	ldr	r2, [sp, #16]
	mov	r1, r4
	ldr	r0, [sp, #32]
.LEHB74:
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_(PLT)
	b	.L1031
.L1195:
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r5, r1]
	ldr	r3, [sp, #16]
	ldr	r5, [r3]
	b	.L1020
.L1200:
	cmp	r4, r1
	beq	.L1041
	ldr	r3, [r4]
	str	r1, [r4, #16]
	strd	r5, r3, [r4, #20]
.L1047:
	mov	r7, r4
	str	r4, [r4, #-8]
	b	.L1044
.L1041:
	sub	r2, r4, #8
	cmp	r10, r2
	beq	.L1107
	cbz	r5, .L1045
	cmp	r5, #1
	beq	.L1213
	mov	r2, r5
	mov	r0, r7
	bl	memcpy(PLT)
	ldr	r5, [r4, #-4]
	ldr	r7, [r4, #16]
.L1045:
	str	r5, [r4, #20]
	strb	r8, [r7, r5]
	ldr	r7, [r4, #-8]
	b	.L1044
.L1198:
	cmp	r9, r3
	beq	.L1056
	strd	r9, r5, [r10]
	ldr	r3, [sp, #196]
	str	r3, [r10, #8]
.L1062:
	ldr	r3, [sp, #24]
	str	r3, [sp, #188]
	ldr	r3, [sp, #20]
	str	r3, [sp, #24]
	mov	r7, r3
	b	.L1059
.L1112:
	mov	r8, #7
	b	.L1078
.L1113:
	mov	r8, #8
	b	.L1078
.L1213:
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [r7]
	ldr	r5, [r4, #-4]
	ldr	r7, [r4, #16]
	b	.L1045
.L1197:
	cmp	r5, #0
	blt	.L1214
	adds	r0, r5, #1
	bmi	.L1215
	bl	_Znwj(PLT)
.LEHE74:
	str	r5, [r4, #8]
	str	r0, [r4]
.L1028:
	mov	r1, r6
	mov	r2, r5
	bl	memcpy(PLT)
	b	.L1030
.L1114:
	mov	r8, #9
	b	.L1078
.L1191:
	add	r2, sp, #164
	str	r2, [sp, #48]
	mov	r0, r2
	movs	r2, #0
	mov	r3, r7
	str	r1, [sp]
	mov	r1, r2
	add	r7, sp, #140
	str	r7, [sp, #16]
.LEHB75:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj(PLT)
.LEHE75:
	mov	r8, r0
	add	r2, sp, #100
	str	r2, [sp, #92]
	add	r3, sp, #92
	str	r3, [sp, #16]
	mov	r7, r0
	ldr	r3, [r8], #8
	str	r2, [sp, #36]
	cmp	r3, r8
	ldr	r2, [r0, #4]
	beq	.L1216
	ldr	r1, [sp, #16]
	str	r3, [r1]
	ldr	r3, [r0, #8]
	str	r3, [r1, #8]
.L976:
	ldr	r3, [sp, #16]
	str	r8, [r7]
	str	r2, [r3, #4]
	movs	r3, #0
	str	r3, [r7, #4]
	strb	r3, [r7, #8]
	b	.L977
.L1186:
	ldr	r2, [r4, #4]
	mov	r1, r5
	mov	r0, r6
	adds	r2, r2, #1
	bl	memcpy(PLT)
	b	.L958
.L1056:
	add	r3, sp, #188
	cmp	r10, r3
	beq	.L1109
	cbz	r5, .L1060
	cmp	r5, #1
	beq	.L1217
	mov	r2, r5
	mov	r1, r9
	mov	r0, r7
	bl	memcpy(PLT)
.L1060:
	ldr	r3, [sp, #192]
	ldr	r2, [r10]
	str	r3, [r10, #4]
	strb	r8, [r2, r3]
	ldr	r7, [sp, #188]
	b	.L1059
.L1199:
	ldr	r0, [sp, #24]
	adds	r2, r2, #1
	mov	r1, fp
	bl	memcpy(PLT)
	b	.L1039
.L1189:
	ldr	r0, [sp, #164]
	cmp	r8, #15
	bls	.L968
	ldr	r3, [sp, #28]
	cmp	r0, r3
	beq	.L1218
	movs	r3, #15
	str	r3, [sp, #16]
	b	.L969
.L1202:
	ldr	r1, .L1221+20
	add	r2, sp, #140
	mov	r0, fp
.LPIC22:
	add	r1, pc
.LEHB76:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
	ldrd	r3, r2, [sp, #188]
	mov	r9, #0
	b	.L991
.L1107:
	mov	r7, r1
	b	.L1044
.L1192:
	ldr	r2, [sp, #144]
	mov	r1, r6
	ldr	r0, [sp, #36]
	adds	r2, r2, #1
	bl	memcpy(PLT)
	b	.L983
.L1207:
	cmp	r6, #0
	blt	.L1219
	adds	r0, r6, #1
	bmi	.L1220
	bl	_Znwj(PLT)
.LEHE76:
	str	r6, [sp, #172]
	str	r0, [sp, #164]
.L997:
	mov	r2, r6
	movs	r1, #0
	bl	memset(PLT)
	ldr	r3, [sp, #164]
	ldr	r1, .L1221+24
	movs	r2, #0
	str	r6, [sp, #168]
	mov	r0, fp
	strb	r2, [r3, r6]
.LPIC25:
	add	r1, pc
	movs	r2, #201
	ldrd	r8, r6, [sp, #164]
	bl	memcpy(PLT)
	cmp	r4, #100
	sbcs	r3, r5, #0
	bcs	.L1010
	b	.L1012
.L1208:
	cmp	r6, #1
	bne	.L1105
.L995:
	ldr	r2, [sp, #164]
	movs	r1, #1
	str	r1, [sp, #168]
	movs	r3, #0
	ldr	r1, .L1221+28
	mov	r0, fp
	strb	r3, [sp, #172]
	strb	r3, [r2, #1]
.LPIC24:
	add	r1, pc
	movs	r2, #201
	ldrd	r8, r6, [sp, #164]
	bl	memcpy(PLT)
	cmp	r4, #100
	sbcs	r3, r5, #0
	bcs	.L1010
.L1011:
	add	r3, r4, #48
	uxtb	r3, r3
	b	.L1014
.L1190:
	mov	ip, #15
	b	.L973
.L1201:
	ldrb	r3, [r0]	@ zero_extendqisi2
	strb	r3, [r7, r1]
	ldr	r7, [sp, #140]
	b	.L981
.L1204:
	ldrd	r4, r5, [sp, #52]
	add	r6, ip, #5
	ldr	fp, [sp, #60]
	ldr	r10, [sp, #48]
	b	.L1002
.L1205:
	ldrd	r4, r5, [sp, #52]
	add	r6, ip, #6
	ldr	fp, [sp, #60]
	ldr	r10, [sp, #48]
	b	.L1002
.L1206:
	ldrd	r4, r5, [sp, #52]
	add	r6, ip, #7
	ldr	fp, [sp, #60]
	ldr	r10, [sp, #48]
	b	.L1002
.L1209:
	ldr	r0, [sp, #24]
	adds	r2, r2, #1
	mov	r1, r5
	bl	memcpy(PLT)
	b	.L1016
.L1216:
	adds	r2, r2, #1
	ldr	r0, [sp, #36]
	mov	r1, r8
	bl	memcpy(PLT)
	ldr	r2, [r7, #4]
	b	.L976
.L1211:
.LEHB77:
	bl	_ZSt17__throw_bad_allocv(PLT)
.LEHE77:
.L1181:
	add	r4, sp, #116
	add	r5, sp, #124
	add	r7, r9, #2
	mov	r8, #2
	str	r5, [r4]
	b	.L1072
.L1217:
	ldrb	r3, [r9]	@ zero_extendqisi2
	strb	r3, [r7]
	b	.L1060
.L1182:
	add	r4, sp, #116
	add	r5, sp, #124
	add	r7, r9, #3
	mov	r8, #3
	str	r5, [r4]
	b	.L1072
.L1183:
	add	r4, sp, #116
	add	r5, sp, #124
	add	r7, r9, #4
	mov	r8, #4
	str	r5, [r4]
	b	.L1072
.L1105:
	ldr	r0, [sp, #28]
	b	.L997
.L1215:
.LEHB78:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L1218:
	mvn	r3, #-2147483648
	subs	r3, r3, r1
	cmp	r2, r3
	bhi	.L970
	ldr	lr, [sp, #28]
	b	.L971
.L1109:
	mov	r7, r9
	b	.L1059
.L1069:
	add	r4, sp, #116
	mov	r9, #1
	add	r5, sp, #124
	mov	r8, r9
	movs	r7, #2
	str	r5, [r4]
	b	.L1072
.L1220:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L1203:
	ldr	r3, [sp, #28]
	movs	r6, #3
	add	r0, sp, #172
	str	r3, [sp, #164]
	b	.L997
.L999:
	ldr	r3, [sp, #28]
	movs	r6, #4
	add	r0, sp, #172
	str	r3, [sp, #164]
	b	.L997
.L1184:
	mov	r8, #1
	b	.L1079
.L1219:
	ldr	r0, .L1221+32
.LPIC23:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE78:
.L1194:
	ldr	r0, .L1221+36
.LPIC27:
	add	r0, pc
.LEHB79:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE79:
.L1185:
	ldr	r0, .L1221+40
.LPIC30:
	add	r0, pc
.LEHB80:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE80:
.L1187:
	ldr	r0, .L1221+44
.LPIC18:
	add	r0, pc
.LEHB81:
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L1210:
	ldr	r0, .L1221+48
.LPIC19:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE81:
.L1214:
	ldr	r0, .L1221+52
.LPIC28:
	add	r0, pc
.LEHB82:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE82:
.L970:
	ldr	r0, .L1221+56
	add	r3, sp, #164
	str	r3, [sp, #48]
	add	r3, sp, #140
.LPIC20:
	add	r0, pc
	str	r3, [sp, #16]
.LEHB83:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE83:
.L1117:
	add	r3, sp, #140
	str	r3, [sp, #16]
	b	.L1092
.L1122:
	b	.L1094
.L1116:
	b	.L1093
.L1118:
	add	r3, sp, #140
	str	r3, [sp, #16]
	b	.L1091
.L1120:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	cmp	r9, #0
	beq	.L1098
	add	r3, sp, #164
	str	r3, [sp, #48]
.L1097:
	ldr	r0, [sp, #48]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1098:
	ldr	r0, [sp, #16]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1094
.L1119:
	ldr	r0, [sp, #48]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1091:
	add	r0, sp, #212
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1092:
	ldr	r0, [sp, #16]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1093:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1094:
	ldr	r0, [sp, #40]
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	ldr	r0, [sp, #20]
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
.L1099:
	ldr	r0, [sp, #32]
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev.isra.0(PLT)
.LEHB84:
	bl	__cxa_end_cleanup(PLT)
.LEHE84:
.L1121:
	b	.L1098
.L1124:
	b	.L1097
.L1123:
	b	.L1099
.L1222:
	.align	2
.L1221:
	.word	.LC11-(.LPIC29+4)
	.word	.LC9-(.LPIC21+4)
	.word	.LC11-(.LPIC32+4)
	.word	.LC12-(.LPIC26+4)
	.word	.LC13-(.LPIC31+4)
	.word	.LC10-(.LPIC22+4)
	.word	.LC11-(.LPIC25+4)
	.word	.LC11-(.LPIC24+4)
	.word	.LC2-(.LPIC23+4)
	.word	.LC8-(.LPIC27+4)
	.word	.LC8-(.LPIC30+4)
	.word	.LC3-(.LPIC18+4)
	.word	.LC2-(.LPIC19+4)
	.word	.LC2-(.LPIC28+4)
	.word	.LC8-(.LPIC20+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6030:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6030-.LLSDACSB6030
.LLSDACSB6030:
	.uleb128 .LEHB63-.LFB6030
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L1123-.LFB6030
	.uleb128 0
	.uleb128 .LEHB64-.LFB6030
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L1117-.LFB6030
	.uleb128 0
	.uleb128 .LEHB65-.LFB6030
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L1119-.LFB6030
	.uleb128 0
	.uleb128 .LEHB66-.LFB6030
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L1121-.LFB6030
	.uleb128 0
	.uleb128 .LEHB67-.LFB6030
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L1122-.LFB6030
	.uleb128 0
	.uleb128 .LEHB68-.LFB6030
	.uleb128 .LEHE68-.LEHB68
	.uleb128 .L1121-.LFB6030
	.uleb128 0
	.uleb128 .LEHB69-.LFB6030
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L1124-.LFB6030
	.uleb128 0
	.uleb128 .LEHB70-.LFB6030
	.uleb128 .LEHE70-.LEHB70
	.uleb128 .L1123-.LFB6030
	.uleb128 0
	.uleb128 .LEHB71-.LFB6030
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L1116-.LFB6030
	.uleb128 0
	.uleb128 .LEHB72-.LFB6030
	.uleb128 .LEHE72-.LEHB72
	.uleb128 .L1118-.LFB6030
	.uleb128 0
	.uleb128 .LEHB73-.LFB6030
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L1120-.LFB6030
	.uleb128 0
	.uleb128 .LEHB74-.LFB6030
	.uleb128 .LEHE74-.LEHB74
	.uleb128 .L1121-.LFB6030
	.uleb128 0
	.uleb128 .LEHB75-.LFB6030
	.uleb128 .LEHE75-.LEHB75
	.uleb128 .L1119-.LFB6030
	.uleb128 0
	.uleb128 .LEHB76-.LFB6030
	.uleb128 .LEHE76-.LEHB76
	.uleb128 .L1121-.LFB6030
	.uleb128 0
	.uleb128 .LEHB77-.LFB6030
	.uleb128 .LEHE77-.LEHB77
	.uleb128 .L1118-.LFB6030
	.uleb128 0
	.uleb128 .LEHB78-.LFB6030
	.uleb128 .LEHE78-.LEHB78
	.uleb128 .L1121-.LFB6030
	.uleb128 0
	.uleb128 .LEHB79-.LFB6030
	.uleb128 .LEHE79-.LEHB79
	.uleb128 .L1120-.LFB6030
	.uleb128 0
	.uleb128 .LEHB80-.LFB6030
	.uleb128 .LEHE80-.LEHB80
	.uleb128 .L1116-.LFB6030
	.uleb128 0
	.uleb128 .LEHB81-.LFB6030
	.uleb128 .LEHE81-.LEHB81
	.uleb128 .L1118-.LFB6030
	.uleb128 0
	.uleb128 .LEHB82-.LFB6030
	.uleb128 .LEHE82-.LEHB82
	.uleb128 .L1121-.LFB6030
	.uleb128 0
	.uleb128 .LEHB83-.LFB6030
	.uleb128 .LEHE83-.LEHB83
	.uleb128 .L1119-.LFB6030
	.uleb128 0
	.uleb128 .LEHB84-.LFB6030
	.uleb128 .LEHE84-.LEHB84
	.uleb128 0
	.uleb128 0
.LLSDACSE6030:
	.text
	.fnend
	.size	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE, .-_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
	.section	.text._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"axG",%progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE, %function
_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE:
	.fnstart
.LFB6664:
	@ args = 0, pretend = 0, frame = 296
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, .L1301
	ldrd	r5, r6, [r1]
	.pad #308
	sub	sp, sp, #308
.LPIC35:
	add	r4, pc
	add	r10, sp, #64
	clz	r3, r5
	cmp	r6, #0
	str	r0, [sp, #12]
	lsr	r3, r3, #5
	str	r10, [sp, #56]
	it	eq
	moveq	r3, #0
	cmp	r3, #0
	bne	.L1291
	cmp	r6, #15
	bhi	.L1292
	cmp	r6, #1
	bne	.L1229
	ldrb	r3, [r5]	@ zero_extendqisi2
	strb	r3, [sp, #64]
.L1231:
	mov	r3, r10
.L1230:
	add	r9, sp, #168
	movs	r5, #0
	str	r6, [sp, #60]
	mov	r0, r9
	strb	r5, [r3, r6]
	add	r6, sp, #104
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L1301+4
	mov	r1, r5
	ldr	r2, [r4, r3]
	ldr	r3, .L1301+8
	strh	r5, [sp, #284]	@ movhi
	str	r2, [sp, #28]
	adds	r2, r2, #8
	str	r5, [sp, #280]
	str	r2, [sp, #168]
	strd	r5, r5, [sp, #288]
	strd	r5, r5, [sp, #296]
	ldr	r3, [r4, r3]
	ldr	r2, [r3, #4]
	ldr	r3, [r3, #8]
	str	r2, [sp, #104]
	ldr	r0, [r2, #-12]
	str	r2, [sp, #20]
	str	r3, [sp, #24]
	str	r3, [r6, r0]
	add	r0, r0, r6
.LEHB85:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE85:
	ldr	r3, .L1301+12
	add	r0, sp, #136
	add	fp, sp, #152
	ldr	r2, [r4, r3]
	ldr	r3, .L1301+16
	mov	r1, r2
	str	r2, [sp, #44]
	str	r0, [sp, #36]
	adds	r2, r2, #12
	str	r2, [sp, #104]
	add	r2, r1, #32
	str	r2, [sp, #168]
	movs	r2, #0
	ldr	r3, [r4, r3]
	str	r3, [sp, #32]
	strd	r5, r5, [sp, #112]
	adds	r3, r3, #8
	strd	r5, r5, [sp, #120]
	str	r3, [sp, #108]
	movs	r3, #0
	strd	r2, [sp, #128]
	bl	_ZNSt6localeC1Ev(PLT)
	ldr	r3, .L1301+20
	add	r1, sp, #108
	mov	r0, r9
	ldr	r3, [r4, r3]
	str	r3, [sp, #40]
	str	r5, [sp, #148]
	adds	r3, r3, #8
	strb	r5, [sp, #152]
	str	r3, [sp, #108]
	movs	r3, #16
	str	fp, [sp, #144]
	str	r3, [sp, #140]
.LEHB86:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE86:
	ldr	r3, [sp, #104]
	movs	r1, #34
	strb	r1, [sp, #53]
	ldr	r3, [r3, #-12]
	add	r3, r3, #304
	add	r3, sp, r3
	ldr	r3, [r3, #-192]
	cmp	r3, #0
	beq	.L1237
	movs	r2, #1
	add	r1, sp, #53
	mov	r0, r6
.LEHB87:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.L1238:
	ldrd	r5, r7, [sp, #56]
	add	r7, r7, r5
	cmp	r5, r7
	ittt	ne
	addne	r3, sp, #54
	movne	r8, #92
	strne	r3, [sp, #16]
	bne	.L1247
	b	.L1248
.L1294:
	movs	r2, #1
	add	r1, sp, #55
	mov	r0, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	cmp	r7, r5
	beq	.L1248
.L1247:
	ldr	r2, [sp, #104]
	ldrb	r4, [r5], #1	@ zero_extendqisi2
	ldr	r3, [r2, #-12]
	cmp	r4, #34
	it	ne
	cmpne	r4, #92
	add	r3, r3, #304
	add	r3, sp, r3
	ldr	r3, [r3, #-192]
	beq	.L1293
.L1242:
	ldr	r3, [r2, #-12]
	strb	r4, [sp, #55]
	add	r3, r3, #304
	add	r3, sp, r3
	ldr	r3, [r3, #-192]
	cmp	r3, #0
	bne	.L1294
	mov	r1, r4
	mov	r0, r6
	bl	_ZNSo3putEc(PLT)
	cmp	r7, r5
	bne	.L1247
.L1248:
	ldr	r3, [sp, #104]
	movs	r1, #34
	strb	r1, [sp, #80]
	ldr	r3, [r3, #-12]
	add	r3, r3, #304
	add	r3, sp, r3
	ldr	r3, [r3, #-192]
	cmp	r3, #0
	beq	.L1295
	movs	r2, #1
	add	r1, sp, #80
	mov	r0, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.LEHE87:
.L1249:
	ldr	r0, [sp, #128]
	movs	r2, #0
	add	r4, sp, #88
	str	r2, [sp, #84]
	strb	r2, [sp, #88]
	str	r4, [sp, #80]
	cmp	r0, #0
	beq	.L1250
	ldrd	r7, r3, [sp, #120]
	add	r5, sp, #80
	mov	r1, r2
	cmp	r0, r7
	ite	ls
	movls	ip, #0
	movhi	ip, #1
	cmp	r7, r2
	it	eq
	orreq	ip, ip, #1
	cmp	ip, r2
	it	eq
	moveq	r0, r7
	subs	r0, r0, r3
	str	r0, [sp]
	mov	r0, r5
.LEHB88:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj(PLT)
.LEHE88:
.L1252:
	ldrd	r1, r2, [sp, #80]
	ldr	r0, [sp, #12]
.LEHB89:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.LEHE89:
	ldr	r0, [sp, #80]
	cmp	r0, r4
	beq	.L1264
	ldr	r1, [sp, #88]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1264:
	ldr	r2, [sp, #44]
	ldr	r3, [sp, #40]
	ldr	r0, [sp, #144]
	adds	r3, r3, #8
	str	r3, [sp, #108]
	cmp	r0, fp
	add	r3, r2, #12
	str	r3, [sp, #104]
	add	r3, r2, #32
	str	r3, [sp, #168]
	beq	.L1265
	ldr	r1, [sp, #152]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1265:
	ldrd	r3, r0, [sp, #32]
	adds	r3, r3, #8
	str	r3, [sp, #108]
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r2, [sp, #20]
	str	r2, [sp, #104]
	mov	r0, r9
	ldr	r3, [sp, #28]
	ldr	r2, [r2, #-12]
	ldr	r1, [sp, #24]
	adds	r3, r3, #8
	add	r2, r2, #304
	add	r2, sp, r2
	str	r1, [r2, #-200]
	str	r3, [sp, #168]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	ldr	r0, [sp, #56]
	cmp	r0, r10
	beq	.L1279
	ldr	r1, [sp, #64]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1279:
	ldr	r0, [sp, #12]
	add	sp, sp, #308
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1229:
	cmp	r6, #0
	beq	.L1231
	mov	r0, r10
	b	.L1228
.L1293:
	strb	r8, [sp, #54]
	cbz	r3, .L1243
	ldr	r1, [sp, #16]
	movs	r2, #1
	mov	r0, r6
.LEHB90:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.L1290:
	ldr	r2, [sp, #104]
	b	.L1242
.L1243:
	movs	r1, #92
	mov	r0, r6
	bl	_ZNSo3putEc(PLT)
	b	.L1290
.L1295:
	mov	r0, r6
	bl	_ZNSo3putEc(PLT)
	b	.L1249
.L1237:
	mov	r0, r6
	bl	_ZNSo3putEc(PLT)
.LEHE90:
	b	.L1238
.L1292:
	cmp	r6, #0
	blt	.L1296
	adds	r0, r6, #1
	bmi	.L1297
.LEHB91:
	bl	_Znwj(PLT)
.LEHE91:
	str	r6, [sp, #64]
	str	r0, [sp, #56]
.L1228:
	mov	r1, r5
	mov	r2, r6
	bl	memcpy(PLT)
	ldr	r3, [sp, #56]
	b	.L1230
.L1250:
	ldr	r7, [sp, #148]
	cmp	r7, #15
	bhi	.L1298
	cbnz	r7, .L1258
.L1260:
	mov	r2, r4
.L1259:
	movs	r3, #0
	str	r7, [sp, #84]
	strb	r3, [r2, r7]
	b	.L1252
.L1258:
	ldr	r1, [sp, #144]
	cmp	r7, #1
	bne	.L1271
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [sp, #88]
	b	.L1260
.L1298:
	cmp	r7, #0
	blt	.L1299
	cmp	r7, #29
	bhi	.L1300
	mov	r8, #30
	movs	r0, #31
.L1255:
	add	r5, sp, #80
.LEHB92:
	bl	_Znwj(PLT)
.LEHE92:
	mov	r5, r0
	ldr	r0, [sp, #80]
	cmp	r0, r4
	beq	.L1256
	ldr	r1, [sp, #88]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1256:
	ldr	r1, [sp, #144]
	str	r8, [sp, #88]
	str	r5, [sp, #80]
.L1257:
	mov	r2, r7
	mov	r0, r5
	bl	memcpy(PLT)
	ldr	r2, [sp, #80]
	b	.L1259
.L1297:
.LEHB93:
	bl	_ZSt17__throw_bad_allocv(PLT)
.LEHE93:
.L1300:
	adds	r0, r7, #1
	it	pl
	movpl	r8, r7
	bpl	.L1255
	add	r5, sp, #80
.LEHB94:
	bl	_ZSt17__throw_bad_allocv(PLT)
.LEHE94:
.L1271:
	mov	r5, r4
	b	.L1257
.L1291:
	ldr	r0, .L1301+24
.LPIC33:
	add	r0, pc
.LEHB95:
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.LEHE95:
.L1299:
	ldr	r0, .L1301+28
	add	r5, sp, #80
.LPIC36:
	add	r0, pc
.LEHB96:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE96:
.L1296:
	ldr	r0, .L1301+32
.LPIC34:
	add	r0, pc
.LEHB97:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L1273:
	add	r0, sp, #80
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1263:
	mov	r0, r6
	bl	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
.L1236:
	add	r0, sp, #56
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE97:
.L1276:
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1263
.L1272:
	b	.L1263
.L1274:
.L1235:
	ldr	r3, [sp, #28]
	mov	r0, r9
	adds	r3, r3, #8
	str	r3, [sp, #168]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	b	.L1236
.L1275:
	ldr	r3, [sp, #40]
	ldr	r0, [sp, #144]
	adds	r3, r3, #8
	str	r3, [sp, #108]
	cmp	r0, fp
	beq	.L1234
	ldr	r1, [sp, #152]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1234:
	ldrd	r3, r0, [sp, #32]
	adds	r3, r3, #8
	str	r3, [sp, #108]
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r2, [sp, #20]
	ldr	r3, [r2, #-12]
	str	r2, [sp, #104]
	add	r3, r3, #304
	ldr	r2, [sp, #24]
	add	r3, sp, r3
	str	r2, [r3, #-200]
	b	.L1235
.L1302:
	.align	2
.L1301:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC35+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.word	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(GOT)
	.word	.LC3-(.LPIC33+4)
	.word	.LC2-(.LPIC36+4)
	.word	.LC2-(.LPIC34+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6664:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6664-.LLSDACSB6664
.LLSDACSB6664:
	.uleb128 .LEHB85-.LFB6664
	.uleb128 .LEHE85-.LEHB85
	.uleb128 .L1274-.LFB6664
	.uleb128 0
	.uleb128 .LEHB86-.LFB6664
	.uleb128 .LEHE86-.LEHB86
	.uleb128 .L1275-.LFB6664
	.uleb128 0
	.uleb128 .LEHB87-.LFB6664
	.uleb128 .LEHE87-.LEHB87
	.uleb128 .L1272-.LFB6664
	.uleb128 0
	.uleb128 .LEHB88-.LFB6664
	.uleb128 .LEHE88-.LEHB88
	.uleb128 .L1276-.LFB6664
	.uleb128 0
	.uleb128 .LEHB89-.LFB6664
	.uleb128 .LEHE89-.LEHB89
	.uleb128 .L1273-.LFB6664
	.uleb128 0
	.uleb128 .LEHB90-.LFB6664
	.uleb128 .LEHE90-.LEHB90
	.uleb128 .L1272-.LFB6664
	.uleb128 0
	.uleb128 .LEHB91-.LFB6664
	.uleb128 .LEHE91-.LEHB91
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB92-.LFB6664
	.uleb128 .LEHE92-.LEHB92
	.uleb128 .L1276-.LFB6664
	.uleb128 0
	.uleb128 .LEHB93-.LFB6664
	.uleb128 .LEHE93-.LEHB93
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB94-.LFB6664
	.uleb128 .LEHE94-.LEHB94
	.uleb128 .L1276-.LFB6664
	.uleb128 0
	.uleb128 .LEHB95-.LFB6664
	.uleb128 .LEHE95-.LEHB95
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB96-.LFB6664
	.uleb128 .LEHE96-.LEHB96
	.uleb128 .L1276-.LFB6664
	.uleb128 0
	.uleb128 .LEHB97-.LFB6664
	.uleb128 .LEHE97-.LEHB97
	.uleb128 0
	.uleb128 0
.LLSDACSE6664:
	.section	.text._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"axG",%progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.fnend
	.size	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE, .-_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.section	.rodata.str1.4
	.align	2
.LC14:
	.ascii	"lasm_folders\000"
	.align	2
.LC15:
	.ascii	"a/b/../c/d\000"
	.align	2
.LC16:
	.ascii	"\012\000"
	.align	2
.LC17:
	.ascii	"x/../y\000"
	.align	2
.LC18:
	.ascii	"one.txt\000"
	.align	2
.LC19:
	.ascii	"hello\000"
	.align	2
.LC20:
	.ascii	"a/two.txt\000"
	.align	2
.LC21:
	.ascii	"twotwo\000"
	.align	2
.LC22:
	.ascii	"a/c/three\000"
	.align	2
.LC23:
	.ascii	"\000"
	.align	2
.LC24:
	.ascii	"link\000"
	.align	2
.LC25:
	.ascii	"a\000"
	.align	2
.LC26:
	.ascii	"way\000"
	.align	2
.LC27:
	.ascii	"nowhere\000"
	.align	2
.LC28:
	.ascii	"broken\000"
	.align	2
.LC29:
	.ascii	"a/same\000"
	.align	2
.LC30:
	.ascii	".\000"
	.align	2
.LC31:
	.ascii	"-- following\000"
	.align	2
.LC32:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC33:
	.ascii	"way/two.txt\000"
	.align	2
.LC34:
	.ascii	"a/c/d\000"
	.align	2
.LC35:
	.ascii	"%ju %ju %d %d %d\012\000"
	.align	2
.LC36:
	.ascii	"way/.\000"
	.align	2
.LC37:
	.ascii	"none\000"
	.align	2
.LC38:
	.ascii	"way/c/../same\000"
	.align	2
.LC39:
	.ascii	"way/c/../new/./x\000"
	.align	2
.LC40:
	.ascii	"a/c\000"
	.align	2
.LC41:
	.ascii	"size of a folder\000"
	.align	2
.LC42:
	.ascii	"size of nothing\000"
	.align	2
.LC43:
	.ascii	"one.txt/x\000"
	.align	2
.LC44:
	.ascii	"folder in a file\000"
	.align	2
.LC45:
	.ascii	"remove full\000"
	.align	2
.LC46:
	.ascii	"open nothing\000"
	.align	2
.LC47:
	.ascii	"read no link\000"
	.align	2
.LC48:
	.ascii	"other\000"
	.align	2
.LC49:
	.ascii	"nothing thrown\000"
	.align	2
.LC50:
	.ascii	"%s | %s | %s | %d\012\000"
	.align	2
.LC51:
	.ascii	"no/where\000"
	.align	2
.LC52:
	.ascii	"copy.txt\000"
	.align	2
.LC53:
	.ascii	"flat\000"
	.align	2
.LC54:
	.ascii	"deep\000"
	.align	2
.LC55:
	.ascii	"deep/link\000"
	.align	2
.LC56:
	.ascii	"deep/c\000"
	.align	2
.LC57:
	.ascii	"-- flat\000"
	.align	2
.LC58:
	.ascii	"-- deep\000"
	.align	2
.LC59:
	.ascii	"flat/moved\000"
	.align	2
.LC60:
	.ascii	"flat/same\000"
	.align	2
.LC61:
	.ascii	"%zu %s %s\012\000"
	.align	2
.LC62:
	.ascii	"%o\012\000"
	.align	2
.LC63:
	.ascii	"b\000"
	.align	2
.LC64:
	.ascii	"/\000"
	.align	2
.LC65:
	.ascii	"a//b/../c.tar.gz\000"
	.align	2
.LC66:
	.ascii	"/x/y\000"
	.align	2
.LC67:
	.ascii	"/x/z/w\000"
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
.LFB6071:
	@ args = 0, pretend = 0, frame = 496
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, .L1766
	vpush.64	{d8}
	.vsave {d8}
	.pad #524
	sub	sp, sp, #524
	add	r4, sp, #392
.LPIC38:
	add	r3, pc
	mov	r0, r4
	add	r5, sp, #432
	str	r3, [sp, #68]
.LEHB98:
	bl	_ZNSt10filesystem19temp_directory_pathB5cxx11Ev(PLT)
.LEHE98:
	ldr	r3, .L1766+4
	movs	r2, #12
	add	r10, sp, #448
	str	r2, [sp, #428]
.LPIC37:
	add	r3, pc
	movs	r2, #0
	strb	r2, [sp, #444]
	str	r5, [sp, #424]
	ldm	r3, {r0, r1, r2}
	stm	r5, {r0, r1, r2}
	mov	r0, r10
.LEHB99:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE99:
	add	r5, sp, #424
	mov	r0, r5
.LEHB100:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE100:
	add	r3, sp, #132
	mov	r2, r5
	mov	r1, r4
	mov	r0, r3
	mov	r8, r3
	str	r3, [sp, #96]
.LEHB101:
	bl	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_(PLT)
.LEHE101:
	mov	r0, r10
	add	r7, sp, #124
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	add	r9, sp, #416
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	movs	r3, #0
	str	r3, [r7]
	bl	_ZNSt3_V215system_categoryEv(PLT)
	str	r0, [r7, #4]
	mov	r0, r8
.LEHB102:
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE(PLT)
	mov	r0, r8
	bl	_ZNSt10filesystem6existsERKNS_7__cxx114pathE(PLT)
	ldr	r3, .L1766+8
	mov	r1, r0
	ldr	r2, [sp, #68]
	ldr	r2, [r2, r3]
	str	r2, [sp, #40]
	mov	r0, r2
	mov	fp, r2
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	mov	r6, r0
	mov	r0, r8
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	mov	r6, r0
	mov	r0, r8
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+12
	mov	r6, r0
	movs	r2, #2
	mov	r0, r4
.LPIC39:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA11_cS1_EERKT_NS1_6formatE(PLT)
.LEHE102:
	mov	r2, r4
	mov	r1, r8
	mov	r0, r5
.LEHB103:
	bl	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_(PLT)
.LEHE103:
	mov	r0, r5
.LEHB104:
	bl	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+16
.LPIC40:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE104:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r8
.LEHB105:
	bl	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE(PLT)
	add	r8, sp, #360
	mov	r0, r8
	bl	_ZNSt10filesystem12current_pathB5cxx11Ev(PLT)
.LEHE105:
	mov	r1, r8
	mov	r0, fp
	str	fp, [sp, #40]
.LEHB106:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1766+20
	mov	r6, r0
	movs	r2, #2
	mov	r0, r4
.LPIC41:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE106:
	mov	r1, r4
	mov	r0, r5
.LEHB107:
	bl	_ZNSt10filesystem8absoluteERKNS_7__cxx114pathE(PLT)
.LEHE107:
	mov	r1, r5
	mov	r0, r6
.LEHB108:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1766+24
.LPIC42:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE108:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r3, sp, #384
	mov	r0, r3
	str	r3, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+28
	movs	r2, #2
	mov	r0, r5
.LPIC43:
	add	r1, pc
.LEHB109:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE109:
	ldr	r1, .L1766+32
	mov	r2, r8
	mov	r0, r4
.LPIC44:
	add	r1, pc
.LEHB110:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE110:
	mov	r1, r4
	mov	r0, r5
.LEHB111:
	bl	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE(PLT)
.LEHE111:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+36
	movs	r2, #2
	mov	r0, r5
.LPIC45:
	add	r1, pc
.LEHB112:
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE112:
	ldr	r1, .L1766+40
	mov	r2, r8
	mov	r0, r4
.LPIC46:
	add	r1, pc
.LEHB113:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE113:
	mov	r1, r4
	mov	r0, r5
.LEHB114:
	bl	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE(PLT)
.LEHE114:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+44
	movs	r2, #2
	mov	r0, r5
.LPIC47:
	add	r1, pc
.LEHB115:
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE115:
	ldr	r1, .L1766+48
	mov	r2, r8
	mov	r0, r4
.LPIC48:
	add	r1, pc
.LEHB116:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE116:
	mov	r1, r4
	mov	r0, r5
.LEHB117:
	bl	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE(PLT)
.LEHE117:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+52
	movs	r2, #2
	mov	r0, r4
.LPIC49:
	add	r1, pc
.LEHB118:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE118:
	ldr	r1, .L1766+56
	movs	r2, #2
	mov	r0, r5
.LPIC50:
	add	r1, pc
.LEHB119:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE119:
	mov	r1, r5
	mov	r0, r4
.LEHB120:
	bl	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_(PLT)
.LEHE120:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+60
	movs	r2, #2
	mov	r0, r4
.LPIC51:
	add	r1, pc
.LEHB121:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE121:
	ldr	r1, .L1766+64
	movs	r2, #2
	mov	r0, r5
.LPIC52:
	add	r1, pc
.LEHB122:
	bl	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE(PLT)
.LEHE122:
	mov	r1, r5
	mov	r0, r4
.LEHB123:
	bl	_ZNSt10filesystem24create_directory_symlinkERKNS_7__cxx114pathES3_(PLT)
.LEHE123:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+68
	movs	r2, #2
	mov	r0, r4
.LPIC53:
	add	r1, pc
.LEHB124:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE124:
	ldr	r1, .L1766+72
	movs	r2, #2
	mov	r0, r5
.LPIC54:
	add	r1, pc
.LEHB125:
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE125:
	mov	r1, r5
	mov	r0, r4
.LEHB126:
	bl	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_(PLT)
.LEHE126:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+76
	movs	r2, #2
	mov	r0, r4
.LPIC55:
	add	r1, pc
.LEHB127:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE127:
	ldr	r1, .L1766+80
	movs	r2, #2
	mov	r0, r5
.LPIC56:
	add	r1, pc
.LEHB128:
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE128:
	mov	r1, r5
	mov	r0, r4
.LEHB129:
	bl	_ZNSt10filesystem16create_hard_linkERKNS_7__cxx114pathES3_(PLT)
.LEHE129:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+84
	movs	r2, #2
	mov	r0, r5
.LPIC57:
	add	r1, pc
.LEHB130:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE130:
	movs	r1, #0
	mov	r0, r5
.LEHB131:
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE(PLT)
.LEHE131:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+88
.LPIC58:
	add	r0, pc
.LEHB132:
	bl	puts(PLT)
	ldr	r1, .L1766+92
	movs	r2, #2
	mov	r0, r5
.LPIC59:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE132:
	movs	r1, #1
	mov	r0, r5
.LEHB133:
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE(PLT)
.LEHE133:
	mov	r0, r10
	add	fp, sp, #328
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+96
	movs	r2, #2
	mov	r0, fp
.LPIC60:
	add	r1, pc
.LEHB134:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE134:
	add	r1, sp, #216
	str	r1, [sp, #48]
	mov	r6, r1
	mov	r1, fp
	mov	r0, r6
.LEHB135:
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE(PLT)
	ldr	r1, .L1766+100
	movs	r2, #2
	ldrsb	ip, [r6]
	mov	r0, r8
.LPIC61:
	add	r1, pc
	str	r6, [sp, #48]
	str	ip, [sp, #36]
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE135:
	add	r1, sp, #244
	str	r1, [sp, #52]
	mov	r6, r1
	mov	r1, r8
	mov	r0, r6
.LEHB136:
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE(PLT)
	ldr	r1, .L1766+104
	movs	r2, #2
	ldrsb	ip, [r6]
	mov	r0, r4
.LPIC62:
	add	r1, pc
	str	r6, [sp, #52]
	str	ip, [sp, #56]
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE136:
	add	r1, sp, #272
	mov	r6, r1
	mov	r1, r4
	mov	r0, r6
	str	r6, [sp, #44]
.LEHB137:
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE(PLT)
	ldr	r1, .L1766+108
	movs	r2, #2
	mov	r0, r5
	ldrsb	r6, [sp, #272]
.LPIC63:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE137:
	add	r1, sp, #300
	mov	r2, r1
	mov	r1, r5
	mov	r0, r2
	str	r2, [sp, #28]
.LEHB138:
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE(PLT)
	ldrsb	r1, [sp, #300]
	movs	r0, #2
	str	r1, [sp, #4]
	ldr	r1, .L1766+112
	ldr	r3, [sp, #56]
	ldr	r2, [sp, #36]
.LPIC64:
	add	r1, pc
	str	r6, [sp]
	bl	__printf_chk(PLT)
.LEHE138:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r1, sp, #352
	mov	r0, r1
	str	r1, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+116
	ldr	r6, [sp, #28]
	movs	r2, #2
.LPIC65:
	add	r1, pc
	mov	r0, r6
.LEHB139:
	bl	_ZNSt10filesystem7__cxx114pathC1IA12_cS1_EERKT_NS1_6formatE(PLT)
.LEHE139:
	mov	r0, r6
	str	r6, [sp, #28]
.LEHB140:
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE(PLT)
	str	r1, [sp, #72]
	movs	r2, #2
	ldr	r1, .L1766+120
	str	r0, [sp, #64]
	mov	r0, fp
.LPIC66:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE140:
	mov	r0, fp
.LEHB141:
	bl	_ZNSt10filesystem15hard_link_countERKNS_7__cxx114pathE(PLT)
	mov	r6, r1
	ldr	r1, .L1766+124
	str	r0, [sp, #76]
	movs	r2, #2
.LPIC67:
	add	r1, pc
	mov	r0, r8
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE141:
	mov	r0, r8
.LEHB142:
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE(PLT)
	ldr	r1, .L1766+128
	movs	r2, #2
	str	r0, [sp, #36]
	mov	r0, r4
.LPIC68:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE(PLT)
.LEHE142:
	mov	r0, r4
.LEHB143:
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE(PLT)
	ldr	r1, .L1766+132
	movs	r2, #2
	str	r0, [sp, #60]
	mov	r0, r5
.LPIC69:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE143:
	mov	r0, r5
.LEHB144:
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE(PLT)
	ldr	r2, [sp, #60]
	strd	r2, r0, [sp, #12]
	movs	r0, #2
	ldr	r2, [sp, #36]
	ldr	r1, .L1766+136
	str	r2, [sp, #8]
	ldr	r2, [sp, #76]
.LPIC70:
	add	r1, pc
	strd	r2, r6, [sp]
	ldr	r3, [sp, #72]
	ldr	r2, [sp, #64]
	bl	__printf_chk(PLT)
.LEHE144:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r2, sp, #324
	mov	r0, r2
	str	r2, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+140
	ldr	r6, [sp, #48]
	movs	r2, #2
.LPIC71:
	add	r1, pc
	mov	r0, r6
.LEHB145:
	bl	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE(PLT)
.LEHE145:
	mov	r1, r6
	str	r6, [sp, #48]
	ldr	r6, [sp, #52]
	mov	r0, r6
.LEHB146:
	bl	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathE(PLT)
.LEHE146:
	ldr	r0, [sp, #40]
	mov	r1, r6
	str	r6, [sp, #52]
.LEHB147:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1766+144
	mov	r6, r0
	movs	r2, #2
	ldr	r0, [sp, #44]
.LPIC72:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE147:
	ldr	r1, .L1766+148
	movs	r2, #2
	ldr	r0, [sp, #28]
.LPIC73:
	add	r1, pc
.LEHB148:
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE148:
	ldr	r1, [sp, #28]
	ldr	r0, [sp, #44]
.LEHB149:
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+152
	mov	r6, r0
	movs	r2, #2
	mov	r0, fp
.LPIC74:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE149:
	ldr	r1, .L1766+156
	movs	r2, #2
	mov	r0, r8
.LPIC75:
	add	r1, pc
.LEHB150:
	bl	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE(PLT)
.LEHE150:
	mov	r1, r8
	mov	r0, fp
.LEHB151:
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+160
	mov	r6, r0
	movs	r2, #2
	mov	r0, r4
.LPIC76:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE151:
	ldr	r1, .L1766+164
	movs	r2, #2
	mov	r0, r5
.LPIC77:
	add	r1, pc
.LEHB152:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE152:
	mov	r1, r5
	mov	r2, r7
	mov	r0, r4
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_RSt10error_code(PLT)
	mov	r1, r0
	mov	r0, r6
.LEHB153:
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, [r7]
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L1766+168
.LPIC78:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE153:
	mov	r0, r10
	add	r6, sp, #160
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r3, sp, #296
	mov	r0, r3
	str	r3, [sp, #92]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r3, sp, #268
	mov	r0, r3
	str	r3, [sp, #88]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #52]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r3, sp, #240
	mov	r0, r3
	str	r3, [sp, #72]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #48]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r3, .L1766+172
	add	r2, sp, #168
	str	r2, [r6]
.LPIC79:
	add	r3, pc
	mov	lr, r2
	add	r2, sp, #184
	str	r2, [sp, #64]
	movs	r2, #13
	str	r2, [r6, #4]
	ldm	r3, {r0, r1, r2, r3}
	stmia	lr!, {r0, r1, r2}
	ldr	r0, [sp, #64]
	mov	ip, #0
	strb	r3, [lr]
	strb	ip, [r6, #21]
.LEHB154:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE154:
	mov	r0, r6
.LEHB155:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE155:
	add	r3, sp, #188
	mov	r1, r6
	mov	r0, r3
	str	r3, [sp, #36]
.LEHB156:
	bl	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE(PLT)
.LEHE156:
	ldrd	r1, r0, [sp, #36]
.LEHB157:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1766+176
	movs	r2, #2
	str	r0, [sp, #76]
.LPIC80:
	add	r1, pc
	ldr	r0, [sp, #48]
	bl	_ZNSt10filesystem7__cxx114pathC1IA17_cS1_EERKT_NS1_6formatE(PLT)
.LEHE157:
	ldrd	r1, r0, [sp, #48]
.LEHB158:
	bl	_ZNSt10filesystem16weakly_canonicalERKNS_7__cxx114pathE(PLT)
.LEHE158:
	ldr	r1, [sp, #52]
	ldr	r0, [sp, #76]
.LEHB159:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1766+180
	movs	r2, #2
	str	r0, [sp, #76]
.LPIC81:
	add	r1, pc
	ldr	r0, [sp, #44]
	bl	_ZNSt10filesystem7__cxx114pathC1IA12_cS1_EERKT_NS1_6formatE(PLT)
.LEHE159:
	ldr	r1, .L1766+184
	movs	r2, #2
	ldr	r0, [sp, #28]
.LPIC82:
	add	r1, pc
.LEHB160:
	bl	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE(PLT)
.LEHE160:
	ldr	r2, [sp, #28]
	mov	r0, fp
	ldr	r1, [sp, #44]
.LEHB161:
	bl	_ZNSt10filesystem8relativeERKNS_7__cxx114pathES3_(PLT)
.LEHE161:
	ldr	r0, [sp, #76]
	mov	r1, fp
.LEHB162:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1766+188
	movs	r2, #2
	str	r0, [sp, #76]
	mov	r0, r8
.LPIC83:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE162:
	ldr	r1, .L1766+192
	movs	r2, #2
	mov	r0, r4
.LPIC84:
	add	r1, pc
.LEHB163:
	bl	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE(PLT)
.LEHE163:
	mov	r2, r4
	mov	r1, r8
	mov	r0, r5
.LEHB164:
	bl	_ZNSt10filesystem9proximateERKNS_7__cxx114pathES3_(PLT)
.LEHE164:
	ldr	r0, [sp, #76]
	mov	r1, r5
.LEHB165:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1766+196
.LPIC85:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE165:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #92]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #88]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #52]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #72]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #48]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r0, sp, #212
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #36]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #64]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+200
	movs	r2, #2
	mov	r0, r5
.LPIC86:
	add	r1, pc
.LEHB166:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE166:
	mov	r1, r7
	mov	r0, r5
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code(PLT)
	ldr	r0, .L1766+204
	ldrd	r1, r2, [r7]
.LPIC87:
	add	r0, pc
.LEHB167:
	bl	_ZL4toldPKcRKSt10error_code.isra.0(PLT)
.LEHE167:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+208
	movs	r2, #2
	mov	r0, r5
.LPIC88:
	add	r1, pc
.LEHB168:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE168:
	mov	r1, r7
	mov	r0, r5
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code(PLT)
	ldr	r0, .L1766+212
	ldrd	r1, r2, [r7]
.LPIC89:
	add	r0, pc
.LEHB169:
	bl	_ZL4toldPKcRKSt10error_code.isra.0(PLT)
.LEHE169:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+216
	movs	r2, #2
	mov	r0, r5
.LPIC90:
	add	r1, pc
.LEHB170:
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE170:
	mov	r1, r7
	mov	r0, r5
.LEHB171:
	bl	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathERSt10error_code(PLT)
	ldr	r0, .L1766+220
	ldrd	r1, r2, [r7]
.LPIC91:
	add	r0, pc
	bl	_ZL4toldPKcRKSt10error_code.isra.0(PLT)
.LEHE171:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+224
	movs	r2, #2
	mov	r0, r5
.LPIC92:
	add	r1, pc
.LEHB172:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE172:
	mov	r1, r7
	mov	r0, r5
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code(PLT)
	ldr	r0, .L1766+228
	ldrd	r1, r2, [r7]
.LPIC93:
	add	r0, pc
.LEHB173:
	bl	_ZL4toldPKcRKSt10error_code.isra.0(PLT)
.LEHE173:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+232
	movs	r2, #2
	mov	r0, r4
.LPIC94:
	add	r1, pc
.LEHB174:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE174:
	mov	r1, r7
	mov	r0, r4
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code(PLT)
	mov	r1, r0
	ldr	r0, [sp, #40]
.LEHB175:
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+236
	mov	r6, r0
	movs	r2, #2
	mov	r0, r5
.LPIC95:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE175:
	mov	r0, r5
.LEHB176:
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathE(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+240
.LPIC96:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE176:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+244
	movs	r2, #2
	mov	r0, r5
.LPIC97:
	add	r1, pc
.LEHB177:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE177:
	mov	r3, r7
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
.LEHB178:
	bl	_ZNSt10filesystem7__cxx1118directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code(PLT)
.LEHE178:
	ldr	r0, .L1766+248
	ldrd	r1, r2, [r7]
.LPIC98:
	add	r0, pc
.LEHB179:
	bl	_ZL4toldPKcRKSt10error_code.isra.0(PLT)
.LEHE179:
	ldr	r0, [sp, #396]
	cbz	r0, .L1312
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv(PLT)
.L1312:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+252
	movs	r2, #2
	mov	r0, r4
.LPIC99:
	add	r1, pc
.LEHB180:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE180:
	mov	r2, r7
	mov	r1, r4
	mov	r0, r5
.LEHB181:
	bl	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathERSt10error_code(PLT)
.LEHE181:
	ldr	r0, .L1766+256
	ldrd	r1, r2, [r7]
.LPIC100:
	add	r0, pc
.LEHB182:
	bl	_ZL4toldPKcRKSt10error_code.isra.0(PLT)
.LEHE182:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+260
	movs	r2, #2
	mov	r0, r4
.LPIC101:
	add	r1, pc
.LEHB183:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE183:
	ldr	r1, .L1766+264
	movs	r2, #2
	mov	r0, r5
.LPIC102:
	add	r1, pc
.LEHB184:
	bl	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE(PLT)
.LEHE184:
	mov	r1, r5
	mov	r0, r4
.LEHB185:
	bl	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_(PLT)
.LEHE185:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+268
.LPIC103:
	add	r0, pc
.LEHB186:
	bl	puts(PLT)
.LEHE186:
.L1313:
	ldr	r1, .L1766+272
	movs	r2, #2
	mov	r0, r4
.LPIC104:
	add	r1, pc
.LEHB187:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE187:
	ldr	r1, .L1766+276
	movs	r2, #2
	mov	r0, r5
.LPIC106:
	add	r1, pc
.LEHB188:
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE188:
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
.LEHB189:
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
.LEHE189:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+280
.LPIC107:
	add	r0, pc
.LEHB190:
	bl	puts(PLT)
.LEHE190:
.L1320:
	ldr	r1, .L1766+284
	movs	r2, #2
	mov	r0, r5
.LPIC108:
	add	r1, pc
.LEHB191:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE191:
	mov	r0, r5
.LEHB192:
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE(PLT)
.LEHE192:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+288
.LPIC110:
	add	r0, pc
.LEHB193:
	bl	puts(PLT)
.LEHE193:
.L1327:
	ldr	r1, .L1766+292
	movs	r2, #2
	mov	r0, r5
.LPIC111:
	add	r1, pc
.LEHB194:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE194:
	movs	r3, #0
	mov	r1, r5
	mov	r2, r3
	mov	r0, r4
.LEHB195:
	bl	_ZNSt10filesystem7__cxx1118directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code(PLT)
.LEHE195:
	ldr	r0, [sp, #396]
	cbz	r0, .L1333
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv(PLT)
.L1333:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+296
.LPIC113:
	add	r0, pc
.LEHB196:
	bl	puts(PLT)
.LEHE196:
.L1334:
	ldr	r1, .L1766+300
	movs	r2, #2
	mov	r0, r5
.LPIC114:
	add	r1, pc
.LEHB197:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE197:
	mov	r1, r5
	mov	r0, r4
.LEHB198:
	bl	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE(PLT)
.LEHE198:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+304
.LPIC116:
	add	r0, pc
.LEHB199:
	bl	puts(PLT)
.LEHE199:
.L1340:
	ldr	r1, .L1766+308
	movs	r2, #2
	mov	r0, r4
.LPIC117:
	add	r1, pc
.LEHB200:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE200:
	ldr	r1, .L1766+312
	movs	r2, #2
	mov	r0, r5
.LPIC119:
	add	r1, pc
.LEHB201:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE201:
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
.LEHB202:
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
.LEHE202:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+316
.LPIC120:
	add	r0, pc
.LEHB203:
	bl	puts(PLT)
.LEHE203:
.L1346:
	ldr	r1, .L1766+320
	movs	r2, #2
	ldr	r0, [sp, #28]
.LPIC121:
	add	r1, pc
.LEHB204:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE204:
	ldr	r1, .L1766+324
	movs	r2, #2
	mov	r0, fp
.LPIC123:
	add	r1, pc
.LEHB205:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE205:
	ldr	r7, [sp, #28]
	movs	r2, #0
	mov	r1, fp
	mov	r0, r7
.LEHB206:
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
	mov	r1, r0
	ldr	r0, [sp, #40]
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+328
	mov	r6, r0
	movs	r2, #2
	mov	r0, r8
.LPIC124:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE206:
	ldr	r1, .L1766+332
	movs	r2, #2
	mov	r0, r4
.LPIC125:
	add	r1, pc
.LEHB207:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE207:
	movs	r2, #1
	mov	r1, r4
	mov	r0, r8
.LEHB208:
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+336
	mov	r6, r0
	movs	r2, #2
	mov	r0, r5
.LPIC126:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE208:
	ldr	r0, [sp, #44]
	mov	r1, r5
.LEHB209:
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE(PLT)
.LEHE209:
	ldrd	r1, r2, [sp, #272]
	mov	r0, r6
.LEHB210:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.LEHE210:
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+340
	movs	r2, #2
	mov	r0, r8
.LPIC127:
	add	r1, pc
.LEHB211:
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE211:
	ldr	r1, .L1766+344
	movs	r2, #2
	mov	r0, r4
.LPIC128:
	add	r1, pc
.LEHB212:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE212:
	movs	r2, #2
	mov	r1, r4
	mov	r0, r8
.LEHB213:
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
	mov	r1, r0
	ldr	r0, [sp, #40]
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1766+348
	mov	r6, r0
	movs	r2, #2
	mov	r0, r5
.LPIC129:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE213:
	mov	r1, r5
	mov	r0, fp
.LEHB214:
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE(PLT)
.LEHE214:
	ldrd	r1, r2, [sp, #328]
	mov	r0, r6
.LEHB215:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r1, .L1766+352
.LPIC130:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE215:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+356
	movs	r2, #2
	mov	r0, r4
.LPIC131:
	add	r1, pc
.LEHB216:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE216:
	ldr	r1, .L1766+360
	movs	r2, #2
	mov	r0, r5
.LPIC132:
	add	r1, pc
.LEHB217:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE217:
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
.LEHB218:
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
.LEHE218:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+364
	movs	r2, #2
	mov	r0, r4
.LPIC133:
	add	r1, pc
.LEHB219:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE219:
	ldr	r1, .L1766+368
	movs	r2, #2
	mov	r0, r5
.LPIC134:
	add	r1, pc
.LEHB220:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE220:
	movs	r2, #8
	mov	r1, r5
	mov	r0, r4
.LEHB221:
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
.LEHE221:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+372
	movs	r2, #2
	mov	r0, r4
.LPIC135:
	add	r1, pc
.LEHB222:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE222:
	ldr	r1, .L1766+376
	movs	r2, #2
	mov	r0, r5
.LPIC136:
	add	r1, pc
.LEHB223:
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE223:
	movs	r2, #16
	mov	r1, r5
	mov	r0, r4
.LEHB224:
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
.LEHE224:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+380
	movs	r2, #2
	mov	r0, r4
.LPIC137:
	add	r1, pc
.LEHB225:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE225:
	ldr	r1, .L1766+384
	movs	r2, #2
	mov	r0, r5
.LPIC138:
	add	r1, pc
.LEHB226:
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE226:
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
.LEHB227:
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
.LEHE227:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+388
.LPIC139:
	add	r0, pc
.LEHB228:
	bl	puts(PLT)
	ldr	r1, .L1766+392
	movs	r2, #2
	mov	r0, r5
.LPIC140:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE228:
	movs	r1, #0
	mov	r0, r5
.LEHB229:
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE(PLT)
.LEHE229:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, .L1766+396
.LPIC141:
	add	r0, pc
.LEHB230:
	bl	puts(PLT)
	ldr	r1, .L1766+400
	movs	r2, #2
	mov	r0, r5
.LPIC142:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE230:
	movs	r1, #0
	mov	r0, r5
.LEHB231:
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE(PLT)
.LEHE231:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+404
	movs	r2, #2
	mov	r0, r4
.LPIC143:
	add	r1, pc
.LEHB232:
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE232:
	ldr	r1, .L1766+408
	movs	r2, #2
	mov	r0, r5
.LPIC144:
	add	r1, pc
.LEHB233:
	bl	_ZNSt10filesystem7__cxx114pathC1IA11_cS1_EERKT_NS1_6formatE(PLT)
.LEHE233:
	mov	r1, r5
	mov	r0, r4
.LEHB234:
	bl	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_(PLT)
.LEHE234:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+412
	movs	r2, #2
	mov	r0, r5
.LPIC145:
	add	r1, pc
.LEHB235:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE235:
	mov	r0, r5
	movs	r2, #9
	movs	r3, #0
.LEHB236:
	bl	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEy(PLT)
.LEHE236:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+416
	movs	r2, #2
	mov	r0, r5
.LPIC146:
	add	r1, pc
.LEHB237:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE237:
	mov	r0, r5
	movs	r2, #2
	movs	r3, #0
.LEHB238:
	bl	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEy(PLT)
.LEHE238:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+420
	movs	r2, #2
	mov	r0, r8
.LPIC147:
	add	r1, pc
.LEHB239:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE239:
	ldr	r0, [sp, #44]
	mov	r1, r8
.LEHB240:
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE(PLT)
.LEHE240:
	ldr	r1, .L1766+424
	movs	r2, #2
	mov	r0, r4
	ldr	r6, [sp, #276]
.LPIC148:
	add	r1, pc
.LEHB241:
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE241:
	mov	r1, r4
	mov	r0, r7
	str	r7, [sp, #28]
.LEHB242:
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE(PLT)
.LEHE242:
	ldr	r1, .L1766+428
	movs	r2, #2
	mov	r0, r5
	ldr	r7, [sp, #300]
.LPIC149:
	add	r1, pc
.LEHB243:
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE243:
	mov	r1, r5
	mov	r0, fp
.LEHB244:
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE(PLT)
.LEHE244:
	ldr	r1, [sp, #328]
	mov	r3, r7
	str	r1, [sp]
	mov	r2, r6
	ldr	r1, .L1766+432
	movs	r0, #2
.LPIC150:
	add	r1, pc
.LEHB245:
	bl	__printf_chk(PLT)
.LEHE245:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+436
	movs	r2, #2
	mov	r0, r5
.LPIC151:
	add	r1, pc
.LEHB246:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE246:
	movs	r2, #1
	mov	r1, #384
	mov	r0, r5
.LEHB247:
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE(PLT)
.LEHE247:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+440
	movs	r2, #2
	mov	r0, r5
.LPIC152:
	add	r1, pc
.LEHB248:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE248:
	movs	r2, #2
	movs	r1, #33
	mov	r0, r5
.LEHB249:
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE(PLT)
.LEHE249:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+444
	movs	r2, #2
	mov	r0, r5
.LPIC153:
	add	r1, pc
.LEHB250:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE250:
	movs	r2, #4
	movs	r1, #128
	mov	r0, r5
.LEHB251:
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE(PLT)
.LEHE251:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+448
	movs	r2, #2
	mov	r0, r5
.LPIC154:
	add	r1, pc
.LEHB252:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE252:
	mov	r1, r5
	mov	r0, r4
.LEHB253:
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE(PLT)
	ldr	r1, .L1766+452
	movs	r0, #2
	ldr	r2, [sp, #396]
.LPIC155:
	add	r1, pc
	bl	__printf_chk(PLT)
.LEHE253:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1766+456
	movs	r2, #2
	mov	r0, r5
.LPIC156:
	add	r1, pc
.LEHB254:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE254:
	movs	r2, #1
	mov	r1, #448
	mov	r0, r5
	b	.L1767
.L1768:
	.align	2
.L1766:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC38+4)
	.word	.LC14-(.LPIC37+4)
	.word	_ZSt4cout(GOT)
	.word	.LC15-(.LPIC39+4)
	.word	.LC16-(.LPIC40+4)
	.word	.LC17-(.LPIC41+4)
	.word	.LC16-(.LPIC42+4)
	.word	.LC18-(.LPIC43+4)
	.word	.LC19-(.LPIC44+4)
	.word	.LC20-(.LPIC45+4)
	.word	.LC21-(.LPIC46+4)
	.word	.LC22-(.LPIC47+4)
	.word	.LC23-(.LPIC48+4)
	.word	.LC18-(.LPIC49+4)
	.word	.LC24-(.LPIC50+4)
	.word	.LC25-(.LPIC51+4)
	.word	.LC26-(.LPIC52+4)
	.word	.LC27-(.LPIC53+4)
	.word	.LC28-(.LPIC54+4)
	.word	.LC18-(.LPIC55+4)
	.word	.LC29-(.LPIC56+4)
	.word	.LC30-(.LPIC57+4)
	.word	.LC31-(.LPIC58+4)
	.word	.LC30-(.LPIC59+4)
	.word	.LC24-(.LPIC60+4)
	.word	.LC24-(.LPIC61+4)
	.word	.LC28-(.LPIC62+4)
	.word	.LC25-(.LPIC63+4)
	.word	.LC32-(.LPIC64+4)
	.word	.LC33-(.LPIC65+4)
	.word	.LC18-(.LPIC66+4)
	.word	.LC22-(.LPIC67+4)
	.word	.LC34-(.LPIC68+4)
	.word	.LC25-(.LPIC69+4)
	.word	.LC35-(.LPIC70+4)
	.word	.LC26-(.LPIC71+4)
	.word	.LC24-(.LPIC72+4)
	.word	.LC29-(.LPIC73+4)
	.word	.LC25-(.LPIC74+4)
	.word	.LC36-(.LPIC75+4)
	.word	.LC25-(.LPIC76+4)
	.word	.LC37-(.LPIC77+4)
	.word	.LC16-(.LPIC78+4)
	.word	.LC38-(.LPIC79+4)
	.word	.LC39-(.LPIC80+4)
	.word	.LC33-(.LPIC81+4)
	.word	.LC40-(.LPIC82+4)
	.word	.LC25-(.LPIC83+4)
	.word	.LC34-(.LPIC84+4)
	.word	.LC16-(.LPIC85+4)
	.word	.LC25-(.LPIC86+4)
	.word	.LC41-(.LPIC87+4)
	.word	.LC37-(.LPIC88+4)
	.word	.LC42-(.LPIC89+4)
	.word	.LC43-(.LPIC90+4)
	.word	.LC44-(.LPIC91+4)
	.word	.LC25-(.LPIC92+4)
	.word	.LC45-(.LPIC93+4)
	.word	.LC37-(.LPIC94+4)
	.word	.LC28-(.LPIC95+4)
	.word	.LC16-(.LPIC96+4)
	.word	.LC37-(.LPIC97+4)
	.word	.LC46-(.LPIC98+4)
	.word	.LC25-(.LPIC99+4)
	.word	.LC47-(.LPIC100+4)
	.word	.LC37-(.LPIC101+4)
	.word	.LC48-(.LPIC102+4)
	.word	.LC49-(.LPIC103+4)
	.word	.LC18-(.LPIC104+4)
	.word	.LC20-(.LPIC106+4)
	.word	.LC49-(.LPIC107+4)
	.word	.LC51-(.LPIC108+4)
	.word	.LC49-(.LPIC110+4)
	.word	.LC18-(.LPIC111+4)
	.word	.LC49-(.LPIC113+4)
	.word	.LC37-(.LPIC114+4)
	.word	.LC49-(.LPIC116+4)
	.word	.LC25-(.LPIC117+4)
	.word	.LC18-(.LPIC119+4)
	.word	.LC49-(.LPIC120+4)
	.word	.LC18-(.LPIC121+4)
	.word	.LC52-(.LPIC123+4)
	.word	.LC20-(.LPIC124+4)
	.word	.LC52-(.LPIC125+4)
	.word	.LC52-(.LPIC126+4)
	.word	.LC20-(.LPIC127+4)
	.word	.LC52-(.LPIC128+4)
	.word	.LC52-(.LPIC129+4)
	.word	.LC16-(.LPIC130+4)
	.word	.LC25-(.LPIC131+4)
	.word	.LC53-(.LPIC132+4)
	.word	.LC25-(.LPIC133+4)
	.word	.LC54-(.LPIC134+4)
	.word	.LC24-(.LPIC135+4)
	.word	.LC55-(.LPIC136+4)
	.word	.LC18-(.LPIC137+4)
	.word	.LC56-(.LPIC138+4)
	.word	.LC57-(.LPIC139+4)
	.word	.LC53-(.LPIC140+4)
	.word	.LC58-(.LPIC141+4)
	.word	.LC54-(.LPIC142+4)
	.word	.LC56-(.LPIC143+4)
	.word	.LC59-(.LPIC144+4)
	.word	.LC52-(.LPIC145+4)
	.word	.LC18-(.LPIC146+4)
	.word	.LC52-(.LPIC147+4)
	.word	.LC29-(.LPIC148+4)
	.word	.LC60-(.LPIC149+4)
	.word	.LC61-(.LPIC150+4)
	.word	.LC52-(.LPIC151+4)
	.word	.LC52-(.LPIC152+4)
	.word	.LC52-(.LPIC153+4)
	.word	.LC52-(.LPIC154+4)
	.word	.LC62-(.LPIC155+4)
	.word	.LC52-(.LPIC156+4)
.L1767:
.LEHB255:
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE(PLT)
.LEHE255:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1769+24
	movs	r2, #2
	mov	r0, r5
.LPIC157:
	add	r1, pc
.LEHB256:
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE256:
	adr	r3, .L1769+8
	ldrd	r2, [r3]
	mov	r0, r5
.LEHB257:
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIxSt5ratioILx1ELx1000000000EEEEEE(PLT)
.LEHE257:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1769+28
	movs	r2, #2
	mov	r0, r4
.LPIC158:
	add	r1, pc
.LEHB258:
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE258:
	add	r6, sp, #112
	mov	r1, r4
	mov	r0, r6
.LEHB259:
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE(PLT)
	ldr	r1, [sp, #116]
	movw	r2, #27925
	movt	r2, 44929
	ldr	r0, [r6]
	movw	r3, #35948
	movt	r3, 48288
	cmp	r1, r3
	it	eq
	cmpeq	r0, r2
	ldr	r0, [sp, #40]
	ite	eq
	moveq	r1, #1
	movne	r1, #0
	add	r7, sp, #116
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1769+32
	movs	r2, #2
	str	r0, [sp, #64]
	mov	r0, r5
.LPIC159:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE259:
	mov	r1, r5
	mov	r0, r6
.LEHB260:
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE(PLT)
	ldr	r1, [r6]
	movw	r3, #27926
	movt	r3, 44929
	ldr	r2, [r7]
	cmp	r1, r3
	movw	r3, #35948
	movt	r3, 48288
	ldr	r0, [sp, #64]
	sbcs	r3, r2, r3
	ite	ge
	movge	r1, #1
	movlt	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	str	r0, [sp, #64]
	add	r0, sp, #104
	bl	_ZNSt6chrono3_V212system_clock3nowEv(PLT)
	add	r3, sp, #104
	ldr	r1, [r3]
	add	r3, sp, #108
	ldr	r0, [sp, #64]
	ldr	r2, [r3]
	movw	r3, #27926
	movt	r3, 28371
	cmp	r1, r3
	movw	r3, #47545
	movt	r3, 5623
	sbcs	r2, r2, r3
	ite	ge
	movge	r1, #1
	movlt	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1769+36
.LPIC160:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE260:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1769+40
	movs	r2, #2
	mov	r0, r5
.LPIC161:
	add	r1, pc
.LEHB261:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE261:
	adr	r3, .L1769+16
	ldrd	r2, [r3]
	mov	r0, r5
.LEHB262:
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIxSt5ratioILx1ELx1000000000EEEEEE(PLT)
.LEHE262:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1769+44
	ldr	r0, [sp, #28]
	movs	r2, #2
.LPIC162:
	add	r1, pc
.LEHB263:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE263:
	ldr	r1, [sp, #28]
	mov	r0, r6
.LEHB264:
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE(PLT)
	ldr	r1, [r7]
	movs	r2, #0
	movt	r2, 55655
	ldr	r0, [r6]
	movw	r3, #34124
	movt	r3, 40422
	cmp	r1, r3
	it	eq
	cmpeq	r0, r2
	ldr	r0, [sp, #40]
	ite	eq
	moveq	r1, #1
	movne	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1769+48
	mov	r6, r0
	movs	r2, #2
	mov	r0, fp
.LPIC163:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE264:
	ldr	r1, .L1769+52
	movs	r2, #2
	mov	r0, r8
.LPIC164:
	add	r1, pc
.LEHB265:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE265:
	movs	r2, #4
	mov	r1, r8
	mov	r0, fp
.LEHB266:
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1769+56
	mov	r6, r0
	movs	r2, #2
	mov	r0, r4
.LPIC165:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE(PLT)
.LEHE266:
	ldr	r1, .L1769+60
	movs	r2, #2
	mov	r0, r5
.LPIC166:
	add	r1, pc
.LEHB267:
	bl	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE(PLT)
.LEHE267:
	movs	r2, #4
	mov	r1, r5
	mov	r0, r4
.LEHB268:
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1769+64
.LPIC167:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE268:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1769+68
	movs	r2, #2
	mov	r0, r5
.LPIC168:
	add	r1, pc
.LEHB269:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE269:
	ldr	r6, [sp, #48]
	mov	r1, r5
	mov	r0, r6
.LEHB270:
	bl	_ZNSt10filesystem5spaceERKNS_7__cxx114pathE(PLT)
.LEHE270:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r3, r6
	ldr	r2, [r6]
	ldr	r6, [r6, #8]
	ldr	r1, [r3, #4]
	ldr	r7, [r3, #12]
	cmp	r2, r6
	str	r3, [sp, #48]
	sbcs	r3, r1, r7
	str	r1, [sp, #72]
	ldr	r0, [sp, #40]
	ite	cs
	movcs	r1, #1
	movcc	r1, #0
	str	r2, [sp, #64]
.LEHB271:
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r3, [sp, #48]
	ldr	r10, [r3, #16]
	cmp	r6, r10
	ldr	r6, [r3, #20]
	sbcs	r7, r7, r6
	ite	cs
	movcs	r1, #1
	movcc	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	orrs	r6, r10, r6
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	mov	r1, r5
	mov	r5, r0
	ldr	r0, .L1769+72
.LPIC169:
	add	r0, pc
	bl	statvfs64(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	_ZNSolsEi(PLT)
	ldrd	r5, r3, [sp, #428]
	ldr	r1, [sp, #436]
	umull	r3, r2, r3, r5
	mla	r2, r5, r1, r2
	ldr	r1, [sp, #64]
	ldr	r5, [sp, #72]
	cmp	r2, r5
	it	eq
	cmpeq	r3, r1
	ite	eq
	moveq	r1, #1
	movne	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, [sp, #492]
	bl	_ZNSo9_M_insertImEERSoT_(PLT)
	ldr	r1, .L1769+76
.LPIC170:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE271:
	ldr	r5, [sp, #36]
	movs	r3, #0
	ldr	r1, .L1769+80
	movs	r2, #2
	mov	r0, r4
.LPIC171:
	add	r1, pc
	strd	r3, r3, [r5]
	str	r3, [r5, #8]
.LEHB272:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE272:
	movs	r3, #0
	mov	r1, r4
	mov	r2, r3
	mov	r0, fp
.LEHB273:
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code(PLT)
.LEHE273:
	mov	r0, r9
	add	r5, sp, #400
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	vldr.64	d8, .L1769	@ int
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	movw	r3, #27750
	movt	r3, 29793
	str	r3, [sp, #48]
.L1353:
	ldr	r3, [sp, #332]
	ldr	r2, [sp, #328]
	str	r3, [sp, #364]
	str	r2, [sp, #360]
	cmp	r3, #0
	beq	.L1749
	ldr	r2, .L1769+84
	ldr	r1, [sp, #68]
	ldr	r2, [r1, r2]
	str	r2, [sp, #72]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L1403
	ldr	r2, [r3, #4]
	adds	r2, r2, #1
	str	r2, [r3, #4]
	vstr.64	d8, [sp, #392]	@ int
.L1404:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	mov	r0, fp
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv(PLT)
	mov	r1, r0
	mov	r0, r8
.LEHB274:
	bl	_ZNKSt10filesystem7__cxx114path8filenameEv(PLT)
.LEHE274:
	ldr	r3, [sp, #48]
	mov	r0, r9
	str	r5, [sp, #392]
	str	r3, [r5]
	movs	r3, #4
	str	r3, [sp, #396]
	movs	r3, #0
	strb	r3, [sp, #404]
.LEHB275:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE275:
	mov	r0, r4
.LEHB276:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE276:
	mov	r1, r4
	mov	r0, r8
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_(PLT)
	ldr	r1, [sp, #416]
	mov	r6, r0
	cbz	r1, .L1358
	mov	r0, r9
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE(PLT)
.L1358:
	ldr	r0, [sp, #392]
	cmp	r0, r5
	beq	.L1359
	ldr	r1, [sp, #400]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1359:
	ldr	r1, [sp, #384]
	cbz	r1, .L1360
	ldr	r0, [sp, #32]
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE(PLT)
.L1360:
	ldr	r0, [sp, #360]
	add	r7, sp, #368
	cmp	r0, r7
	beq	.L1361
	ldr	r1, [sp, #368]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1361:
	cmp	r6, #0
	beq	.L1754
.L1362:
	mov	r0, fp
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv(PLT)
	mov	r1, r0
	mov	r0, r8
.LEHB277:
	bl	_ZNKSt10filesystem7__cxx114path8filenameEv(PLT)
.LEHE277:
	mov	r0, r9
	movs	r3, #1
	str	r5, [sp, #392]
	str	r3, [sp, #396]
	movs	r3, #100
	strh	r3, [sp, #400]	@ movhi
.LEHB278:
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev(PLT)
.LEHE278:
	mov	r0, r4
.LEHB279:
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv(PLT)
.LEHE279:
	mov	r1, r4
	mov	r0, r8
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_(PLT)
	ldr	r1, [sp, #416]
	mov	r6, r0
	cbz	r1, .L1366
	mov	r0, r9
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE(PLT)
.L1366:
	ldr	r0, [sp, #392]
	cmp	r0, r5
	beq	.L1367
	ldr	r1, [sp, #400]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1367:
	ldr	r1, [sp, #384]
	cbz	r1, .L1368
	ldr	r0, [sp, #32]
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE(PLT)
.L1368:
	ldr	r0, [sp, #360]
	cmp	r0, r7
	beq	.L1369
	ldr	r1, [sp, #368]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L1369:
	cmp	r6, #0
	bne	.L1370
	mov	r0, fp
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv(PLT)
	ldrd	r7, r6, [r0]
	str	r5, [sp, #392]
	clz	r3, r7
	cmp	r6, #0
	lsr	r3, r3, #5
	it	eq
	moveq	r3, #0
	cmp	r3, #0
	bne	.L1755
	cmp	r6, #15
	bhi	.L1756
	cmp	r6, #1
	bne	.L1376
	ldrb	r3, [r7]	@ zero_extendqisi2
	strb	r3, [sp, #400]
.L1378:
	mov	r2, r5
.L1377:
	movs	r3, #0
	str	r6, [sp, #396]
	strb	r3, [r2, r6]
	ldr	r3, [sp, #36]
	ldrd	r6, r3, [r3, #4]
	str	r3, [sp, #84]
	cmp	r6, r3
	beq	.L1379
	ldr	r3, [sp, #392]
	add	r0, r6, #8
	ldr	r7, [sp, #396]
	cmp	r3, r5
	str	r0, [r6]
	beq	.L1757
	str	r3, [r6]
	ldr	r3, [sp, #400]
	str	r3, [r6, #8]
.L1381:
	ldr	r3, [sp, #36]
	adds	r6, r6, #24
	str	r7, [r6, #-20]
	str	r6, [r3, #4]
.L1382:
	mov	r0, fp
.LEHB280:
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iterator3popEv(PLT)
	ldr	r3, [sp, #332]
	ldr	r2, [sp, #328]
	str	r3, [sp, #364]
	str	r2, [sp, #360]
	cmp	r3, #0
	beq	.L1749
	ldr	r2, [sp, #72]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L1398
	ldr	r2, [r3, #4]
	adds	r2, r2, #1
	str	r2, [r3, #4]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #392]
.L1399:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
.L1370:
	mov	r0, fp
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv(PLT)
.LEHE280:
	b	.L1353
.L1770:
	.align	3
.L1769:
	.word	0
	.word	0
	.word	-1350472427
	.word	-1130328980
	.word	-647561216
	.word	-1645836980
	.word	.LC18-(.LPIC157+4)
	.word	.LC29-(.LPIC158+4)
	.word	.LC52-(.LPIC159+4)
	.word	.LC16-(.LPIC160+4)
	.word	.LC52-(.LPIC161+4)
	.word	.LC52-(.LPIC162+4)
	.word	.LC18-(.LPIC163+4)
	.word	.LC52-(.LPIC164+4)
	.word	.LC18-(.LPIC165+4)
	.word	.LC52-(.LPIC166+4)
	.word	.LC16-(.LPIC167+4)
	.word	.LC30-(.LPIC168+4)
	.word	.LC30-(.LPIC169+4)
	.word	.LC16-(.LPIC170+4)
	.word	.LC30-(.LPIC171+4)
	.word	__libc_single_threaded(GOT)
.L1403:
	adds	r3, r3, #4
	dmb	ish
.L1740:
	ldrex	r1, [r3]
	adds	r1, r1, #1
	strex	r2, r1, [r3]
	cmp	r2, #0
	bne	.L1740
	dmb	ish
	vstr.64	d8, [sp, #392]	@ int
	ldr	r3, [sp, #332]
	cmp	r3, #0
	bne	.L1404
.L1402:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
	ldr	r3, [sp, #36]
	ldr	r5, [sp, #40]
	ldrd	r3, r1, [r3]
	mov	r0, r5
	subs	r1, r1, r3
	movw	r3, #43691
	movt	r3, 43690
	asrs	r1, r1, #3
	mul	r1, r3, r1
.LEHB281:
	bl	_ZNSo9_M_insertImEERSoT_(PLT)
	ldr	r1, .L1771
.LPIC175:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, .L1771+4
	movs	r2, #2
	mov	r0, r4
.LPIC176:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE(PLT)
.LEHE281:
	mov	r1, r4
	mov	r0, r8
.LEHB282:
	bl	_ZNSt10filesystem7__cxx1115directory_entryC1ERKNS0_4pathE(PLT)
.LEHE282:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r1, r8
	mov	r0, r5
.LEHB283:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldrsb	r3, [sp, #388]
	mov	r5, r0
	cmp	r3, #0
	it	ne
	cmpne	r3, #3
	ite	ne
	movne	r6, #1
	moveq	r6, #0
	beq	.L1758
.L1406:
	adds	r6, r3, #1
	it	ne
	movne	r6, #1
.L1407:
	mov	r1, r6
	mov	r0, r5
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldrsb	r1, [sp, #388]
	mov	r5, r0
	cmp	r1, #0
	beq	.L1686
	cmp	r1, #3
	beq	.L1686
.L1408:
	subs	r3, r1, #1
	mov	r0, r5
	rsbs	r1, r3, #0
	adcs	r1, r1, r3
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	mov	r5, r0
	mov	r0, r8
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	_ZNSo9_M_insertIyEERSoT_(PLT)
	ldr	r1, .L1771+8
	mov	r5, r0
	movs	r2, #2
	mov	r0, fp
.LPIC177:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE283:
	mov	r1, fp
	mov	r0, r4
.LEHB284:
	bl	_ZNSt10filesystem7__cxx1115directory_entryC1ERKNS0_4pathE(PLT)
.LEHE284:
	mov	r1, r4
	mov	r0, r8
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_(PLT)
	mov	r1, r0
	mov	r0, r5
	lsrs	r1, r1, #31
.LEHB285:
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1771+12
.LPIC178:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE285:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r7, [sp, #56]
	mov	r0, r7
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1771+16
	ldr	r6, [sp, #28]
	movs	r2, #2
.LPIC179:
	add	r1, pc
	mov	r0, r6
.LEHB286:
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE286:
	mov	r0, r6
.LEHB287:
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE(PLT)
	ldr	r10, [sp, #40]
	mov	r2, r0
	mov	r3, r1
	mov	r0, r10
	bl	_ZNSo9_M_insertIyEERSoT_(PLT)
	ldr	r1, .L1771+20
.LPIC180:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, .L1771+24
	mov	r5, r0
	movs	r2, #2
	mov	r0, fp
.LPIC181:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE287:
	mov	r0, fp
.LEHB288:
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	_ZNSo9_M_insertIyEERSoT_(PLT)
	ldr	r1, .L1771+28
.LPIC182:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, .L1771+32
	mov	r5, r0
	movs	r2, #2
	mov	r0, r4
.LPIC183:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE288:
	mov	r0, r4
.LEHB289:
	bl	_ZNSt10filesystem6existsERKNS_7__cxx114pathE(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1771+36
.LPIC184:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE289:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r7
	str	r7, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L1771+40
	movs	r2, #2
	mov	r0, r4
.LPIC185:
	add	r1, pc
.LEHB290:
	bl	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE(PLT)
.LEHE290:
	mov	r0, r4
.LEHB291:
	bl	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE(PLT)
.LEHE291:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r7, [sp, #96]
	mov	r0, r7
.LEHB292:
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE(PLT)
	cmp	r0, #11
	mov	r0, r10
	sbcs	r1, r1, #0
	str	r10, [sp, #40]
	ite	cs
	movcs	r1, #1
	movcc	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	mov	r5, r0
	mov	r0, r7
	str	r7, [sp, #96]
	bl	_ZNSt10filesystem6existsERKNS_7__cxx114pathE(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L1771+44
.LPIC186:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, .L1771+48
	movs	r2, #2
	ldr	r10, [sp, #52]
.LPIC187:
	add	r1, pc
	mov	r0, r10
	bl	_ZNSt10filesystem7__cxx114pathC1IA17_cS1_EERKT_NS1_6formatE(PLT)
.LEHE292:
	ldr	r7, [sp, #44]
	mov	r1, r10
	mov	r0, r7
.LEHB293:
	bl	_ZNKSt10filesystem7__cxx114path16lexically_normalEv(PLT)
.LEHE293:
	ldr	r0, [sp, #40]
	mov	r1, r7
.LEHB294:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1771+52
	mov	r5, r0
	movs	r2, #2
	mov	r0, r6
.LPIC188:
	add	r1, pc
	bl	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE(PLT)
.LEHE294:
	ldr	r1, .L1771+56
	movs	r2, #2
	mov	r0, fp
.LPIC189:
	add	r1, pc
.LEHB295:
	bl	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE(PLT)
.LEHE295:
	mov	r2, fp
	mov	r1, r6
	mov	r0, r4
.LEHB296:
	bl	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_(PLT)
.LEHE296:
	mov	r1, r4
	mov	r0, r5
.LEHB297:
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE(PLT)
	ldr	r1, .L1771+60
.LPIC190:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE297:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #92]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #88]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #36]
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev.isra.0(PLT)
	add	r0, sp, #156
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #96]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	movs	r0, #0
	add	sp, sp, #524
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1749:
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #392]
	b	.L1402
.L1754:
	mov	r0, fp
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iterator25disable_recursion_pendingEv(PLT)
	b	.L1362
.L1398:
	adds	r3, r3, #4
	dmb	ish
.L1741:
	ldrex	r1, [r3]
	adds	r1, r1, #1
	strex	r2, r1, [r3]
	cmp	r2, #0
	bne	.L1741
	dmb	ish
	vstr.64	d8, [sp, #392]	@ int
	ldr	r3, [sp, #332]
	cmp	r3, #0
	bne	.L1399
	b	.L1402
.L1376:
	cmp	r6, #0
	beq	.L1378
	mov	r0, r5
	b	.L1375
.L1756:
	cmp	r6, #0
	blt	.L1759
	adds	r0, r6, #1
	bmi	.L1760
.LEHB298:
	bl	_Znwj(PLT)
.LEHE298:
	str	r6, [sp, #400]
	str	r0, [sp, #392]
.L1375:
	mov	r2, r6
	mov	r1, r7
	bl	memcpy(PLT)
	ldr	r2, [sp, #392]
	b	.L1377
.L1379:
	ldr	r3, [sp, #36]
	movw	r1, #43691
	movt	r1, 43690
	movw	r2, #21845
	movt	r2, 1365
	ldr	r3, [r3]
	str	r3, [sp, #80]
	sub	r10, r6, r3
	asr	r3, r10, #3
	mul	r3, r1, r3
	cmp	r3, r2
	beq	.L1761
	ldr	r1, [sp, #80]
	cmp	r6, r1
	beq	.L1762
	lsls	r1, r3, #1
	cmp	r3, r3, lsl #1
	str	r1, [sp, #76]
	bhi	.L1532
	cmp	r1, #0
	bne	.L1763
	ldr	r3, [sp, #76]
	str	r3, [sp, #64]
.L1388:
	ldr	r3, [sp, #64]
	ldr	r2, [sp, #392]
	add	r7, r3, r10
	add	r0, r7, #8
	cmp	r2, r5
	str	r0, [r3, r10]
	ldr	r3, [sp, #396]
	beq	.L1764
	ldr	r1, [sp, #64]
	str	r2, [r1, r10]
	ldr	r2, [sp, #400]
	str	r2, [r7, #8]
.L1390:
	ldr	r2, [sp, #80]
	str	r3, [r7, #4]
	movs	r3, #0
	cmp	r6, r2
	str	r5, [sp, #392]
	str	r3, [sp, #396]
	strb	r3, [sp, #400]
	beq	.L1534
	ldr	r3, [sp, #64]
	add	r7, r2, #8
	mov	r10, r2
	adds	r3, r3, #8
	b	.L1394
.L1392:
	str	r1, [r3, #-8]
	ldr	r1, [r10, #8]
	str	r1, [r3]
.L1393:
	add	r10, r10, #24
	str	r2, [r3, #-4]
	adds	r7, r7, #24
	adds	r3, r3, #24
	cmp	r6, r10
	beq	.L1765
.L1394:
	str	r3, [r3, #-8]
	ldrd	r1, r2, [r10]
	cmp	r1, r7
	bne	.L1392
	adds	r2, r2, #1
	mov	r0, r3
	mov	r1, r7
	bl	memcpy(PLT)
	ldr	r2, [r10, #4]
	mov	r3, r0
	b	.L1393
.L1762:
	adds	r3, r3, #1
	bcs	.L1532
.L1743:
	cmp	r3, r2
	it	cs
	movcs	r3, r2
	str	r3, [sp, #76]
.L1387:
	ldr	r3, [sp, #76]
	movs	r0, #24
	mul	r0, r3, r0
.LEHB299:
	bl	_Znwj(PLT)
.LEHE299:
	str	r0, [sp, #64]
	b	.L1388
.L1758:
	mov	r1, r8
	mov	r0, fp
.LEHB300:
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE(PLT)
	ldrsb	r3, [sp, #328]
	cmp	r3, #0
	beq	.L1407
	b	.L1406
.L1765:
	ldr	r2, [sp, #80]
	sub	r3, r6, #24
	movs	r6, #24
	subs	r3, r3, r2
	movw	r2, #43691
	movt	r2, 2730
	lsrs	r3, r3, #3
	mul	r3, r2, r3
	bic	r3, r3, #-536870912
	mla	r6, r3, r6, r6
	ldr	r3, [sp, #64]
	add	r6, r6, r3
.L1391:
	ldr	r3, [sp, #80]
	adds	r6, r6, #24
	cbz	r3, .L1395
	ldr	r2, [sp, #84]
	mov	r0, r3
	subs	r1, r2, r3
	bl	_ZdlPvj(PLT)
.L1395:
	ldr	r1, [sp, #64]
	movs	r3, #24
	ldr	r0, [sp, #76]
	ldr	r2, [sp, #36]
	mla	r7, r3, r0, r1
	ldr	r0, [sp, #392]
	str	r6, [r2, #4]
	cmp	r0, r5
	str	r1, [r2]
	str	r7, [r2, #8]
	beq	.L1382
	ldr	r1, [sp, #400]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
	b	.L1382
.L1757:
	adds	r2, r7, #1
	mov	r1, r5
	bl	memcpy(PLT)
	b	.L1381
.L1686:
	mov	r1, r8
	mov	r0, r4
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE(PLT)
.LEHE300:
	ldrsb	r1, [sp, #392]
	b	.L1408
.L1532:
	str	r2, [sp, #76]
	b	.L1387
.L1764:
	adds	r2, r3, #1
	mov	r1, r5
	str	r3, [sp, #100]
	bl	memcpy(PLT)
	ldr	r3, [sp, #100]
	b	.L1390
.L1760:
.LEHB301:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L1534:
	ldr	r6, [sp, #64]
	b	.L1391
.L1763:
	mov	r3, r1
	b	.L1743
.L1755:
	ldr	r0, .L1771+64
.LPIC172:
	add	r0, pc
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L1759:
	ldr	r0, .L1771+68
.LPIC173:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE301:
.L1761:
	ldr	r0, .L1771+72
.LPIC174:
	add	r0, pc
.LEHB302:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE302:
.L1642:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1357:
	mov	r0, fp
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev(PLT)
.L1516:
	ldr	r0, [sp, #36]
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev.isra.0(PLT)
.L1311:
	add	r0, sp, #156
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #96]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB303:
	bl	__cxa_end_cleanup(PLT)
.LEHE303:
.L1681:
	mov	r6, r0
	mov	r0, r10
	mov	r7, r1
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1348:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r6
.L1349:
	cmp	r7, #1
	bne	.L1311
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	mov	r6, r0
	ldr	r3, [r3, #8]
	blx	r3
	mov	r7, r0
	mov	r0, r6
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev(PLT)
	ldr	r3, [r0]
	mov	r0, r6
	str	r3, [sp, #64]
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev(PLT)
	ldr	r3, [r6, #8]
	str	r3, [sp, #4]
	mov	r2, r7
	ldr	r3, [sp, #64]
	ldr	r1, [r0]
	movs	r0, #2
	str	r1, [sp]
	ldr	r1, .L1771+76
.LPIC122:
	add	r1, pc
.LEHB304:
	bl	__printf_chk(PLT)
.LEHE304:
.LEHB305:
	bl	__cxa_end_catch(PLT)
.LEHE305:
	b	.L1346
.L1680:
	mov	r6, r0
	mov	r7, r1
	b	.L1348
.L1679:
	mov	r7, r1
	b	.L1349
.L1677:
	mov	r6, r0
	mov	r0, r10
	mov	r7, r1
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r6
	mov	r3, r7
.L1342:
	cmp	r3, #1
	bne	.L1311
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	mov	r6, r0
	ldr	r3, [r3, #8]
	blx	r3
	mov	r7, r0
	mov	r0, r6
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev(PLT)
	ldr	r3, [r0]
	mov	r0, r6
	str	r3, [sp, #64]
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev(PLT)
	ldr	r3, [r6, #8]
	str	r3, [sp, #4]
	mov	r2, r7
	ldr	r3, [sp, #64]
	ldr	r1, [r0]
	movs	r0, #2
	str	r1, [sp]
	ldr	r1, .L1771+80
.LPIC118:
	add	r1, pc
.LEHB306:
	bl	__printf_chk(PLT)
.LEHE306:
.LEHB307:
	bl	__cxa_end_catch(PLT)
.LEHE307:
	b	.L1340
.L1678:
	bl	__cxa_end_catch(PLT)
	b	.L1311
.L1676:
	mov	r3, r1
	b	.L1342
.L1662:
	mov	r7, r1
.L1316:
	cmp	r7, #1
	bne	.L1311
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	mov	r6, r0
	ldr	r3, [r3, #8]
	blx	r3
	mov	r7, r0
	mov	r0, r6
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev(PLT)
	ldr	r3, [r0]
	mov	r0, r6
	str	r3, [sp, #64]
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev(PLT)
	ldr	r3, [r6, #8]
	str	r3, [sp, #4]
	mov	r2, r7
	ldr	r3, [sp, #64]
	ldr	r1, [r0]
	movs	r0, #2
	str	r1, [sp]
	ldr	r1, .L1771+84
.LPIC105:
	add	r1, pc
.LEHB308:
	bl	__printf_chk(PLT)
.LEHE308:
.LEHB309:
	bl	__cxa_end_catch(PLT)
.LEHE309:
	b	.L1313
.L1594:
.L1751:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1507:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1663:
	mov	r6, r0
	mov	r7, r1
.L1315:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r6
	b	.L1316
.L1675:
	bl	__cxa_end_catch(PLT)
	b	.L1311
.L1661:
	bl	__cxa_end_catch(PLT)
	b	.L1311
.L1593:
	b	.L1507
.L1592:
	ldr	r0, [sp, #396]
	cbz	r0, .L1747
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv(PLT)
.L1747:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1657:
	add	r5, sp, #424
.L1744:
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r0, sp, #416
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB310:
	bl	__cxa_end_cleanup(PLT)
.LEHE310:
.L1535:
.L1750:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	b	.L1744
.L1658:
	b	.L1750
.L1543:
.L1752:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1747
.L1542:
	b	.L1747
.L1541:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1414:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1415:
	add	r0, sp, #384
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1598:
.L1510:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1511:
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1512:
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1513:
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1597:
	b	.L1511
.L1596:
	b	.L1512
.L1595:
	b	.L1513
.L1652:
.L1530:
	ldr	r0, [sp, #88]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #52]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1521:
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1516
.L1653:
.L1529:
	ldr	r0, [sp, #92]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1530
.L1654:
.L1528:
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1529
.L1655:
.L1527:
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1528
.L1564:
.L1438:
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1439:
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1440:
	add	r0, sp, #324
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1563:
	b	.L1439
.L1562:
	b	.L1440
.L1561:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1433:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1434:
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1435:
	add	r0, sp, #352
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1648:
.L1524:
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1521
.L1649:
.L1523:
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1524
.L1650:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1523
.L1651:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1521
.L1670:
	mov	r3, r1
.L1329:
	cmp	r3, #1
	bne	.L1311
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	mov	r6, r0
	ldr	r3, [r3, #8]
	blx	r3
	mov	r7, r0
	mov	r0, r6
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev(PLT)
	ldr	r3, [r0]
	mov	r0, r6
	str	r3, [sp, #64]
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev(PLT)
	ldr	r3, [r6, #8]
	str	r3, [sp, #4]
	mov	r2, r7
	ldr	r3, [sp, #64]
	ldr	r1, [r0]
	movs	r0, #2
	str	r1, [sp]
	ldr	r1, .L1771+88
.LPIC112:
	add	r1, pc
.LEHB311:
	bl	__printf_chk(PLT)
.LEHE311:
.LEHB312:
	bl	__cxa_end_catch(PLT)
.LEHE312:
	b	.L1327
.L1668:
	mov	r6, r0
	mov	r0, r10
	mov	r7, r1
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1322:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r6
.L1323:
	cmp	r7, #1
	bne	.L1311
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	mov	r6, r0
	ldr	r3, [r3, #8]
	blx	r3
	mov	r7, r0
	mov	r0, r6
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev(PLT)
	ldr	r3, [r0]
	mov	r0, r6
	str	r3, [sp, #64]
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev(PLT)
	ldr	r3, [r6, #8]
	str	r3, [sp, #4]
	mov	r2, r7
	ldr	r3, [sp, #64]
	ldr	r1, [r0]
	movs	r0, #2
	str	r1, [sp]
	ldr	r1, .L1771+92
.LPIC109:
	add	r1, pc
.LEHB313:
	bl	__printf_chk(PLT)
.LEHE313:
.LEHB314:
	bl	__cxa_end_catch(PLT)
.LEHE314:
	b	.L1320
.L1669:
	bl	__cxa_end_catch(PLT)
	b	.L1311
.L1665:
	bl	__cxa_end_catch(PLT)
	b	.L1311
.L1667:
	mov	r6, r0
	mov	r7, r1
	b	.L1322
.L1666:
	mov	r7, r1
	b	.L1323
.L1644:
.L1745:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1516
.L1685:
.L1748:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L1365:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1357
.L1645:
	b	.L1521
.L1591:
	b	.L1747
.L1646:
	b	.L1520
.L1647:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1520:
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1521
.L1560:
	b	.L1433
.L1656:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1527
.L1568:
.L1447:
	add	r0, sp, #268
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #52]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1448:
	add	r0, sp, #240
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #48]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1567:
	b	.L1448
.L1566:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1437:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1438
.L1565:
	b	.L1437
.L1610:
	b	.L1751
.L1609:
	b	.L1507
.L1608:
	b	.L1751
.L1607:
	b	.L1507
.L1606:
	b	.L1751
.L1605:
	b	.L1507
.L1604:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1477:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1478:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1499:
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1603:
	b	.L1477
.L1602:
	b	.L1478
.L1601:
	b	.L1499
.L1600:
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1753:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1510
.L1599:
	b	.L1753
.L1664:
	mov	r6, r0
	mov	r0, r10
	mov	r7, r1
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1315
.L1684:
	b	.L1365
.L1683:
	b	.L1748
.L1682:
	b	.L1365
.L1641:
	b	.L1357
.L1640:
	b	.L1745
.L1643:
	b	.L1516
.L1639:
	b	.L1747
.L1638:
	b	.L1753
.L1637:
	b	.L1510
.L1636:
	b	.L1511
.L1635:
	b	.L1512
.L1634:
	b	.L1513
.L1633:
	b	.L1747
.L1632:
	b	.L1751
.L1631:
	b	.L1507
.L1590:
	b	.L1751
.L1674:
	mov	r6, r0
	mov	r0, r10
	mov	r7, r1
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r6
	mov	r3, r7
.L1336:
	cmp	r3, #1
	bne	.L1311
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	mov	r6, r0
	ldr	r3, [r3, #8]
	blx	r3
	mov	r7, r0
	mov	r0, r6
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev(PLT)
	ldr	r3, [r0]
	mov	r0, r6
	str	r3, [sp, #64]
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev(PLT)
	ldr	r3, [r6, #8]
	str	r3, [sp, #4]
	mov	r2, r7
	ldr	r3, [sp, #64]
	ldr	r1, [r0]
	movs	r0, #2
	str	r1, [sp]
	ldr	r1, .L1771+96
.LPIC115:
	add	r1, pc
.LEHB315:
	bl	__printf_chk(PLT)
.LEHE315:
.LEHB316:
	bl	__cxa_end_catch(PLT)
.LEHE316:
	b	.L1334
.L1673:
	mov	r3, r1
	b	.L1336
.L1671:
	mov	r6, r0
	mov	r0, r10
	mov	r7, r1
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r6
	mov	r3, r7
	b	.L1329
.L1540:
	b	.L1414
.L1578:
.L1455:
	ldr	r0, [sp, #88]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #52]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1456:
	ldr	r0, [sp, #72]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #48]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1457:
	add	r0, sp, #212
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #36]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1458:
	ldr	r0, [sp, #64]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
.L1746:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1311
.L1577:
	b	.L1456
.L1576:
	b	.L1457
.L1575:
	b	.L1458
.L1660:
	b	.L1458
.L1659:
	b	.L1746
.L1574:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1442:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1443:
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1444:
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1445:
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1446:
	add	r0, sp, #296
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1447
.L1573:
	b	.L1442
.L1572:
	b	.L1443
.L1571:
	b	.L1444
.L1570:
	b	.L1445
.L1569:
	b	.L1446
.L1630:
	b	.L1747
.L1629:
	b	.L1747
.L1628:
	b	.L1747
.L1627:
	b	.L1747
.L1626:
	b	.L1747
.L1625:
	b	.L1747
.L1624:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1495:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1496:
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1497:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1498:
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1499
.L1623:
	b	.L1495
.L1622:
	b	.L1496
.L1621:
	b	.L1497
.L1620:
	b	.L1498
.L1619:
	b	.L1499
.L1618:
	b	.L1747
.L1617:
	b	.L1747
.L1616:
	b	.L1751
.L1615:
	b	.L1507
.L1614:
	b	.L1747
.L1613:
	b	.L1747
.L1612:
	b	.L1751
.L1611:
	b	.L1507
.L1548:
	b	.L1507
.L1547:
	b	.L1752
.L1546:
	b	.L1747
.L1545:
	b	.L1752
.L1544:
	b	.L1747
.L1589:
	b	.L1507
.L1588:
	b	.L1747
.L1587:
	b	.L1747
.L1586:
	b	.L1747
.L1585:
	b	.L1747
.L1584:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1450:
	mov	r0, r9
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1451:
	ldr	r0, [sp, #32]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1452:
	ldr	r0, [sp, #56]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1453:
	ldr	r0, [sp, #60]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L1454:
	ldr	r0, [sp, #92]
	bl	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev(PLT)
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L1455
.L1583:
	b	.L1450
.L1582:
	b	.L1451
.L1581:
	b	.L1452
.L1580:
	b	.L1453
.L1579:
	b	.L1454
.L1556:
	b	.L1747
.L1555:
	b	.L1751
.L1554:
	b	.L1507
.L1553:
	b	.L1751
.L1552:
	b	.L1507
.L1551:
	b	.L1751
.L1550:
	b	.L1507
.L1549:
	b	.L1751
.L1536:
	b	.L1311
.L1559:
	b	.L1434
.L1558:
	b	.L1435
.L1557:
	b	.L1747
.L1538:
	b	.L1751
.L1537:
	b	.L1507
.L1539:
	b	.L1415
.L1672:
	bl	__cxa_end_catch(PLT)
	b	.L1311
.L1772:
	.align	2
.L1771:
	.word	.LC16-(.LPIC175+4)
	.word	.LC20-(.LPIC176+4)
	.word	.LC63-(.LPIC177+4)
	.word	.LC16-(.LPIC178+4)
	.word	.LC54-(.LPIC179+4)
	.word	.LC13-(.LPIC180+4)
	.word	.LC37-(.LPIC181+4)
	.word	.LC13-(.LPIC182+4)
	.word	.LC54-(.LPIC183+4)
	.word	.LC16-(.LPIC184+4)
	.word	.LC64-(.LPIC185+4)
	.word	.LC16-(.LPIC186+4)
	.word	.LC65-(.LPIC187+4)
	.word	.LC66-(.LPIC188+4)
	.word	.LC67-(.LPIC189+4)
	.word	.LC16-(.LPIC190+4)
	.word	.LC3-(.LPIC172+4)
	.word	.LC2-(.LPIC173+4)
	.word	.LC4-(.LPIC174+4)
	.word	.LC50-(.LPIC122+4)
	.word	.LC50-(.LPIC118+4)
	.word	.LC50-(.LPIC105+4)
	.word	.LC50-(.LPIC112+4)
	.word	.LC50-(.LPIC109+4)
	.word	.LC50-(.LPIC115+4)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA6071:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT6071-.LLSDATTD6071
.LLSDATTD6071:
	.byte	0x1
	.uleb128 .LLSDACSE6071-.LLSDACSB6071
.LLSDACSB6071:
	.uleb128 .LEHB98-.LFB6071
	.uleb128 .LEHE98-.LEHB98
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB99-.LFB6071
	.uleb128 .LEHE99-.LEHB99
	.uleb128 .L1657-.LFB6071
	.uleb128 0
	.uleb128 .LEHB100-.LFB6071
	.uleb128 .LEHE100-.LEHB100
	.uleb128 .L1658-.LFB6071
	.uleb128 0
	.uleb128 .LEHB101-.LFB6071
	.uleb128 .LEHE101-.LEHB101
	.uleb128 .L1535-.LFB6071
	.uleb128 0
	.uleb128 .LEHB102-.LFB6071
	.uleb128 .LEHE102-.LEHB102
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB103-.LFB6071
	.uleb128 .LEHE103-.LEHB103
	.uleb128 .L1537-.LFB6071
	.uleb128 0
	.uleb128 .LEHB104-.LFB6071
	.uleb128 .LEHE104-.LEHB104
	.uleb128 .L1538-.LFB6071
	.uleb128 0
	.uleb128 .LEHB105-.LFB6071
	.uleb128 .LEHE105-.LEHB105
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB106-.LFB6071
	.uleb128 .LEHE106-.LEHB106
	.uleb128 .L1539-.LFB6071
	.uleb128 0
	.uleb128 .LEHB107-.LFB6071
	.uleb128 .LEHE107-.LEHB107
	.uleb128 .L1540-.LFB6071
	.uleb128 0
	.uleb128 .LEHB108-.LFB6071
	.uleb128 .LEHE108-.LEHB108
	.uleb128 .L1541-.LFB6071
	.uleb128 0
	.uleb128 .LEHB109-.LFB6071
	.uleb128 .LEHE109-.LEHB109
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB110-.LFB6071
	.uleb128 .LEHE110-.LEHB110
	.uleb128 .L1542-.LFB6071
	.uleb128 0
	.uleb128 .LEHB111-.LFB6071
	.uleb128 .LEHE111-.LEHB111
	.uleb128 .L1543-.LFB6071
	.uleb128 0
	.uleb128 .LEHB112-.LFB6071
	.uleb128 .LEHE112-.LEHB112
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB113-.LFB6071
	.uleb128 .LEHE113-.LEHB113
	.uleb128 .L1544-.LFB6071
	.uleb128 0
	.uleb128 .LEHB114-.LFB6071
	.uleb128 .LEHE114-.LEHB114
	.uleb128 .L1545-.LFB6071
	.uleb128 0
	.uleb128 .LEHB115-.LFB6071
	.uleb128 .LEHE115-.LEHB115
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB116-.LFB6071
	.uleb128 .LEHE116-.LEHB116
	.uleb128 .L1546-.LFB6071
	.uleb128 0
	.uleb128 .LEHB117-.LFB6071
	.uleb128 .LEHE117-.LEHB117
	.uleb128 .L1547-.LFB6071
	.uleb128 0
	.uleb128 .LEHB118-.LFB6071
	.uleb128 .LEHE118-.LEHB118
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB119-.LFB6071
	.uleb128 .LEHE119-.LEHB119
	.uleb128 .L1548-.LFB6071
	.uleb128 0
	.uleb128 .LEHB120-.LFB6071
	.uleb128 .LEHE120-.LEHB120
	.uleb128 .L1549-.LFB6071
	.uleb128 0
	.uleb128 .LEHB121-.LFB6071
	.uleb128 .LEHE121-.LEHB121
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB122-.LFB6071
	.uleb128 .LEHE122-.LEHB122
	.uleb128 .L1550-.LFB6071
	.uleb128 0
	.uleb128 .LEHB123-.LFB6071
	.uleb128 .LEHE123-.LEHB123
	.uleb128 .L1551-.LFB6071
	.uleb128 0
	.uleb128 .LEHB124-.LFB6071
	.uleb128 .LEHE124-.LEHB124
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB125-.LFB6071
	.uleb128 .LEHE125-.LEHB125
	.uleb128 .L1552-.LFB6071
	.uleb128 0
	.uleb128 .LEHB126-.LFB6071
	.uleb128 .LEHE126-.LEHB126
	.uleb128 .L1553-.LFB6071
	.uleb128 0
	.uleb128 .LEHB127-.LFB6071
	.uleb128 .LEHE127-.LEHB127
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB128-.LFB6071
	.uleb128 .LEHE128-.LEHB128
	.uleb128 .L1554-.LFB6071
	.uleb128 0
	.uleb128 .LEHB129-.LFB6071
	.uleb128 .LEHE129-.LEHB129
	.uleb128 .L1555-.LFB6071
	.uleb128 0
	.uleb128 .LEHB130-.LFB6071
	.uleb128 .LEHE130-.LEHB130
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB131-.LFB6071
	.uleb128 .LEHE131-.LEHB131
	.uleb128 .L1556-.LFB6071
	.uleb128 0
	.uleb128 .LEHB132-.LFB6071
	.uleb128 .LEHE132-.LEHB132
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB133-.LFB6071
	.uleb128 .LEHE133-.LEHB133
	.uleb128 .L1557-.LFB6071
	.uleb128 0
	.uleb128 .LEHB134-.LFB6071
	.uleb128 .LEHE134-.LEHB134
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB135-.LFB6071
	.uleb128 .LEHE135-.LEHB135
	.uleb128 .L1558-.LFB6071
	.uleb128 0
	.uleb128 .LEHB136-.LFB6071
	.uleb128 .LEHE136-.LEHB136
	.uleb128 .L1559-.LFB6071
	.uleb128 0
	.uleb128 .LEHB137-.LFB6071
	.uleb128 .LEHE137-.LEHB137
	.uleb128 .L1560-.LFB6071
	.uleb128 0
	.uleb128 .LEHB138-.LFB6071
	.uleb128 .LEHE138-.LEHB138
	.uleb128 .L1561-.LFB6071
	.uleb128 0
	.uleb128 .LEHB139-.LFB6071
	.uleb128 .LEHE139-.LEHB139
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB140-.LFB6071
	.uleb128 .LEHE140-.LEHB140
	.uleb128 .L1562-.LFB6071
	.uleb128 0
	.uleb128 .LEHB141-.LFB6071
	.uleb128 .LEHE141-.LEHB141
	.uleb128 .L1563-.LFB6071
	.uleb128 0
	.uleb128 .LEHB142-.LFB6071
	.uleb128 .LEHE142-.LEHB142
	.uleb128 .L1564-.LFB6071
	.uleb128 0
	.uleb128 .LEHB143-.LFB6071
	.uleb128 .LEHE143-.LEHB143
	.uleb128 .L1565-.LFB6071
	.uleb128 0
	.uleb128 .LEHB144-.LFB6071
	.uleb128 .LEHE144-.LEHB144
	.uleb128 .L1566-.LFB6071
	.uleb128 0
	.uleb128 .LEHB145-.LFB6071
	.uleb128 .LEHE145-.LEHB145
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB146-.LFB6071
	.uleb128 .LEHE146-.LEHB146
	.uleb128 .L1567-.LFB6071
	.uleb128 0
	.uleb128 .LEHB147-.LFB6071
	.uleb128 .LEHE147-.LEHB147
	.uleb128 .L1568-.LFB6071
	.uleb128 0
	.uleb128 .LEHB148-.LFB6071
	.uleb128 .LEHE148-.LEHB148
	.uleb128 .L1569-.LFB6071
	.uleb128 0
	.uleb128 .LEHB149-.LFB6071
	.uleb128 .LEHE149-.LEHB149
	.uleb128 .L1570-.LFB6071
	.uleb128 0
	.uleb128 .LEHB150-.LFB6071
	.uleb128 .LEHE150-.LEHB150
	.uleb128 .L1571-.LFB6071
	.uleb128 0
	.uleb128 .LEHB151-.LFB6071
	.uleb128 .LEHE151-.LEHB151
	.uleb128 .L1572-.LFB6071
	.uleb128 0
	.uleb128 .LEHB152-.LFB6071
	.uleb128 .LEHE152-.LEHB152
	.uleb128 .L1573-.LFB6071
	.uleb128 0
	.uleb128 .LEHB153-.LFB6071
	.uleb128 .LEHE153-.LEHB153
	.uleb128 .L1574-.LFB6071
	.uleb128 0
	.uleb128 .LEHB154-.LFB6071
	.uleb128 .LEHE154-.LEHB154
	.uleb128 .L1659-.LFB6071
	.uleb128 0
	.uleb128 .LEHB155-.LFB6071
	.uleb128 .LEHE155-.LEHB155
	.uleb128 .L1660-.LFB6071
	.uleb128 0
	.uleb128 .LEHB156-.LFB6071
	.uleb128 .LEHE156-.LEHB156
	.uleb128 .L1575-.LFB6071
	.uleb128 0
	.uleb128 .LEHB157-.LFB6071
	.uleb128 .LEHE157-.LEHB157
	.uleb128 .L1576-.LFB6071
	.uleb128 0
	.uleb128 .LEHB158-.LFB6071
	.uleb128 .LEHE158-.LEHB158
	.uleb128 .L1577-.LFB6071
	.uleb128 0
	.uleb128 .LEHB159-.LFB6071
	.uleb128 .LEHE159-.LEHB159
	.uleb128 .L1578-.LFB6071
	.uleb128 0
	.uleb128 .LEHB160-.LFB6071
	.uleb128 .LEHE160-.LEHB160
	.uleb128 .L1579-.LFB6071
	.uleb128 0
	.uleb128 .LEHB161-.LFB6071
	.uleb128 .LEHE161-.LEHB161
	.uleb128 .L1580-.LFB6071
	.uleb128 0
	.uleb128 .LEHB162-.LFB6071
	.uleb128 .LEHE162-.LEHB162
	.uleb128 .L1581-.LFB6071
	.uleb128 0
	.uleb128 .LEHB163-.LFB6071
	.uleb128 .LEHE163-.LEHB163
	.uleb128 .L1582-.LFB6071
	.uleb128 0
	.uleb128 .LEHB164-.LFB6071
	.uleb128 .LEHE164-.LEHB164
	.uleb128 .L1583-.LFB6071
	.uleb128 0
	.uleb128 .LEHB165-.LFB6071
	.uleb128 .LEHE165-.LEHB165
	.uleb128 .L1584-.LFB6071
	.uleb128 0
	.uleb128 .LEHB166-.LFB6071
	.uleb128 .LEHE166-.LEHB166
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB167-.LFB6071
	.uleb128 .LEHE167-.LEHB167
	.uleb128 .L1585-.LFB6071
	.uleb128 0
	.uleb128 .LEHB168-.LFB6071
	.uleb128 .LEHE168-.LEHB168
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB169-.LFB6071
	.uleb128 .LEHE169-.LEHB169
	.uleb128 .L1586-.LFB6071
	.uleb128 0
	.uleb128 .LEHB170-.LFB6071
	.uleb128 .LEHE170-.LEHB170
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB171-.LFB6071
	.uleb128 .LEHE171-.LEHB171
	.uleb128 .L1587-.LFB6071
	.uleb128 0
	.uleb128 .LEHB172-.LFB6071
	.uleb128 .LEHE172-.LEHB172
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB173-.LFB6071
	.uleb128 .LEHE173-.LEHB173
	.uleb128 .L1588-.LFB6071
	.uleb128 0
	.uleb128 .LEHB174-.LFB6071
	.uleb128 .LEHE174-.LEHB174
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB175-.LFB6071
	.uleb128 .LEHE175-.LEHB175
	.uleb128 .L1589-.LFB6071
	.uleb128 0
	.uleb128 .LEHB176-.LFB6071
	.uleb128 .LEHE176-.LEHB176
	.uleb128 .L1590-.LFB6071
	.uleb128 0
	.uleb128 .LEHB177-.LFB6071
	.uleb128 .LEHE177-.LEHB177
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB178-.LFB6071
	.uleb128 .LEHE178-.LEHB178
	.uleb128 .L1591-.LFB6071
	.uleb128 0
	.uleb128 .LEHB179-.LFB6071
	.uleb128 .LEHE179-.LEHB179
	.uleb128 .L1592-.LFB6071
	.uleb128 0
	.uleb128 .LEHB180-.LFB6071
	.uleb128 .LEHE180-.LEHB180
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB181-.LFB6071
	.uleb128 .LEHE181-.LEHB181
	.uleb128 .L1593-.LFB6071
	.uleb128 0
	.uleb128 .LEHB182-.LFB6071
	.uleb128 .LEHE182-.LEHB182
	.uleb128 .L1594-.LFB6071
	.uleb128 0
	.uleb128 .LEHB183-.LFB6071
	.uleb128 .LEHE183-.LEHB183
	.uleb128 .L1662-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB184-.LFB6071
	.uleb128 .LEHE184-.LEHB184
	.uleb128 .L1663-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB185-.LFB6071
	.uleb128 .LEHE185-.LEHB185
	.uleb128 .L1664-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB186-.LFB6071
	.uleb128 .LEHE186-.LEHB186
	.uleb128 .L1662-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB187-.LFB6071
	.uleb128 .LEHE187-.LEHB187
	.uleb128 .L1666-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB188-.LFB6071
	.uleb128 .LEHE188-.LEHB188
	.uleb128 .L1667-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB189-.LFB6071
	.uleb128 .LEHE189-.LEHB189
	.uleb128 .L1668-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB190-.LFB6071
	.uleb128 .LEHE190-.LEHB190
	.uleb128 .L1666-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB191-.LFB6071
	.uleb128 .LEHE191-.LEHB191
	.uleb128 .L1670-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB192-.LFB6071
	.uleb128 .LEHE192-.LEHB192
	.uleb128 .L1671-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB193-.LFB6071
	.uleb128 .LEHE193-.LEHB193
	.uleb128 .L1670-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB194-.LFB6071
	.uleb128 .LEHE194-.LEHB194
	.uleb128 .L1673-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB195-.LFB6071
	.uleb128 .LEHE195-.LEHB195
	.uleb128 .L1674-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB196-.LFB6071
	.uleb128 .LEHE196-.LEHB196
	.uleb128 .L1673-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB197-.LFB6071
	.uleb128 .LEHE197-.LEHB197
	.uleb128 .L1676-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB198-.LFB6071
	.uleb128 .LEHE198-.LEHB198
	.uleb128 .L1677-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB199-.LFB6071
	.uleb128 .LEHE199-.LEHB199
	.uleb128 .L1676-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB200-.LFB6071
	.uleb128 .LEHE200-.LEHB200
	.uleb128 .L1679-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB201-.LFB6071
	.uleb128 .LEHE201-.LEHB201
	.uleb128 .L1680-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB202-.LFB6071
	.uleb128 .LEHE202-.LEHB202
	.uleb128 .L1681-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB203-.LFB6071
	.uleb128 .LEHE203-.LEHB203
	.uleb128 .L1679-.LFB6071
	.uleb128 0x3
	.uleb128 .LEHB204-.LFB6071
	.uleb128 .LEHE204-.LEHB204
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB205-.LFB6071
	.uleb128 .LEHE205-.LEHB205
	.uleb128 .L1595-.LFB6071
	.uleb128 0
	.uleb128 .LEHB206-.LFB6071
	.uleb128 .LEHE206-.LEHB206
	.uleb128 .L1596-.LFB6071
	.uleb128 0
	.uleb128 .LEHB207-.LFB6071
	.uleb128 .LEHE207-.LEHB207
	.uleb128 .L1597-.LFB6071
	.uleb128 0
	.uleb128 .LEHB208-.LFB6071
	.uleb128 .LEHE208-.LEHB208
	.uleb128 .L1598-.LFB6071
	.uleb128 0
	.uleb128 .LEHB209-.LFB6071
	.uleb128 .LEHE209-.LEHB209
	.uleb128 .L1599-.LFB6071
	.uleb128 0
	.uleb128 .LEHB210-.LFB6071
	.uleb128 .LEHE210-.LEHB210
	.uleb128 .L1600-.LFB6071
	.uleb128 0
	.uleb128 .LEHB211-.LFB6071
	.uleb128 .LEHE211-.LEHB211
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB212-.LFB6071
	.uleb128 .LEHE212-.LEHB212
	.uleb128 .L1601-.LFB6071
	.uleb128 0
	.uleb128 .LEHB213-.LFB6071
	.uleb128 .LEHE213-.LEHB213
	.uleb128 .L1602-.LFB6071
	.uleb128 0
	.uleb128 .LEHB214-.LFB6071
	.uleb128 .LEHE214-.LEHB214
	.uleb128 .L1603-.LFB6071
	.uleb128 0
	.uleb128 .LEHB215-.LFB6071
	.uleb128 .LEHE215-.LEHB215
	.uleb128 .L1604-.LFB6071
	.uleb128 0
	.uleb128 .LEHB216-.LFB6071
	.uleb128 .LEHE216-.LEHB216
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB217-.LFB6071
	.uleb128 .LEHE217-.LEHB217
	.uleb128 .L1605-.LFB6071
	.uleb128 0
	.uleb128 .LEHB218-.LFB6071
	.uleb128 .LEHE218-.LEHB218
	.uleb128 .L1606-.LFB6071
	.uleb128 0
	.uleb128 .LEHB219-.LFB6071
	.uleb128 .LEHE219-.LEHB219
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB220-.LFB6071
	.uleb128 .LEHE220-.LEHB220
	.uleb128 .L1607-.LFB6071
	.uleb128 0
	.uleb128 .LEHB221-.LFB6071
	.uleb128 .LEHE221-.LEHB221
	.uleb128 .L1608-.LFB6071
	.uleb128 0
	.uleb128 .LEHB222-.LFB6071
	.uleb128 .LEHE222-.LEHB222
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB223-.LFB6071
	.uleb128 .LEHE223-.LEHB223
	.uleb128 .L1609-.LFB6071
	.uleb128 0
	.uleb128 .LEHB224-.LFB6071
	.uleb128 .LEHE224-.LEHB224
	.uleb128 .L1610-.LFB6071
	.uleb128 0
	.uleb128 .LEHB225-.LFB6071
	.uleb128 .LEHE225-.LEHB225
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB226-.LFB6071
	.uleb128 .LEHE226-.LEHB226
	.uleb128 .L1611-.LFB6071
	.uleb128 0
	.uleb128 .LEHB227-.LFB6071
	.uleb128 .LEHE227-.LEHB227
	.uleb128 .L1612-.LFB6071
	.uleb128 0
	.uleb128 .LEHB228-.LFB6071
	.uleb128 .LEHE228-.LEHB228
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB229-.LFB6071
	.uleb128 .LEHE229-.LEHB229
	.uleb128 .L1613-.LFB6071
	.uleb128 0
	.uleb128 .LEHB230-.LFB6071
	.uleb128 .LEHE230-.LEHB230
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB231-.LFB6071
	.uleb128 .LEHE231-.LEHB231
	.uleb128 .L1614-.LFB6071
	.uleb128 0
	.uleb128 .LEHB232-.LFB6071
	.uleb128 .LEHE232-.LEHB232
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB233-.LFB6071
	.uleb128 .LEHE233-.LEHB233
	.uleb128 .L1615-.LFB6071
	.uleb128 0
	.uleb128 .LEHB234-.LFB6071
	.uleb128 .LEHE234-.LEHB234
	.uleb128 .L1616-.LFB6071
	.uleb128 0
	.uleb128 .LEHB235-.LFB6071
	.uleb128 .LEHE235-.LEHB235
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB236-.LFB6071
	.uleb128 .LEHE236-.LEHB236
	.uleb128 .L1617-.LFB6071
	.uleb128 0
	.uleb128 .LEHB237-.LFB6071
	.uleb128 .LEHE237-.LEHB237
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB238-.LFB6071
	.uleb128 .LEHE238-.LEHB238
	.uleb128 .L1618-.LFB6071
	.uleb128 0
	.uleb128 .LEHB239-.LFB6071
	.uleb128 .LEHE239-.LEHB239
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB240-.LFB6071
	.uleb128 .LEHE240-.LEHB240
	.uleb128 .L1619-.LFB6071
	.uleb128 0
	.uleb128 .LEHB241-.LFB6071
	.uleb128 .LEHE241-.LEHB241
	.uleb128 .L1620-.LFB6071
	.uleb128 0
	.uleb128 .LEHB242-.LFB6071
	.uleb128 .LEHE242-.LEHB242
	.uleb128 .L1621-.LFB6071
	.uleb128 0
	.uleb128 .LEHB243-.LFB6071
	.uleb128 .LEHE243-.LEHB243
	.uleb128 .L1622-.LFB6071
	.uleb128 0
	.uleb128 .LEHB244-.LFB6071
	.uleb128 .LEHE244-.LEHB244
	.uleb128 .L1623-.LFB6071
	.uleb128 0
	.uleb128 .LEHB245-.LFB6071
	.uleb128 .LEHE245-.LEHB245
	.uleb128 .L1624-.LFB6071
	.uleb128 0
	.uleb128 .LEHB246-.LFB6071
	.uleb128 .LEHE246-.LEHB246
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB247-.LFB6071
	.uleb128 .LEHE247-.LEHB247
	.uleb128 .L1625-.LFB6071
	.uleb128 0
	.uleb128 .LEHB248-.LFB6071
	.uleb128 .LEHE248-.LEHB248
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB249-.LFB6071
	.uleb128 .LEHE249-.LEHB249
	.uleb128 .L1626-.LFB6071
	.uleb128 0
	.uleb128 .LEHB250-.LFB6071
	.uleb128 .LEHE250-.LEHB250
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB251-.LFB6071
	.uleb128 .LEHE251-.LEHB251
	.uleb128 .L1627-.LFB6071
	.uleb128 0
	.uleb128 .LEHB252-.LFB6071
	.uleb128 .LEHE252-.LEHB252
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB253-.LFB6071
	.uleb128 .LEHE253-.LEHB253
	.uleb128 .L1628-.LFB6071
	.uleb128 0
	.uleb128 .LEHB254-.LFB6071
	.uleb128 .LEHE254-.LEHB254
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB255-.LFB6071
	.uleb128 .LEHE255-.LEHB255
	.uleb128 .L1629-.LFB6071
	.uleb128 0
	.uleb128 .LEHB256-.LFB6071
	.uleb128 .LEHE256-.LEHB256
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB257-.LFB6071
	.uleb128 .LEHE257-.LEHB257
	.uleb128 .L1630-.LFB6071
	.uleb128 0
	.uleb128 .LEHB258-.LFB6071
	.uleb128 .LEHE258-.LEHB258
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB259-.LFB6071
	.uleb128 .LEHE259-.LEHB259
	.uleb128 .L1631-.LFB6071
	.uleb128 0
	.uleb128 .LEHB260-.LFB6071
	.uleb128 .LEHE260-.LEHB260
	.uleb128 .L1632-.LFB6071
	.uleb128 0
	.uleb128 .LEHB261-.LFB6071
	.uleb128 .LEHE261-.LEHB261
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB262-.LFB6071
	.uleb128 .LEHE262-.LEHB262
	.uleb128 .L1633-.LFB6071
	.uleb128 0
	.uleb128 .LEHB263-.LFB6071
	.uleb128 .LEHE263-.LEHB263
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB264-.LFB6071
	.uleb128 .LEHE264-.LEHB264
	.uleb128 .L1634-.LFB6071
	.uleb128 0
	.uleb128 .LEHB265-.LFB6071
	.uleb128 .LEHE265-.LEHB265
	.uleb128 .L1635-.LFB6071
	.uleb128 0
	.uleb128 .LEHB266-.LFB6071
	.uleb128 .LEHE266-.LEHB266
	.uleb128 .L1636-.LFB6071
	.uleb128 0
	.uleb128 .LEHB267-.LFB6071
	.uleb128 .LEHE267-.LEHB267
	.uleb128 .L1637-.LFB6071
	.uleb128 0
	.uleb128 .LEHB268-.LFB6071
	.uleb128 .LEHE268-.LEHB268
	.uleb128 .L1638-.LFB6071
	.uleb128 0
	.uleb128 .LEHB269-.LFB6071
	.uleb128 .LEHE269-.LEHB269
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB270-.LFB6071
	.uleb128 .LEHE270-.LEHB270
	.uleb128 .L1639-.LFB6071
	.uleb128 0
	.uleb128 .LEHB271-.LFB6071
	.uleb128 .LEHE271-.LEHB271
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB272-.LFB6071
	.uleb128 .LEHE272-.LEHB272
	.uleb128 .L1643-.LFB6071
	.uleb128 0
	.uleb128 .LEHB273-.LFB6071
	.uleb128 .LEHE273-.LEHB273
	.uleb128 .L1640-.LFB6071
	.uleb128 0
	.uleb128 .LEHB274-.LFB6071
	.uleb128 .LEHE274-.LEHB274
	.uleb128 .L1641-.LFB6071
	.uleb128 0
	.uleb128 .LEHB275-.LFB6071
	.uleb128 .LEHE275-.LEHB275
	.uleb128 .L1682-.LFB6071
	.uleb128 0
	.uleb128 .LEHB276-.LFB6071
	.uleb128 .LEHE276-.LEHB276
	.uleb128 .L1683-.LFB6071
	.uleb128 0
	.uleb128 .LEHB277-.LFB6071
	.uleb128 .LEHE277-.LEHB277
	.uleb128 .L1641-.LFB6071
	.uleb128 0
	.uleb128 .LEHB278-.LFB6071
	.uleb128 .LEHE278-.LEHB278
	.uleb128 .L1684-.LFB6071
	.uleb128 0
	.uleb128 .LEHB279-.LFB6071
	.uleb128 .LEHE279-.LEHB279
	.uleb128 .L1685-.LFB6071
	.uleb128 0
	.uleb128 .LEHB280-.LFB6071
	.uleb128 .LEHE280-.LEHB280
	.uleb128 .L1641-.LFB6071
	.uleb128 0
	.uleb128 .LEHB281-.LFB6071
	.uleb128 .LEHE281-.LEHB281
	.uleb128 .L1643-.LFB6071
	.uleb128 0
	.uleb128 .LEHB282-.LFB6071
	.uleb128 .LEHE282-.LEHB282
	.uleb128 .L1644-.LFB6071
	.uleb128 0
	.uleb128 .LEHB283-.LFB6071
	.uleb128 .LEHE283-.LEHB283
	.uleb128 .L1645-.LFB6071
	.uleb128 0
	.uleb128 .LEHB284-.LFB6071
	.uleb128 .LEHE284-.LEHB284
	.uleb128 .L1646-.LFB6071
	.uleb128 0
	.uleb128 .LEHB285-.LFB6071
	.uleb128 .LEHE285-.LEHB285
	.uleb128 .L1647-.LFB6071
	.uleb128 0
	.uleb128 .LEHB286-.LFB6071
	.uleb128 .LEHE286-.LEHB286
	.uleb128 .L1645-.LFB6071
	.uleb128 0
	.uleb128 .LEHB287-.LFB6071
	.uleb128 .LEHE287-.LEHB287
	.uleb128 .L1648-.LFB6071
	.uleb128 0
	.uleb128 .LEHB288-.LFB6071
	.uleb128 .LEHE288-.LEHB288
	.uleb128 .L1649-.LFB6071
	.uleb128 0
	.uleb128 .LEHB289-.LFB6071
	.uleb128 .LEHE289-.LEHB289
	.uleb128 .L1650-.LFB6071
	.uleb128 0
	.uleb128 .LEHB290-.LFB6071
	.uleb128 .LEHE290-.LEHB290
	.uleb128 .L1645-.LFB6071
	.uleb128 0
	.uleb128 .LEHB291-.LFB6071
	.uleb128 .LEHE291-.LEHB291
	.uleb128 .L1651-.LFB6071
	.uleb128 0
	.uleb128 .LEHB292-.LFB6071
	.uleb128 .LEHE292-.LEHB292
	.uleb128 .L1645-.LFB6071
	.uleb128 0
	.uleb128 .LEHB293-.LFB6071
	.uleb128 .LEHE293-.LEHB293
	.uleb128 .L1652-.LFB6071
	.uleb128 0
	.uleb128 .LEHB294-.LFB6071
	.uleb128 .LEHE294-.LEHB294
	.uleb128 .L1653-.LFB6071
	.uleb128 0
	.uleb128 .LEHB295-.LFB6071
	.uleb128 .LEHE295-.LEHB295
	.uleb128 .L1654-.LFB6071
	.uleb128 0
	.uleb128 .LEHB296-.LFB6071
	.uleb128 .LEHE296-.LEHB296
	.uleb128 .L1655-.LFB6071
	.uleb128 0
	.uleb128 .LEHB297-.LFB6071
	.uleb128 .LEHE297-.LEHB297
	.uleb128 .L1656-.LFB6071
	.uleb128 0
	.uleb128 .LEHB298-.LFB6071
	.uleb128 .LEHE298-.LEHB298
	.uleb128 .L1641-.LFB6071
	.uleb128 0
	.uleb128 .LEHB299-.LFB6071
	.uleb128 .LEHE299-.LEHB299
	.uleb128 .L1642-.LFB6071
	.uleb128 0
	.uleb128 .LEHB300-.LFB6071
	.uleb128 .LEHE300-.LEHB300
	.uleb128 .L1645-.LFB6071
	.uleb128 0
	.uleb128 .LEHB301-.LFB6071
	.uleb128 .LEHE301-.LEHB301
	.uleb128 .L1641-.LFB6071
	.uleb128 0
	.uleb128 .LEHB302-.LFB6071
	.uleb128 .LEHE302-.LEHB302
	.uleb128 .L1642-.LFB6071
	.uleb128 0
	.uleb128 .LEHB303-.LFB6071
	.uleb128 .LEHE303-.LEHB303
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB304-.LFB6071
	.uleb128 .LEHE304-.LEHB304
	.uleb128 .L1678-.LFB6071
	.uleb128 0
	.uleb128 .LEHB305-.LFB6071
	.uleb128 .LEHE305-.LEHB305
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB306-.LFB6071
	.uleb128 .LEHE306-.LEHB306
	.uleb128 .L1675-.LFB6071
	.uleb128 0
	.uleb128 .LEHB307-.LFB6071
	.uleb128 .LEHE307-.LEHB307
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB308-.LFB6071
	.uleb128 .LEHE308-.LEHB308
	.uleb128 .L1661-.LFB6071
	.uleb128 0
	.uleb128 .LEHB309-.LFB6071
	.uleb128 .LEHE309-.LEHB309
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB310-.LFB6071
	.uleb128 .LEHE310-.LEHB310
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB311-.LFB6071
	.uleb128 .LEHE311-.LEHB311
	.uleb128 .L1669-.LFB6071
	.uleb128 0
	.uleb128 .LEHB312-.LFB6071
	.uleb128 .LEHE312-.LEHB312
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB313-.LFB6071
	.uleb128 .LEHE313-.LEHB313
	.uleb128 .L1665-.LFB6071
	.uleb128 0
	.uleb128 .LEHB314-.LFB6071
	.uleb128 .LEHE314-.LEHB314
	.uleb128 .L1536-.LFB6071
	.uleb128 0
	.uleb128 .LEHB315-.LFB6071
	.uleb128 .LEHE315-.LEHB315
	.uleb128 .L1672-.LFB6071
	.uleb128 0
	.uleb128 .LEHB316-.LFB6071
	.uleb128 .LEHE316-.LEHB316
	.uleb128 .L1536-.LFB6071
	.uleb128 0
.LLSDACSE6071:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align	2
	.word	_ZTINSt10filesystem7__cxx1116filesystem_errorE(TARGET2)
.LLSDATT6071:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
