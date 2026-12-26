# exit: 0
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
	.file	"charsets.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0:
	.fnstart
.LFB2003:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	subs	r4, r2, r1
	mov	r6, r1
	.pad #8
	sub	sp, sp, #8
	mov	r5, r0
	cmp	r4, #15
	str	r4, [sp, #4]
	bhi	.L12
	ldr	r0, [r0]
	cmp	r4, #1
	bne	.L4
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [r0]
	movs	r3, #0
	ldr	r4, [sp, #4]
	ldr	r0, [r5]
	str	r4, [r5, #4]
	strb	r3, [r0, r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L4:
	cbnz	r4, .L3
	movs	r3, #0
	str	r4, [r5, #4]
	strb	r3, [r0, r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L12:
	movs	r2, #0
	add	r1, sp, #4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj(PLT)
	ldr	r3, [sp, #4]
	str	r3, [r5, #8]
	str	r0, [r5]
.L3:
	mov	r2, r4
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r4, [sp, #4]
	ldr	r0, [r5]
	movs	r3, #0
	str	r4, [r5, #4]
	strb	r3, [r0, r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.str1.4,"aMS",%progbits,1
	.align	2
.LC48:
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
.LFB1726:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	add	r7, r0, #8
	.pad #12
	sub	sp, sp, #12
	str	r7, [r0]
	cbz	r1, .L23
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	cmp	r0, #15
	str	r0, [sp, #4]
	bhi	.L24
	cmp	r0, #1
	bne	.L17
	ldrb	r3, [r6]	@ zero_extendqisi2
	strb	r3, [r4, #8]
.L18:
	movs	r3, #0
	mov	r0, r4
	str	r5, [r4, #4]
	strb	r3, [r7, r5]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L17:
	cmp	r0, #0
	beq	.L18
	b	.L16
.L24:
	movs	r2, #0
	add	r1, sp, #4
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj(PLT)
	ldr	r3, [sp, #4]
	mov	r7, r0
	str	r3, [r4, #8]
	str	r0, [r4]
.L16:
	mov	r2, r5
	mov	r0, r7
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r5, [sp, #4]
	ldr	r7, [r4]
	b	.L18
.L23:
	ldr	r0, .L25
.LPIC0:
	add	r0, pc
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L26:
	.align	2
.L25:
	.word	.LC48-(.LPIC0+4)
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	.thumb_set _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC49:
	.ascii	"%s from %s: error %d\012\000"
	.align	2
.LC50:
	.ascii	"\000"
	.align	2
.LC51:
	.ascii	"basic_string::append\000"
	.align	2
.LC52:
	.ascii	"%s from %s: \000"
	.align	2
.LC53:
	.ascii	" (%d, left %zu, error %d)\012\000"
	.align	2
.LC54:
	.ascii	"%02x\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj, %function
_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj:
	.fnstart
.LFB1467:
	@ args = 4, pretend = 0, frame = 328
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	mov	r4, r3
	.pad #340
	sub	sp, sp, #340
	strd	r1, r2, [sp, #32]
	mov	r1, r2
	str	r0, [sp, #24]
	mov	r0, r5
.LEHB0:
	bl	iconv_open(PLT)
.LEHE0:
	str	r0, [sp, #12]
	adds	r0, r0, #1
	beq	.L47
	add	r8, sp, #56
	ldr	r3, [r4]
	str	r3, [sp, #40]
	add	r2, sp, #40
	ldr	r3, [r4, #4]
	add	r1, sp, #44
	movs	r4, #0
	str	r3, [sp, #44]
	str	r2, [sp, #20]
	add	r3, sp, #64
	str	r1, [sp, #16]
	add	r7, sp, #80
	str	r4, [r8, #4]
	add	r6, sp, #48
	strb	r4, [r8, #8]
	add	r10, sp, #52
	str	r3, [sp, #28]
	str	r3, [r8]
	bl	__errno_location(PLT)
	mov	fp, r0
.L32:
	movs	r3, #0
	str	r3, [fp]
	ldr	r3, [sp, #376]
	str	r10, [sp]
	ldrd	r2, r1, [sp, #16]
	str	r3, [r10]
	ldr	r0, [sp, #12]
	mov	r3, r6
	str	r7, [r6]
.LEHB1:
	bl	iconv(PLT)
	adds	r3, r0, #1
	ldr	r3, [r8, #4]
	ldr	r2, [r6]
	it	ne
	movne	r9, #0
	rsb	r3, r3, #1069547520
	mov	r5, r0
	add	r3, r3, #4177920
	sub	r2, r2, r7
	add	r3, r3, #16320
	it	eq
	ldreq	r9, [fp]
	adds	r3, r3, #63
	cmp	r2, r3
	bhi	.L48
	mov	r1, r7
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj(PLT)
	adds	r4, r4, #1
	cmp	r4, #49
	it	le
	cmple	r9, #7
	ite	eq
	moveq	r2, #1
	movne	r2, #0
	beq	.L32
	str	r10, [sp]
	mov	r4, #256
	ldr	r0, [sp, #12]
	mov	r3, r6
	mov	r1, r2
	str	r7, [r6]
	str	r4, [r10]
	bl	iconv(PLT)
	ldr	r2, [r6]
	mvn	r3, #-1073741824
	ldr	r1, [r8, #4]
	subs	r2, r2, r7
	subs	r3, r3, r1
	cmp	r2, r3
	bhi	.L49
	mov	r1, r7
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj(PLT)
	ldr	r0, [sp, #12]
	bl	iconv_close(PLT)
	ldr	r1, .L51
	movs	r0, #2
	ldrd	r2, r3, [sp, #32]
.LPIC5:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldrd	r4, r6, [r8]
	ldr	r7, .L51+4
	add	r6, r6, r4
.LPIC7:
	add	r7, pc
	cmp	r4, r6
	beq	.L37
.L36:
	ldrb	r2, [r4], #1	@ zero_extendqisi2
	mov	r1, r7
	movs	r0, #2
	bl	__printf_chk(PLT)
	cmp	r6, r4
	bne	.L36
.L37:
	ldr	r3, [sp, #16]
	mov	r2, r5
	ldr	r1, .L51+8
	movs	r0, #2
	str	r9, [sp]
.LPIC6:
	add	r1, pc
	ldr	r3, [r3]
	bl	__printf_chk(PLT)
	ldr	r2, [sp, #24]
	ldr	r3, [r8]
	add	r0, r2, #8
	ldr	r4, [r8, #4]
	str	r0, [r2]
	ldr	r2, [sp, #28]
	cmp	r3, r2
	beq	.L50
	ldr	r1, [sp, #24]
	ldr	r2, [r8, #8]
	str	r3, [r1]
	str	r2, [r1, #8]
.L39:
	ldr	r3, [sp, #24]
	str	r4, [r3, #4]
.L27:
	ldr	r0, [sp, #24]
	add	sp, sp, #340
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L50:
	ldr	r1, [sp, #28]
	adds	r2, r4, #1
	bl	memcpy(PLT)
	b	.L39
.L48:
	ldr	r0, .L51+12
.LPIC3:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE1:
.L47:
	bl	__errno_location(PLT)
	ldr	r1, .L51+16
	ldr	r0, [r0]
	ldrd	r2, r3, [sp, #32]
	str	r0, [sp]
.LPIC1:
	add	r1, pc
	movs	r0, #2
.LEHB2:
	bl	__printf_chk(PLT)
	ldr	r1, .L51+20
	ldr	r0, [sp, #24]
	add	r2, sp, #80
.LPIC2:
	add	r1, pc
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE2:
	b	.L27
.L49:
	ldr	r0, .L51+24
.LPIC4:
	add	r0, pc
.LEHB3:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE3:
.L42:
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB4:
	bl	__cxa_end_cleanup(PLT)
.LEHE4:
.L52:
	.align	2
.L51:
	.word	.LC52-(.LPIC5+4)
	.word	.LC54-(.LPIC7+4)
	.word	.LC53-(.LPIC6+4)
	.word	.LC51-(.LPIC3+4)
	.word	.LC49-(.LPIC1+4)
	.word	.LC50-(.LPIC2+4)
	.word	.LC51-(.LPIC4+4)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA1467:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1467-.LLSDACSB1467
.LLSDACSB1467:
	.uleb128 .LEHB0-.LFB1467
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB1467
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L42-.LFB1467
	.uleb128 0
	.uleb128 .LEHB2-.LFB1467
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB1467
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L42-.LFB1467
	.uleb128 0
	.uleb128 .LEHB4-.LFB1467
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
.LLSDACSE1467:
	.text
	.fnend
	.size	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj, .-_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
	.section	.rodata.str1.4
	.align	2
.LC55:
	.ascii	"//TRANSLIT\000"
	.align	2
.LC13:
	.ascii	"ISO-2022-KR\000"
	.align	2
.LC27:
	.ascii	"IBM1390\000"
	.align	2
.LC58:
	.ascii	"UTF-8\000"
	.align	2
.LC59:
	.ascii	"IBM13\000"
	.align	2
.LC60:
	.ascii	"ISO-2022-CN\000"
	.align	2
.LC61:
	.ascii	"\202\000"
	.align	2
.LC0:
	.ascii	"SJIS\000"
	.align	2
.LC62:
	.ascii	"a\377b\000"
	.align	2
.LC63:
	.ascii	"a\244 b\244\242\000"
	.align	2
.LC2:
	.ascii	"EUC-JP\000"
	.align	2
.LC64:
	.ascii	"UTF-8//IGNORE\000"
	.align	2
.LC65:
	.ascii	"\2010\2010\2249\3323\000"
	.align	2
.LC16:
	.ascii	"GB18030\000"
	.align	2
.LC66:
	.ascii	"\346\227\245\000"
	.align	2
.LC67:
	.ascii	"ASCII\000"
	.align	2
.LC68:
	.ascii	"EUC-XX\000"
	.align	2
.LC70:
	.ascii	"%s %d\012\000"
	.align	2
.LC71:
	.ascii	"\303\204pfel, \303\226l f\303\274r 5 \342\202\254 \342"
	.ascii	"\200\223 \342\200\236Stra\303\237e\342\200\234 \303"
	.ascii	"\205 \303\246 \302\275 \342\200\246\000"
	.align	2
.LC72:
	.ascii	"ASCII//TRANSLIT\000"
	.align	2
.LC73:
	.ascii	"\353\267\201 \342\221\240 \343\216\217\000"
	.align	2
.LC74:
	.ascii	"EUC-KR//TRANSLIT\000"
	.align	2
.LC75:
	.ascii	"\345\211\245\345\244\264 \342\200\230x\342\200\231\000"
	.align	2
.LC76:
	.ascii	"SJIS//TRANSLIT\000"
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
.LFB1470:
	@ args = 0, pretend = 0, frame = 304
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #124
	ldr	r4, .L134
	.pad #316
	sub	sp, sp, #316
	add	r3, sp, #188
.LPIC12:
	add	r4, pc
	mov	r1, r4
	mov	r0, r3
	str	r3, [sp, #20]
	bl	memcpy(PLT)
	ldr	r2, .L134+4
	add	r3, sp, #156
	mov	r5, r3
	adds	r4, r4, #124
.LPIC14:
	add	r2, pc
	str	r2, [sp, #16]
	ldr	r2, .L134+8
	add	fp, sp, #92
	str	r3, [sp, #52]
	ldr	r3, .L134+12
.LPIC8:
	add	r2, pc
	str	r2, [sp, #24]
	ldr	r2, .L134+16
.LPIC10:
	add	r3, pc
	str	r3, [sp, #40]
	adds	r3, r3, #10
.LPIC15:
	add	r2, pc
	str	r3, [sp, #44]
	str	r2, [sp, #28]
	add	r2, sp, #184
	str	r2, [sp, #32]
	add	r2, sp, #308
	str	r2, [sp, #48]
	add	r2, sp, #84
	str	r2, [sp, #12]
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r4, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
.L70:
	ldr	r3, [sp, #32]
	ldr	r8, [sp, #52]
	ldr	r4, [r3, #4]!
	str	r3, [sp, #32]
	b	.L69
.L132:
	ldr	r1, [sp, #28]
	mov	r0, r4
	bl	strcmp(PLT)
	cmp	r0, #0
	beq	.L54
	ldrd	r1, r2, [sp, #40]
	str	fp, [sp, #84]
.L55:
	ldr	r5, [sp, #12]
	mov	r0, r5
.LEHB5:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0(PLT)
.LEHE5:
	mov	r0, r4
	bl	strlen(PLT)
	movs	r2, #0
	str	r0, [sp]
	mov	r3, r4
	mov	r1, r2
	mov	r0, r5
.LEHB6:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj(PLT)
.LEHE6:
	mov	r7, r0
	add	r5, sp, #116
	str	r5, [sp, #108]
	mov	r6, r0
	ldr	r2, [r0, #4]
	ldr	r3, [r7], #8
	cmp	r3, r7
	beq	.L128
	str	r3, [sp, #108]
	ldr	r3, [r0, #8]
	str	r3, [sp, #116]
.L57:
	ldr	r3, [r6, #4]
	str	r3, [sp, #112]
	movs	r3, #0
	str	r7, [r6]
	add	r7, sp, #140
	strb	r3, [r6, #8]
	str	r3, [r6, #4]
	add	r6, sp, #132
	ldr	r10, [sp, #108]
	str	r7, [sp, #132]
	cmp	r9, #0
	beq	.L129
	mov	r0, r9
	bl	strlen(PLT)
	mov	r1, r9
	add	r2, r9, r0
	mov	r0, r6
.LEHB7:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0(PLT)
.LEHE7:
	ldr	r2, .L134+20
	mov	r1, r10
	add	r10, sp, #60
	movs	r3, #200
.LPIC17:
	add	r2, pc
	str	r3, [sp]
	mov	r0, r10
	mov	r3, r6
.LEHB8:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE8:
	ldr	r0, [sp, #132]
	cmp	r0, r7
	beq	.L59
	ldr	r1, [sp, #140]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L59:
	ldr	r0, [sp, #108]
	cmp	r0, r5
	beq	.L60
	ldr	r1, [sp, #116]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L60:
	ldr	r0, [sp, #84]
	cmp	r0, fp
	beq	.L61
	ldr	r1, [sp, #92]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L61:
	ldrd	r3, r9, [sp, #60]
	str	r3, [sp, #8]
	cmp	r9, #0
	beq	.L62
	ldr	r1, .L134+24
	movs	r2, #5
	mov	r0, r4
.LPIC18:
	add	r1, pc
	bl	strncmp(PLT)
	cbz	r0, .L62
	ldr	r1, .L134+28
	movs	r2, #11
	mov	r0, r4
.LPIC19:
	add	r1, pc
	bl	strncmp(PLT)
	cmp	r0, #0
	bne	.L130
.L62:
	ldr	r0, [sp, #60]
	add	r3, sp, #68
	cmp	r0, r3
	beq	.L68
	ldr	r1, [sp, #68]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L68:
	ldr	r3, [sp, #20]
	cmp	r8, r3
	beq	.L131
.L69:
	ldr	r1, [sp, #16]
	mov	r0, r4
	ldr	r9, [r8], #4
	bl	strcmp(PLT)
	cmp	r0, #0
	bne	.L132
.L54:
	ldr	r1, [sp, #24]
	str	fp, [sp, #84]
	mov	r2, r1
	b	.L55
.L128:
	adds	r2, r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	memcpy(PLT)
	b	.L57
.L131:
	ldr	r3, [sp, #32]
	ldr	r2, [sp, #48]
	cmp	r3, r2
	bne	.L70
	ldr	r8, [sp, #12]
	add	r3, sp, #108
	ldr	r1, .L134+32
	mov	r0, r3
	mov	r2, r8
	mov	fp, r3
.LPIC21:
	add	r1, pc
	str	r3, [sp, #36]
.LEHB9:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE9:
	ldr	r2, .L134+36
	ldr	r1, .L134+40
	movs	r3, #200
.LPIC22:
	add	r2, pc
	str	r3, [sp]
.LPIC23:
	add	r1, pc
	mov	r3, fp
	mov	r0, r6
.LEHB10:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE10:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L134+44
	mov	r2, r8
	mov	r0, fp
.LPIC24:
	add	r1, pc
.LEHB11:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE11:
	ldr	r2, .L134+48
	ldr	r1, .L134+52
	movs	r3, #200
.LPIC25:
	add	r2, pc
	str	r3, [sp]
.LPIC26:
	add	r1, pc
	mov	r3, fp
	mov	r0, r6
.LEHB12:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE12:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L134+56
	mov	r2, r8
	mov	r0, fp
.LPIC27:
	add	r1, pc
.LEHB13:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE13:
	ldr	r2, .L134+60
	ldr	r1, .L134+64
	movs	r3, #200
.LPIC28:
	add	r2, pc
	str	r3, [sp]
.LPIC29:
	add	r1, pc
	mov	r3, fp
	mov	r0, r6
.LEHB14:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE14:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L134+68
	mov	r2, r8
	mov	r0, fp
.LPIC30:
	add	r1, pc
.LEHB15:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE15:
	ldr	r2, .L134+72
	ldr	r1, .L134+76
	movs	r3, #200
.LPIC31:
	add	r2, pc
	str	r3, [sp]
.LPIC32:
	add	r1, pc
	mov	r3, fp
	mov	r0, r6
.LEHB16:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE16:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L134+80
	mov	r2, r8
	mov	r0, fp
.LPIC33:
	add	r1, pc
.LEHB17:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE17:
	ldr	r2, .L134+84
	ldr	r1, .L134+88
	movs	r3, #200
.LPIC34:
	add	r2, pc
	str	r3, [sp]
.LPIC35:
	add	r1, pc
	mov	r3, fp
	mov	r0, r6
.LEHB18:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE18:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L134+92
	mov	r2, r8
	mov	r0, fp
.LPIC36:
	add	r1, pc
.LEHB19:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE19:
	ldr	r2, .L134+96
	ldr	r1, .L134+100
	movs	r3, #200
.LPIC37:
	add	r2, pc
	str	r3, [sp]
.LPIC38:
	add	r1, pc
	mov	r3, fp
	mov	r0, r6
.LEHB20:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE20:
	mov	r0, r6
	ldr	r10, .L134+104
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	ip, .L134+108
	ldr	r3, .L134+112
.LPIC41:
	add	r10, pc
.LPIC39:
	add	ip, pc
	ldr	r9, .L134+116
	add	ip, ip, #156
.LPIC40:
	add	r3, pc
	str	r3, [sp, #8]
.LPIC45:
	add	r9, pc
	ldr	r3, .L134+120
	mov	lr, r8
	add	r4, sp, #80
	add	r8, sp, #104
.LPIC43:
	add	r3, pc
	str	r3, [sp, #16]
	add	r3, r10, #53
	str	r3, [sp, #12]
	add	r3, r9, #11
	str	r3, [sp, #20]
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	lr!, {r0, r1, r2, r3}
	str	r9, [sp, #24]
	ldm	ip, {r0, r1}
	stm	lr, {r0, r1}
.L77:
	ldr	r9, [r4, #4]!
	movs	r0, #6
	mov	r1, r9
	bl	setlocale(PLT)
	subs	r3, r0, #0
	it	ne
	movne	r3, #1
	ldr	r1, [sp, #8]
	mov	r2, r9
	movs	r0, #2
.LEHB21:
	bl	__printf_chk(PLT)
	ldr	r2, [sp, #12]
	mov	r1, r10
	mov	r0, fp
	str	r5, [sp, #108]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0(PLT)
.LEHE21:
	ldr	r1, .L134+124
	movs	r3, #200
	ldr	r2, [sp, #16]
	mov	r0, r6
	str	r3, [sp]
.LPIC44:
	add	r1, pc
	mov	r3, fp
.LEHB22:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE22:
	ldr	r0, [sp, #132]
	cmp	r0, r7
	beq	.L71
	ldr	r1, [sp, #140]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L71:
	ldr	r0, [sp, #108]
	cmp	r0, r5
	beq	.L72
	ldr	r1, [sp, #116]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L72:
	ldrd	r2, r1, [sp, #20]
	mov	r0, fp
	str	r5, [sp, #108]
.LEHB23:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0(PLT)
.LEHE23:
	ldr	r2, .L134+128
	movs	r3, #200
	ldr	r1, .L134+132
	mov	r0, r6
	str	r3, [sp]
.LPIC47:
	add	r2, pc
.LPIC48:
	add	r1, pc
	mov	r3, fp
.LEHB24:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE24:
	ldr	r0, [sp, #132]
	cmp	r0, r7
	beq	.L73
	ldr	r1, [sp, #140]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L73:
	ldr	r0, [sp, #108]
	cmp	r0, r5
	beq	.L74
	ldr	r1, [sp, #116]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L74:
	ldr	r1, .L134+136
	mov	r0, fp
	str	r5, [sp, #108]
.LPIC49:
	add	r1, pc
	add	r2, r1, #14
.LEHB25:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0(PLT)
.LEHE25:
	ldr	r2, .L134+140
	ldr	r1, .L134+144
	movs	r3, #200
.LPIC51:
	add	r2, pc
	str	r3, [sp]
.LPIC52:
	add	r1, pc
	mov	r3, fp
	mov	r0, r6
.LEHB26:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE26:
	ldr	r0, [sp, #132]
	cmp	r0, r7
	beq	.L75
	ldr	r1, [sp, #140]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L75:
	ldr	r0, [sp, #108]
	cmp	r0, r5
	beq	.L76
	ldr	r1, [sp, #116]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L76:
	cmp	r8, r4
	bne	.L77
	movs	r0, #0
	add	sp, sp, #316
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L130:
	add	r3, sp, #108
	cmp	r9, #15
	str	r5, [sp, #108]
	str	r9, [sp, #132]
	str	r3, [sp, #36]
	bhi	.L133
	cmp	r9, #1
	bne	.L92
	ldr	r3, [sp, #8]
	mov	r2, r5
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [sp, #116]
.L65:
	ldr	r1, .L134+148
	movs	r3, #0
	str	r9, [sp, #112]
	mov	r0, r6
	strb	r3, [r2, r9]
.LPIC20:
	add	r1, pc
	movs	r3, #7
	mov	r2, r4
	str	r3, [sp]
	ldr	r3, [sp, #36]
.LEHB27:
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj(PLT)
.LEHE27:
	ldr	r0, [sp, #132]
	cmp	r0, r7
	beq	.L66
	ldr	r1, [sp, #140]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L66:
	ldr	r0, [sp, #108]
	cmp	r0, r5
	beq	.L62
	ldr	r1, [sp, #116]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
	b	.L62
.L133:
	movs	r2, #0
	mov	r1, r6
	mov	r0, r3
.LEHB28:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj(PLT)
.LEHE28:
	ldr	r3, [sp, #132]
	str	r0, [sp, #108]
	str	r3, [sp, #116]
.L64:
	mov	r2, r9
	ldr	r1, [sp, #8]
	bl	memcpy(PLT)
	ldr	r9, [sp, #132]
	ldr	r2, [sp, #108]
	b	.L65
.L92:
	mov	r0, r5
	b	.L64
.L129:
	ldr	r0, .L134+152
.LPIC16:
	add	r0, pc
.LEHB29:
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.LEHE29:
.L94:
.L79:
	add	r0, sp, #108
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L80:
	ldr	r0, [sp, #12]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB30:
	bl	__cxa_end_cleanup(PLT)
.L93:
	b	.L80
.L96:
	b	.L82
.L97:
	ldr	r0, [sp, #36]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L82:
	mov	r0, r10
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.L106:
.L127:
	ldr	r0, [sp, #36]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE30:
.L105:
	b	.L127
.L104:
	b	.L127
.L103:
	b	.L127
.L102:
	b	.L127
.L101:
	b	.L127
.L100:
	b	.L127
.L99:
	b	.L127
.L98:
	b	.L127
.L95:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L79
.L135:
	.align	2
.L134:
	.word	.LANCHOR0-(.LPIC12+4)
	.word	.LC13-(.LPIC14+4)
	.word	.LC50-(.LPIC8+4)
	.word	.LC55-(.LPIC10+4)
	.word	.LC27-(.LPIC15+4)
	.word	.LC58-(.LPIC17+4)
	.word	.LC59-(.LPIC18+4)
	.word	.LC60-(.LPIC19+4)
	.word	.LC61-(.LPIC21+4)
	.word	.LC0-(.LPIC22+4)
	.word	.LC58-(.LPIC23+4)
	.word	.LC62-(.LPIC24+4)
	.word	.LC0-(.LPIC25+4)
	.word	.LC58-(.LPIC26+4)
	.word	.LC63-(.LPIC27+4)
	.word	.LC2-(.LPIC28+4)
	.word	.LC64-(.LPIC29+4)
	.word	.LC65-(.LPIC30+4)
	.word	.LC16-(.LPIC31+4)
	.word	.LC58-(.LPIC32+4)
	.word	.LC66-(.LPIC33+4)
	.word	.LC58-(.LPIC34+4)
	.word	.LC67-(.LPIC35+4)
	.word	.LC50-(.LPIC36+4)
	.word	.LC58-(.LPIC37+4)
	.word	.LC68-(.LPIC38+4)
	.word	.LC71-(.LPIC41+4)
	.word	.LANCHOR0-(.LPIC39+4)
	.word	.LC70-(.LPIC40+4)
	.word	.LC73-(.LPIC45+4)
	.word	.LC58-(.LPIC43+4)
	.word	.LC72-(.LPIC44+4)
	.word	.LC58-(.LPIC47+4)
	.word	.LC74-(.LPIC48+4)
	.word	.LC75-(.LPIC49+4)
	.word	.LC58-(.LPIC51+4)
	.word	.LC76-(.LPIC52+4)
	.word	.LC58-(.LPIC20+4)
	.word	.LC48-(.LPIC16+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA1470:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1470-.LLSDACSB1470
.LLSDACSB1470:
	.uleb128 .LEHB5-.LFB1470
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB6-.LFB1470
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L93-.LFB1470
	.uleb128 0
	.uleb128 .LEHB7-.LFB1470
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L94-.LFB1470
	.uleb128 0
	.uleb128 .LEHB8-.LFB1470
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L95-.LFB1470
	.uleb128 0
	.uleb128 .LEHB9-.LFB1470
	.uleb128 .LEHE9-.LEHB9
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB10-.LFB1470
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L98-.LFB1470
	.uleb128 0
	.uleb128 .LEHB11-.LFB1470
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB1470
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L99-.LFB1470
	.uleb128 0
	.uleb128 .LEHB13-.LFB1470
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB14-.LFB1470
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L100-.LFB1470
	.uleb128 0
	.uleb128 .LEHB15-.LFB1470
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB16-.LFB1470
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L101-.LFB1470
	.uleb128 0
	.uleb128 .LEHB17-.LFB1470
	.uleb128 .LEHE17-.LEHB17
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB18-.LFB1470
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L102-.LFB1470
	.uleb128 0
	.uleb128 .LEHB19-.LFB1470
	.uleb128 .LEHE19-.LEHB19
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB20-.LFB1470
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L103-.LFB1470
	.uleb128 0
	.uleb128 .LEHB21-.LFB1470
	.uleb128 .LEHE21-.LEHB21
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB22-.LFB1470
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L104-.LFB1470
	.uleb128 0
	.uleb128 .LEHB23-.LFB1470
	.uleb128 .LEHE23-.LEHB23
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB24-.LFB1470
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L105-.LFB1470
	.uleb128 0
	.uleb128 .LEHB25-.LFB1470
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB26-.LFB1470
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L106-.LFB1470
	.uleb128 0
	.uleb128 .LEHB27-.LFB1470
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L97-.LFB1470
	.uleb128 0
	.uleb128 .LEHB28-.LFB1470
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L96-.LFB1470
	.uleb128 0
	.uleb128 .LEHB29-.LFB1470
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L94-.LFB1470
	.uleb128 0
	.uleb128 .LEHB30-.LFB1470
	.uleb128 .LEHE30-.LEHB30
	.uleb128 0
	.uleb128 0
.LLSDACSE1470:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC41:
	.ascii	"C\000"
	.align	2
.LC42:
	.ascii	"de_DE.UTF-8\000"
	.align	2
.LC43:
	.ascii	"da_DK.UTF-8\000"
	.align	2
.LC44:
	.ascii	"ja_JP.UTF-8\000"
	.align	2
.LC45:
	.ascii	"ko_KR.UTF-8\000"
	.align	2
.LC46:
	.ascii	"tr_TR.UTF-8\000"
	.align	2
.LC32:
	.ascii	"A\303\251~1\\\000"
	.align	2
.LC33:
	.ascii	"\346\227\245\346\234\254\350\252\236\343\203\206\343"
	.ascii	"\202\255\343\202\271\343\203\210\343\200\201\357\276"
	.ascii	"\203\357\275\275\357\276\204\000"
	.align	2
.LC34:
	.ascii	"\355\225\234\352\265\255\354\226\264 \352\260\200\352"
	.ascii	"\260\201\355\236\243\000"
	.align	2
.LC35:
	.ascii	"\347\256\200\344\275\223\344\270\255\346\226\207\000"
	.align	2
.LC36:
	.ascii	"\347\271\201\351\253\224\344\270\255\346\226\207\357"
	.ascii	"\274\214\350\207\272\347\201\243\000"
	.align	2
.LC37:
	.ascii	"Ti\341\272\277ng Vi\341\273\207t\000"
	.align	2
.LC38:
	.ascii	"\327\251\326\270\327\201\327\234\327\225\326\271\327"
	.ascii	"\235\000"
	.align	2
.LC39:
	.ascii	"\320\237\321\200\320\270\320\262\320\265\321\202\000"
	.align	2
.LC1:
	.ascii	"CP932\000"
	.align	2
.LC3:
	.ascii	"EUC-JP-MS\000"
	.align	2
.LC4:
	.ascii	"ISO-2022-JP\000"
	.align	2
.LC5:
	.ascii	"ISO-2022-JP-2\000"
	.align	2
.LC6:
	.ascii	"ISO-2022-JP-3\000"
	.align	2
.LC7:
	.ascii	"EUC-JISX0213\000"
	.align	2
.LC8:
	.ascii	"SHIFT_JISX0213\000"
	.align	2
.LC9:
	.ascii	"EUC-KR\000"
	.align	2
.LC10:
	.ascii	"UHC\000"
	.align	2
.LC11:
	.ascii	"CP949\000"
	.align	2
.LC12:
	.ascii	"JOHAB\000"
	.align	2
.LC14:
	.ascii	"GB2312\000"
	.align	2
.LC15:
	.ascii	"GBK\000"
	.align	2
.LC17:
	.ascii	"BIG5\000"
	.align	2
.LC18:
	.ascii	"BIG5-HKSCS\000"
	.align	2
.LC19:
	.ascii	"EUC-TW\000"
	.align	2
.LC20:
	.ascii	"ISO-2022-CN-EXT\000"
	.align	2
.LC21:
	.ascii	"UTF-7\000"
	.align	2
.LC22:
	.ascii	"UTF-7-IMAP\000"
	.align	2
.LC23:
	.ascii	"CP1255\000"
	.align	2
.LC24:
	.ascii	"CP1258\000"
	.align	2
.LC25:
	.ascii	"TCVN\000"
	.align	2
.LC26:
	.ascii	"IBM037\000"
	.align	2
.LC28:
	.ascii	"ISO_6937\000"
	.align	2
.LC29:
	.ascii	"MACINTOSH\000"
	.align	2
.LC30:
	.ascii	"KOI8-R\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
.LC56:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
.LC57:
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
.LC69:
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
