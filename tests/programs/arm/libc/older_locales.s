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
	.file	"older_locales.cpp"
	.text
	.syntax unified
	.globl _ZSt21ios_base_library_initv
	.thumb
	.syntax unified
	.section	.text._ZNK1PIwE16do_decimal_pointEv,"axG",%progbits,_ZNK1PIwE16do_decimal_pointEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK1PIwE16do_decimal_pointEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK1PIwE16do_decimal_pointEv, %function
_ZNK1PIwE16do_decimal_pointEv:
	.fnstart
.LFB14920:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #44
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNK1PIwE16do_decimal_pointEv, .-_ZNK1PIwE16do_decimal_pointEv
	.section	.text._ZNK1PIwE16do_thousands_sepEv,"axG",%progbits,_ZNK1PIwE16do_thousands_sepEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK1PIwE16do_thousands_sepEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK1PIwE16do_thousands_sepEv, %function
_ZNK1PIwE16do_thousands_sepEv:
	.fnstart
.LFB14921:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #39
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNK1PIwE16do_thousands_sepEv, .-_ZNK1PIwE16do_thousands_sepEv
	.section	.text._ZNK1PIcE16do_decimal_pointEv,"axG",%progbits,_ZNK1PIcE16do_decimal_pointEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK1PIcE16do_decimal_pointEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK1PIcE16do_decimal_pointEv, %function
_ZNK1PIcE16do_decimal_pointEv:
	.fnstart
.LFB14925:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #44
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNK1PIcE16do_decimal_pointEv, .-_ZNK1PIcE16do_decimal_pointEv
	.section	.text._ZNK1PIcE16do_thousands_sepEv,"axG",%progbits,_ZNK1PIcE16do_thousands_sepEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK1PIcE16do_thousands_sepEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK1PIcE16do_thousands_sepEv, %function
_ZNK1PIcE16do_thousands_sepEv:
	.fnstart
.LFB14926:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #39
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNK1PIcE16do_thousands_sepEv, .-_ZNK1PIcE16do_thousands_sepEv
	.section	.text._ZN1PIcED2Ev,"axG",%progbits,_ZN1PIcED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN1PIcED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN1PIcED2Ev, %function
_ZN1PIcED2Ev:
	.fnstart
.LFB14745:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L8
	ldr	r2, .L8+4
.LPIC0:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt8numpunctIcED2Ev(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L9:
	.align	2
.L8:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC0+4)
	.word	_ZTV1PIcE(GOT)
	.cantunwind
	.fnend
	.size	_ZN1PIcED2Ev, .-_ZN1PIcED2Ev
	.weak	_ZN1PIcED1Ev
	.thumb_set _ZN1PIcED1Ev,_ZN1PIcED2Ev
	.section	.text._ZN1PIcED0Ev,"axG",%progbits,_ZN1PIcED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN1PIcED0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN1PIcED0Ev, %function
_ZN1PIcED0Ev:
	.fnstart
.LFB14747:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L12
	ldr	r2, .L12+4
.LPIC1:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt8numpunctIcED2Ev(PLT)
	mov	r0, r4
	movs	r1, #12
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L13:
	.align	2
.L12:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC1+4)
	.word	_ZTV1PIcE(GOT)
	.cantunwind
	.fnend
	.size	_ZN1PIcED0Ev, .-_ZN1PIcED0Ev
	.section	.text._ZN1PIwED2Ev,"axG",%progbits,_ZN1PIwED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN1PIwED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN1PIwED2Ev, %function
_ZN1PIwED2Ev:
	.fnstart
.LFB14741:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L16
	ldr	r2, .L16+4
.LPIC2:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt8numpunctIwED2Ev(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L17:
	.align	2
.L16:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	_ZTV1PIwE(GOT)
	.cantunwind
	.fnend
	.size	_ZN1PIwED2Ev, .-_ZN1PIwED2Ev
	.weak	_ZN1PIwED1Ev
	.thumb_set _ZN1PIwED1Ev,_ZN1PIwED2Ev
	.section	.text._ZN1PIwED0Ev,"axG",%progbits,_ZN1PIwED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN1PIwED0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN1PIwED0Ev, %function
_ZN1PIwED0Ev:
	.fnstart
.LFB14743:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L20
	ldr	r2, .L20+4
.LPIC3:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt8numpunctIwED2Ev(PLT)
	mov	r0, r4
	movs	r1, #12
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L21:
	.align	2
.L20:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC3+4)
	.word	_ZTV1PIwE(GOT)
	.cantunwind
	.fnend
	.size	_ZN1PIwED0Ev, .-_ZN1PIwED0Ev
	.section	.text._ZNK2Up10do_compareEPKcS1_S1_S1_,"axG",%progbits,_ZNK2Up10do_compareEPKcS1_S1_S1_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK2Up10do_compareEPKcS1_S1_S1_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK2Up10do_compareEPKcS1_S1_S1_, %function
_ZNK2Up10do_compareEPKcS1_S1_S1_:
	.fnstart
.LFB12106:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	.pad #8
	sub	sp, sp, #8
	ldr	r4, [sp, #16]
	str	r4, [sp]
	bl	_ZNKSt7collateIcE10do_compareEPKcS2_S2_S2_(PLT)
	rsbs	r0, r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.fnend
	.size	_ZNK2Up10do_compareEPKcS1_S1_S1_, .-_ZNK2Up10do_compareEPKcS1_S1_S1_
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSo6sentryD2Ev.isra.0, %function
_ZNSo6sentryD2Ev.isra.0:
	.fnstart
.LFB15324:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	ldr	r3, [r0, #4]
	ldr	r2, [r3]
	ldr	r4, [r2, #-12]
	add	r4, r4, r3
	ldr	r3, [r4, #12]
	lsls	r3, r3, #18
	bpl	.L24
	mov	r5, r0
	bl	_ZSt18uncaught_exceptionv(PLT)
	cbnz	r0, .L24
	ldr	r0, [r4, #120]
	cbz	r0, .L24
	ldr	r3, [r0]
	ldr	r3, [r3, #24]
	blx	r3
	adds	r0, r0, #1
	beq	.L32
.L24:
	pop	{r3, r4, r5, pc}
.L32:
	ldr	r0, [r5, #4]
	ldr	r3, [r0]
	ldr	r3, [r3, #-12]
	add	r0, r0, r3
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate(PLT)
	pop	{r3, r4, r5, pc}
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA15324:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE15324-.LLSDACSB15324
.LLSDACSB15324:
.LLSDACSE15324:
	.text
	.fnend
	.size	_ZNSo6sentryD2Ev.isra.0, .-_ZNSo6sentryD2Ev.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0, %function
_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0:
	.fnstart
.LFB15326:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r1, #-12]
	b	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	.cantunwind
	.fnend
	.size	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0, .-_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0
	.section	.text._ZN2UpD0Ev,"axG",%progbits,_ZN2UpD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN2UpD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN2UpD0Ev, %function
_ZN2UpD0Ev:
	.fnstart
.LFB14751:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L36
	ldr	r2, .L36+4
.LPIC4:
	add	r3, pc
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0], #8
	bl	_ZNSt6locale5facet19_S_destroy_c_localeERP15__locale_struct(PLT)
	mov	r0, r4
	bl	_ZNSt6locale5facetD2Ev(PLT)
	mov	r0, r4
	movs	r1, #12
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L37:
	.align	2
.L36:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC4+4)
	.word	_ZTVSt7collateIcE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA14751:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14751-.LLSDACSB14751
.LLSDACSB14751:
.LLSDACSE14751:
	.section	.text._ZN2UpD0Ev,"axG",%progbits,_ZN2UpD5Ev,comdat
	.fnend
	.size	_ZN2UpD0Ev, .-_ZN2UpD0Ev
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0, %function
_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0:
	.fnstart
.LFB15329:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L46
	ldr	r3, .L46+4
.LPIC5:
	add	r2, pc
	ldr	r3, [r2, r3]
	cmp	r0, r3
	bne	.L45
.L38:
	bx	lr
.L45:
	ldr	r3, .L46+8
	ldr	r3, [r2, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L41
	ldr	r3, [r0, #8]
	subs	r2, r3, #1
	str	r2, [r0, #8]
.L42:
	cmp	r3, #0
	bgt	.L38
	ldr	r1, [r0, #4]
	adds	r1, r1, #13
	b	_ZdlPvj(PLT)
.L41:
	add	r2, r0, #8
	dmb	ish
.L44:
	ldrex	r3, [r2]
	subs	r1, r3, #1
	strex	ip, r1, [r2]
	cmp	ip, #0
	bne	.L44
	dmb	ish
	b	.L42
.L47:
	.align	2
.L46:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC5+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0, .-_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"basic_string::_S_create\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0, %function
_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0:
	.fnstart
.LFB15332:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movw	r3, #65532
	movt	r3, 16383
	cmp	r0, r3
	push	{r4, lr}
	.save {r4, lr}
	bhi	.L55
	mov	r4, r0
	cmp	r0, r1
	bls	.L54
	lsls	r2, r1, #1
	cmp	r0, r2
	it	cc
	movcc	r4, r2
	add	r2, r4, #29
	cmp	r2, #4096
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	cmp	r1, r4
	it	cs
	movcs	r0, #0
	cbz	r0, .L54
	add	r4, r4, #4096
	ubfx	r2, r2, #0, #12
	subs	r4, r4, r2
	cmp	r4, r3
	it	cs
	movcs	r4, r3
.L54:
	add	r0, r4, #13
	bl	_Znwj(PLT)
	movs	r2, #0
	strd	r4, r2, [r0, #4]
	pop	{r4, pc}
.L55:
	ldr	r0, .L56
.LPIC6:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L57:
	.align	2
.L56:
	.word	.LC0-(.LPIC6+4)
	.fnend
	.size	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0, .-_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0
	.section	.text._ZN2UpD2Ev,"axG",%progbits,_ZN2UpD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN2UpD2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN2UpD2Ev, %function
_ZN2UpD2Ev:
	.fnstart
.LFB14749:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L60
	ldr	r2, .L60+4
.LPIC7:
	add	r3, pc
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0], #8
	bl	_ZNSt6locale5facet19_S_destroy_c_localeERP15__locale_struct(PLT)
	mov	r0, r4
	bl	_ZNSt6locale5facetD2Ev(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L61:
	.align	2
.L60:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC7+4)
	.word	_ZTVSt7collateIcE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA14749:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14749-.LLSDACSB14749
.LLSDACSB14749:
.LLSDACSE14749:
	.section	.text._ZN2UpD2Ev,"axG",%progbits,_ZN2UpD5Ev,comdat
	.fnend
	.size	_ZN2UpD2Ev, .-_ZN2UpD2Ev
	.weak	_ZN2UpD1Ev
	.thumb_set _ZN2UpD1Ev,_ZN2UpD2Ev
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0, %function
_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0:
	.fnstart
.LFB15335:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	subs	r7, r7, r0
	mov	r5, r0
	movs	r1, #0
	mov	r0, r7
	ldr	r6, .L68
	bl	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0(PLT)
	cmp	r7, #1
.LPIC8:
	add	r6, pc
	mov	r4, r0
	add	r3, r0, #12
	itt	eq
	ldrbeq	r2, [r5]	@ zero_extendqisi2
	strbeq	r2, [r0, #12]
	beq	.L64
	mov	r0, r3
	mov	r1, r5
	mov	r2, r7
	bl	memcpy(PLT)
	mov	r3, r0
.L64:
	ldr	r5, .L68+4
	ldr	r5, [r6, r5]
	cmp	r4, r5
	bne	.L67
	mov	r0, r3
	pop	{r3, r4, r5, r6, r7, pc}
.L67:
	adds	r1, r4, r7
	movs	r2, #0
	str	r7, [r4]
	mov	r0, r3
	str	r2, [r4, #8]
	strb	r2, [r1, #12]
	pop	{r3, r4, r5, r6, r7, pc}
.L69:
	.align	2
.L68:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC8+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.fnend
	.size	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0, .-_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
	.section	.rodata._ZNK1PIwE11do_groupingEv.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"\003\000"
	.section	.text._ZNK1PIwE11do_groupingEv,"axG",%progbits,_ZNK1PIwE11do_groupingEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK1PIwE11do_groupingEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK1PIwE11do_groupingEv, %function
_ZNK1PIwE11do_groupingEv:
	.fnstart
.LFB14922:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L72
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
.LPIC9:
	add	r3, pc
	adds	r1, r3, #1
	mov	r0, r3
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
	mov	r3, r0
	mov	r0, r4
	str	r3, [r4]
	pop	{r4, pc}
.L73:
	.align	2
.L72:
	.word	.LC1-(.LPIC9+4)
	.fnend
	.size	_ZNK1PIwE11do_groupingEv, .-_ZNK1PIwE11do_groupingEv
	.section	.text._ZNK1PIcE11do_groupingEv,"axG",%progbits,_ZNK1PIcE11do_groupingEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK1PIcE11do_groupingEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK1PIcE11do_groupingEv, %function
_ZNK1PIcE11do_groupingEv:
	.fnstart
.LFB14927:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L76
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
.LPIC11:
	add	r3, pc
	adds	r1, r3, #1
	mov	r0, r3
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
	mov	r3, r0
	mov	r0, r4
	str	r3, [r4]
	pop	{r4, pc}
.L77:
	.align	2
.L76:
	.word	.LC1-(.LPIC11+4)
	.fnend
	.size	_ZNK1PIcE11do_groupingEv, .-_ZNK1PIcE11do_groupingEv
	.section	.text._ZNK1PIcE11do_truenameEv,"axG",%progbits,_ZNK1PIcE11do_truenameEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK1PIcE11do_truenameEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK1PIcE11do_truenameEv, %function
_ZNK1PIcE11do_truenameEv:
	.fnstart
.LFB14928:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	movs	r0, #16
	bl	_Znwj(PLT)
	ldr	r4, .L81
	add	r1, r0, #12
	ldr	r3, .L81+4
.LPIC13:
	add	r4, pc
	movs	r7, #3
	movs	r6, #0
	movw	r2, #31097
	movt	r2, 121
	strd	r7, r6, [r0, #4]
	strh	r2, [r0, #12]	@ unaligned
	strb	r2, [r1, #2]
	ldr	r3, [r4, r3]
	str	r1, [r5]
	cmp	r0, r3
	itt	ne
	strbne	r6, [r0, #15]
	strne	r7, [r0]
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L82:
	.align	2
.L81:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC13+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.fnend
	.size	_ZNK1PIcE11do_truenameEv, .-_ZNK1PIcE11do_truenameEv
	.section	.text._ZNK1PIwE11do_truenameEv,"axG",%progbits,_ZNK1PIwE11do_truenameEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK1PIwE11do_truenameEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK1PIwE11do_truenameEv, %function
_ZNK1PIwE11do_truenameEv:
	.fnstart
.LFB14923:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	.save {r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	movs	r0, #28
	bl	_Znwj(PLT)
	movs	r7, #3
	add	r8, r0, #12
	mov	r4, r0
	mov	r9, #0
	mov	r2, r7
	strd	r7, r9, [r0, #4]
	movs	r1, #121
	mov	r0, r8
	ldr	r5, .L86
	bl	wmemset(PLT)
	ldr	r3, .L86+4
.LPIC14:
	add	r5, pc
	mov	r0, r6
	ldr	r3, [r5, r3]
	str	r8, [r6]
	cmp	r4, r3
	ittt	ne
	strne	r9, [r4, #8]
	strne	r7, [r4]
	strne	r9, [r4, #24]
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L87:
	.align	2
.L86:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC14+4)
	.word	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT)
	.fnend
	.size	_ZNK1PIwE11do_truenameEv, .-_ZNK1PIwE11do_truenameEv
	.section	.text._ZNSt6locale5_Impl19_M_remove_referenceEv,"axG",%progbits,_ZNSt6locale5_Impl19_M_remove_referenceEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6locale5_Impl19_M_remove_referenceEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6locale5_Impl19_M_remove_referenceEv, %function
_ZNSt6locale5_Impl19_M_remove_referenceEv:
	.fnstart
.LFB3532:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L95
	ldr	r2, .L95+4
.LPIC15:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L89
	ldr	r3, [r0]
	subs	r2, r3, #1
	cmp	r3, #1
	str	r2, [r0]
	beq	.L94
.L88:
	pop	{r4, pc}
.L89:
	dmb	ish
.L92:
	ldrex	r3, [r4]
	subs	r2, r3, #1
	strex	r1, r2, [r4]
	cmp	r1, #0
	bne	.L92
	cmp	r3, #1
	dmb	ish
	bne	.L88
.L94:
	mov	r0, r4
	bl	_ZNSt6locale5_ImplD1Ev(PLT)
	mov	r0, r4
	movs	r1, #20
	pop	{r4, lr}
	b	_ZdlPvj(PLT)
.L96:
	.align	2
.L95:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC15+4)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt6locale5_Impl19_M_remove_referenceEv, .-_ZNSt6locale5_Impl19_M_remove_referenceEv
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEED2Ev,"axG",%progbits,_ZNSbIwSt11char_traitsIwESaIwEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, %function
_ZNSbIwSt11char_traitsIwESaIwEED2Ev:
	.fnstart
.LFB12370:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L106
	ldr	r3, .L106+4
.LPIC16:
	add	r2, pc
	push	{r4, lr}
	ldr	r1, [r0]
	mov	r4, r0
	ldr	r3, [r2, r3]
	sub	r0, r1, #12
	cmp	r0, r3
	bne	.L105
.L99:
	mov	r0, r4
	pop	{r4, pc}
.L105:
	ldr	r3, .L106+8
	ldr	r3, [r2, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L100
	ldr	r3, [r1, #-4]
	subs	r2, r3, #1
	str	r2, [r1, #-4]
.L101:
	cmp	r3, #0
	bgt	.L99
	ldr	r1, [r1, #-8]
	adds	r1, r1, #4
	lsls	r1, r1, #2
	bl	_ZdlPvj(PLT)
	b	.L99
.L100:
	subs	r2, r1, #4
	dmb	ish
.L103:
	ldrex	r3, [r2]
	add	ip, r3, #-1
	strex	lr, ip, [r2]
	cmp	lr, #0
	bne	.L103
	dmb	ish
	b	.L101
.L107:
	.align	2
.L106:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC16+4)
	.word	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, .-_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.weak	_ZNSbIwSt11char_traitsIwESaIwEED1Ev
	.thumb_set _ZNSbIwSt11char_traitsIwESaIwEED1Ev,_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.section	.rodata._ZNSsC2ISaIcEEEPKcRKS0_.str1.4,"aMS",%progbits,1
	.align	2
.LC2:
	.ascii	"basic_string::_S_construct null not valid\000"
	.section	.text._ZNSsC2ISaIcEEEPKcRKS0_,"axG",%progbits,_ZNSsC5ISaIcEEEPKcRKS0_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSsC2ISaIcEEEPKcRKS0_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSsC2ISaIcEEEPKcRKS0_, %function
_ZNSsC2ISaIcEEEPKcRKS0_:
	.fnstart
.LFB12429:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	ldr	r6, .L114
.LPIC17:
	add	r6, pc
	cbz	r1, .L109
	mov	r4, r1
	mov	r5, r0
	mov	r0, r1
	bl	strlen(PLT)
	adds	r1, r4, r0
	cmp	r4, r1
	bne	.L113
	ldr	r3, .L114+4
	ldr	r0, [r6, r3]
	adds	r0, r0, #12
	str	r0, [r5]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L113:
	mov	r0, r4
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
	str	r0, [r5]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L109:
	ldr	r0, .L114+8
.LPIC18:
	add	r0, pc
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L115:
	.align	2
.L114:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC17+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	.LC2-(.LPIC18+4)
	.fnend
	.size	_ZNSsC2ISaIcEEEPKcRKS0_, .-_ZNSsC2ISaIcEEEPKcRKS0_
	.weak	_ZNSsC1ISaIcEEEPKcRKS0_
	.thumb_set _ZNSsC1ISaIcEEEPKcRKS0_,_ZNSsC2ISaIcEEEPKcRKS0_
	.section	.text._ZNSs4swapERSs,"axG",%progbits,_ZNSs4swapERSs,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSs4swapERSs
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs4swapERSs, %function
_ZNSs4swapERSs:
	.fnstart
.LFB12951:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	push	{r4}
	ldr	r2, [r3, #-4]
	cmp	r2, #0
	itt	lt
	movlt	r2, #0
	strlt	r2, [r3, #-4]
	ldr	r2, [r1]
	ldr	r4, [r2, #-4]
	cmp	r4, #0
	itt	lt
	movlt	r4, #0
	strlt	r4, [r2, #-4]
	str	r2, [r0]
	ldr	r4, [sp], #4
	str	r3, [r1]
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSs4swapERSs, .-_ZNSs4swapERSs
	.section	.text._ZNSt6localeC2I1PIcEEERKS_PT_,"axG",%progbits,_ZNSt6localeC5I1PIcEEERKS_PT_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6localeC2I1PIcEEERKS_PT_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6localeC2I1PIcEEERKS_PT_, %function
_ZNSt6localeC2I1PIcEEERKS_PT_:
	.fnstart
.LFB12990:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r5, r1
	ldr	r7, .L134
	.pad #12
	sub	sp, sp, #12
	mov	r4, r0
	movs	r0, #20
	mov	r6, r2
.LEHB0:
	bl	_Znwj(PLT)
.LEHE0:
	ldr	r1, [r5]
	movs	r2, #1
.LPIC19:
	add	r7, pc
	mov	r5, r0
.LEHB1:
	bl	_ZNSt6locale5_ImplC1ERKS0_j(PLT)
.LEHE1:
	ldr	r3, .L134+4
	mov	r2, r6
	str	r5, [r4]
	mov	r0, r5
	ldr	r3, [r7, r3]
	str	r3, [sp, #4]
	mov	r1, r3
.LEHB2:
	bl	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE(PLT)
.LEHE2:
	ldr	r3, [r4]
	ldr	r3, [r3, #16]
	ldr	r0, [r3]
	cbz	r0, .L122
	bl	_ZdaPv(PLT)
	ldr	r3, [r4]
	ldr	r3, [r3, #16]
.L122:
	movs	r2, #0
	mov	r0, r4
	str	r2, [r3]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L126:
	movs	r1, #20
	mov	r0, r5
	bl	_ZdlPvj(PLT)
.LEHB3:
	bl	__cxa_end_cleanup(PLT)
.LEHE3:
.L127:
	bl	__cxa_begin_catch(PLT)
	ldr	r0, [r4]
	bl	_ZNSt6locale5_Impl19_M_remove_referenceEv(PLT)
.LEHB4:
	bl	__cxa_rethrow(PLT)
.LEHE4:
.L128:
	bl	__cxa_end_catch(PLT)
.LEHB5:
	bl	__cxa_end_cleanup(PLT)
.LEHE5:
.L135:
	.align	2
.L134:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC19+4)
	.word	_ZNSt8numpunctIcE2idE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA12990:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT12990-.LLSDATTD12990
.LLSDATTD12990:
	.byte	0x1
	.uleb128 .LLSDACSE12990-.LLSDACSB12990
.LLSDACSB12990:
	.uleb128 .LEHB0-.LFB12990
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB12990
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L126-.LFB12990
	.uleb128 0
	.uleb128 .LEHB2-.LFB12990
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L127-.LFB12990
	.uleb128 0x1
	.uleb128 .LEHB3-.LFB12990
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB12990
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L128-.LFB12990
	.uleb128 0
	.uleb128 .LEHB5-.LFB12990
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
.LLSDACSE12990:
	.byte	0x1
	.byte	0
	.align	2
	.word	0
.LLSDATT12990:
	.section	.text._ZNSt6localeC2I1PIcEEERKS_PT_,"axG",%progbits,_ZNSt6localeC5I1PIcEEERKS_PT_,comdat
	.fnend
	.size	_ZNSt6localeC2I1PIcEEERKS_PT_, .-_ZNSt6localeC2I1PIcEEERKS_PT_
	.weak	_ZNSt6localeC1I1PIcEEERKS_PT_
	.thumb_set _ZNSt6localeC1I1PIcEEERKS_PT_,_ZNSt6localeC2I1PIcEEERKS_PT_
	.section	.text._ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED2Ev,"axG",%progbits,_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED2Ev, %function
_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED2Ev:
	.fnstart
.LFB12998:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, .L145
	ldr	r2, .L145+4
.LPIC20:
	add	r5, pc
	ldr	r3, .L145+8
	ldr	r1, [r0, #36]
	ldr	r2, [r5, r2]
	adds	r2, r2, #8
	str	r2, [r0]
	sub	r0, r1, #12
	ldr	r3, [r5, r3]
	cmp	r0, r3
	bne	.L144
.L138:
	ldr	r3, .L145+12
	mov	r0, r4
	ldr	r3, [r5, r3]
	adds	r3, r3, #8
	str	r3, [r0], #28
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L144:
	ldr	r3, .L145+16
	ldr	r3, [r5, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L139
	ldr	r3, [r1, #-4]
	subs	r2, r3, #1
	str	r2, [r1, #-4]
.L140:
	cmp	r3, #0
	bgt	.L138
	ldr	r1, [r1, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L138
.L139:
	subs	r2, r1, #4
	dmb	ish
.L142:
	ldrex	r3, [r2]
	add	ip, r3, #-1
	strex	lr, ip, [r2]
	cmp	lr, #0
	bne	.L142
	dmb	ish
	b	.L140
.L146:
	.align	2
.L145:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC20+4)
	.word	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED2Ev, .-_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED2Ev
	.weak	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED1Ev
	.thumb_set _ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED1Ev,_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED2Ev
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode.isra.0, %function
_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode.isra.0:
	.fnstart
.LFB15349:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r9, r0, #48
	mov	r4, r0
	.pad #28
	sub	sp, sp, #28
	ldr	r5, .L167
	mov	r0, r9
	mov	r7, r1
	mov	r8, r2
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L167+4
.LPIC21:
	add	r5, pc
	movs	r1, #0
	ldr	r3, [r5, r3]
	str	r3, [sp, #20]
	mov	r2, r3
	ldr	r3, .L167+8
	strh	r1, [r4, #164]	@ movhi
	adds	r2, r2, #8
	strd	r1, r1, [r4, #168]
	strd	r1, r1, [r4, #176]
	str	r2, [r4, #48]
	str	r1, [r4, #160]
	ldr	r3, [r5, r3]
	ldrd	r6, r3, [r3, #4]
	str	r3, [sp, #12]
	str	r6, [r4]
	mov	r2, r3
	ldr	r3, [r6, #-12]
	str	r2, [r4, r3]
	str	r1, [r4, #4]
	ldr	r0, [r6, #-12]
	add	r0, r0, r4
.LEHB6:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE6:
	orr	r3, r8, #8
	str	r3, [sp, #8]
	ldr	r3, .L167+12
	add	r1, r4, #36
	ldr	r2, .L167+16
	add	r10, r4, #8
	ldr	r3, [r5, r3]
	str	r1, [sp, #4]
	movs	r1, #0
	add	r0, r3, #12
	adds	r3, r3, #32
	str	r0, [r4]
	str	r3, [r4, #48]
	ldr	r0, [sp, #4]
	ldr	r3, [r5, r2]
	str	r3, [sp, #16]
	strd	r1, r1, [r4, #12]
	adds	r3, r3, #8
	strd	r1, r1, [r4, #20]
	strd	r1, r1, [r4, #28]
	str	r3, [r4, #8]
	bl	_ZNSt6localeC1Ev(PLT)
	ldr	r3, .L167+20
	ldr	fp, [r7]
	movs	r1, #0
	ldr	r3, [r5, r3]
	ldr	r8, [fp, #-12]
	adds	r3, r3, #8
	str	r1, [r4, #40]
	str	r3, [r4, #8]
	cmp	r8, #0
	beq	.L158
	mov	r0, r8
.LEHB7:
	bl	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0(PLT)
.LEHE7:
	cmp	r8, #1
	mov	r7, r0
	add	r3, r0, #12
	itt	eq
	ldrbeq	r2, [fp]	@ zero_extendqisi2
	strbeq	r2, [r0, #12]
	beq	.L150
	mov	r0, r3
	mov	r1, fp
	mov	r2, r8
	bl	memcpy(PLT)
	mov	r3, r0
.L150:
	ldr	r2, .L167+24
	ldr	r2, [r5, r2]
	cmp	r7, r2
	bne	.L166
.L148:
	ldr	r1, [sp, #8]
	mov	r0, r10
	str	r3, [r4, #44]
.LEHB8:
	bl	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEE17_M_stringbuf_initESt13_Ios_Openmode(PLT)
.LEHE8:
	mov	r1, r10
	mov	r0, r9
.LEHB9:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE9:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L158:
	ldr	r3, .L167+24
	ldr	r3, [r5, r3]
	adds	r3, r3, #12
	b	.L148
.L166:
	str	r8, [r7]
	add	r8, r8, r7
	movs	r2, #0
	str	r2, [r7, #8]
	strb	r2, [r8, #12]
	b	.L148
.L160:
	mov	r0, r10
	bl	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED1Ev(PLT)
.L155:
	ldr	r3, [r6, #-12]
	ldr	r2, [sp, #12]
	str	r6, [r4]
	str	r2, [r4, r3]
	movs	r3, #0
	str	r3, [r4, #4]
.L157:
	ldr	r3, [sp, #20]
	mov	r0, r9
	adds	r3, r3, #8
	str	r3, [r4, #48]
	bl	_ZNSt8ios_baseD2Ev(PLT)
.LEHB10:
	bl	__cxa_end_cleanup(PLT)
.LEHE10:
.L161:
.L154:
	ldr	r3, [sp, #16]
	ldr	r0, [sp, #4]
	adds	r3, r3, #8
	str	r3, [r4, #8]
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L155
.L162:
	ldr	r0, [r4, #44]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	b	.L154
.L159:
	b	.L157
.L168:
	.align	2
.L167:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC21+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTSt19basic_istringstreamIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZTVSt19basic_istringstreamIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.word	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA15349:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE15349-.LLSDACSB15349
.LLSDACSB15349:
	.uleb128 .LEHB6-.LFB15349
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L159-.LFB15349
	.uleb128 0
	.uleb128 .LEHB7-.LFB15349
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L161-.LFB15349
	.uleb128 0
	.uleb128 .LEHB8-.LFB15349
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L162-.LFB15349
	.uleb128 0
	.uleb128 .LEHB9-.LFB15349
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L160-.LFB15349
	.uleb128 0
	.uleb128 .LEHB10-.LFB15349
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
.LLSDACSE15349:
	.text
	.fnend
	.size	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode.isra.0, .-_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode.isra.0
	.section	.text._ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED0Ev,"axG",%progbits,_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED0Ev, %function
_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED0Ev:
	.fnstart
.LFB13000:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, .L178
	ldr	r2, .L178+4
.LPIC22:
	add	r5, pc
	ldr	r3, .L178+8
	ldr	r1, [r0, #36]
	ldr	r2, [r5, r2]
	adds	r2, r2, #8
	str	r2, [r0]
	sub	r0, r1, #12
	ldr	r3, [r5, r3]
	cmp	r0, r3
	bne	.L177
.L171:
	ldr	r3, .L178+12
	mov	r0, r4
	ldr	r3, [r5, r3]
	adds	r3, r3, #8
	str	r3, [r0], #28
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r4
	movs	r1, #40
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L177:
	ldr	r3, .L178+16
	ldr	r3, [r5, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L172
	ldr	r3, [r1, #-4]
	subs	r2, r3, #1
	str	r2, [r1, #-4]
.L173:
	cmp	r3, #0
	bgt	.L171
	ldr	r1, [r1, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L171
.L172:
	subs	r2, r1, #4
	dmb	ish
.L175:
	ldrex	r3, [r2]
	add	ip, r3, #-1
	strex	lr, ip, [r2]
	cmp	lr, #0
	bne	.L175
	dmb	ish
	b	.L173
.L179:
	.align	2
.L178:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC22+4)
	.word	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED0Ev, .-_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED0Ev
	.section	.text._ZNSt6localeC2I1PIwEEERKS_PT_,"axG",%progbits,_ZNSt6localeC5I1PIwEEERKS_PT_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6localeC2I1PIwEEERKS_PT_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6localeC2I1PIwEEERKS_PT_, %function
_ZNSt6localeC2I1PIwEEERKS_PT_:
	.fnstart
.LFB13028:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r5, r1
	ldr	r7, .L193
	.pad #12
	sub	sp, sp, #12
	mov	r4, r0
	movs	r0, #20
	mov	r6, r2
.LEHB11:
	bl	_Znwj(PLT)
.LEHE11:
	ldr	r1, [r5]
	movs	r2, #1
.LPIC23:
	add	r7, pc
	mov	r5, r0
.LEHB12:
	bl	_ZNSt6locale5_ImplC1ERKS0_j(PLT)
.LEHE12:
	ldr	r3, .L193+4
	mov	r2, r6
	str	r5, [r4]
	mov	r0, r5
	ldr	r3, [r7, r3]
	str	r3, [sp, #4]
	mov	r1, r3
.LEHB13:
	bl	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE(PLT)
.LEHE13:
	ldr	r3, [r4]
	ldr	r3, [r3, #16]
	ldr	r0, [r3]
	cbz	r0, .L181
	bl	_ZdaPv(PLT)
	ldr	r3, [r4]
	ldr	r3, [r3, #16]
.L181:
	movs	r2, #0
	mov	r0, r4
	str	r2, [r3]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L185:
	movs	r1, #20
	mov	r0, r5
	bl	_ZdlPvj(PLT)
.LEHB14:
	bl	__cxa_end_cleanup(PLT)
.LEHE14:
.L186:
	bl	__cxa_begin_catch(PLT)
	ldr	r0, [r4]
	bl	_ZNSt6locale5_Impl19_M_remove_referenceEv(PLT)
.LEHB15:
	bl	__cxa_rethrow(PLT)
.LEHE15:
.L187:
	bl	__cxa_end_catch(PLT)
.LEHB16:
	bl	__cxa_end_cleanup(PLT)
.LEHE16:
.L194:
	.align	2
.L193:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC23+4)
	.word	_ZNSt8numpunctIwE2idE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA13028:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT13028-.LLSDATTD13028
.LLSDATTD13028:
	.byte	0x1
	.uleb128 .LLSDACSE13028-.LLSDACSB13028
.LLSDACSB13028:
	.uleb128 .LEHB11-.LFB13028
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB13028
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L185-.LFB13028
	.uleb128 0
	.uleb128 .LEHB13-.LFB13028
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L186-.LFB13028
	.uleb128 0x1
	.uleb128 .LEHB14-.LFB13028
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB13028
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L187-.LFB13028
	.uleb128 0
	.uleb128 .LEHB16-.LFB13028
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
.LLSDACSE13028:
	.byte	0x1
	.byte	0
	.align	2
	.word	0
.LLSDATT13028:
	.section	.text._ZNSt6localeC2I1PIwEEERKS_PT_,"axG",%progbits,_ZNSt6localeC5I1PIwEEERKS_PT_,comdat
	.fnend
	.size	_ZNSt6localeC2I1PIwEEERKS_PT_, .-_ZNSt6localeC2I1PIwEEERKS_PT_
	.weak	_ZNSt6localeC1I1PIwEEERKS_PT_
	.thumb_set _ZNSt6localeC1I1PIwEEERKS_PT_,_ZNSt6localeC2I1PIwEEERKS_PT_
	.section	.text._ZNSt6localeC2I2UpEERKS_PT_,"axG",%progbits,_ZNSt6localeC5I2UpEERKS_PT_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6localeC2I2UpEERKS_PT_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6localeC2I2UpEERKS_PT_, %function
_ZNSt6localeC2I2UpEERKS_PT_:
	.fnstart
.LFB13043:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r5, r1
	ldr	r7, .L208
	.pad #12
	sub	sp, sp, #12
	mov	r4, r0
	movs	r0, #20
	mov	r6, r2
.LEHB17:
	bl	_Znwj(PLT)
.LEHE17:
	ldr	r1, [r5]
	movs	r2, #1
.LPIC24:
	add	r7, pc
	mov	r5, r0
.LEHB18:
	bl	_ZNSt6locale5_ImplC1ERKS0_j(PLT)
.LEHE18:
	ldr	r3, .L208+4
	mov	r2, r6
	str	r5, [r4]
	mov	r0, r5
	ldr	r3, [r7, r3]
	str	r3, [sp, #4]
	mov	r1, r3
.LEHB19:
	bl	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE(PLT)
.LEHE19:
	ldr	r3, [r4]
	ldr	r3, [r3, #16]
	ldr	r0, [r3]
	cbz	r0, .L196
	bl	_ZdaPv(PLT)
	ldr	r3, [r4]
	ldr	r3, [r3, #16]
.L196:
	movs	r2, #0
	mov	r0, r4
	str	r2, [r3]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L200:
	movs	r1, #20
	mov	r0, r5
	bl	_ZdlPvj(PLT)
.LEHB20:
	bl	__cxa_end_cleanup(PLT)
.LEHE20:
.L201:
	bl	__cxa_begin_catch(PLT)
	ldr	r0, [r4]
	bl	_ZNSt6locale5_Impl19_M_remove_referenceEv(PLT)
.LEHB21:
	bl	__cxa_rethrow(PLT)
.LEHE21:
.L202:
	bl	__cxa_end_catch(PLT)
.LEHB22:
	bl	__cxa_end_cleanup(PLT)
.LEHE22:
.L209:
	.align	2
.L208:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC24+4)
	.word	_ZNSt7collateIcE2idE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA13043:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT13043-.LLSDATTD13043
.LLSDATTD13043:
	.byte	0x1
	.uleb128 .LLSDACSE13043-.LLSDACSB13043
.LLSDACSB13043:
	.uleb128 .LEHB17-.LFB13043
	.uleb128 .LEHE17-.LEHB17
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB18-.LFB13043
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L200-.LFB13043
	.uleb128 0
	.uleb128 .LEHB19-.LFB13043
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L201-.LFB13043
	.uleb128 0x1
	.uleb128 .LEHB20-.LFB13043
	.uleb128 .LEHE20-.LEHB20
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB21-.LFB13043
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L202-.LFB13043
	.uleb128 0
	.uleb128 .LEHB22-.LFB13043
	.uleb128 .LEHE22-.LEHB22
	.uleb128 0
	.uleb128 0
.LLSDACSE13043:
	.byte	0x1
	.byte	0
	.align	2
	.word	0
.LLSDATT13043:
	.section	.text._ZNSt6localeC2I2UpEERKS_PT_,"axG",%progbits,_ZNSt6localeC5I2UpEERKS_PT_,comdat
	.fnend
	.size	_ZNSt6localeC2I2UpEERKS_PT_, .-_ZNSt6localeC2I2UpEERKS_PT_
	.weak	_ZNSt6localeC1I2UpEERKS_PT_
	.thumb_set _ZNSt6localeC1I2UpEERKS_PT_,_ZNSt6localeC2I2UpEERKS_PT_
	.section	.text._ZNSt12_Vector_baseISsSaISsEED2Ev,"axG",%progbits,_ZNSt12_Vector_baseISsSaISsEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt12_Vector_baseISsSaISsEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt12_Vector_baseISsSaISsEED2Ev, %function
_ZNSt12_Vector_baseISsSaISsEED2Ev:
	.fnstart
.LFB13076:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	cbz	r0, .L211
	ldr	r1, [r4, #8]
	subs	r1, r1, r0
	bl	_ZdlPvj(PLT)
.L211:
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZNSt12_Vector_baseISsSaISsEED2Ev, .-_ZNSt12_Vector_baseISsSaISsEED2Ev
	.weak	_ZNSt12_Vector_baseISsSaISsEED1Ev
	.thumb_set _ZNSt12_Vector_baseISsSaISsEED1Ev,_ZNSt12_Vector_baseISsSaISsEED2Ev
	.section	.rodata._ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_.str1.4,"aMS",%progbits,1
	.align	2
.LC3:
	.ascii	"cannot create std::vector larger than max_size()\000"
	.section	.text._ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_,"axG",%progbits,_ZNSt6vectorISsSaISsEEC5ESt16initializer_listISsERKS0_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_, %function
_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_:
	.fnstart
.LFB13051:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	lsls	r4, r2, #2
	ldr	r8, .L256
	.pad #12
	sub	sp, sp, #12
	mov	r10, r0
	add	r3, sp, #8
.LPIC26:
	add	r8, pc
	add	r9, r1, r4
	stmdb	r3, {r1, r2}
	movs	r3, #0
	strd	r3, r3, [r0]
	str	r3, [r0, #8]
	movw	r3, #65532
	movt	r3, 32767
	cmp	r4, r3
	bhi	.L250
	cmp	r4, #0
	beq	.L218
	mov	r0, r4
	mov	r5, r1
.LEHB23:
	bl	_Znwj(PLT)
.LEHE23:
	add	r4, r4, r0
	mov	fp, r0
	mov	r6, r0
	cmp	r9, r5
	str	r0, [r10]
	str	r4, [r10, #8]
	beq	.L219
.L227:
	ldr	r4, [r5], #4
	sub	r2, r4, #12
	subs	r1, r4, #4
	ldr	r3, [r4, #-4]
	cmp	r3, #0
	blt	.L220
	ldr	r3, .L256+4
	ldr	r3, [r8, r3]
	cmp	r2, r3
	bne	.L251
	mov	r3, r4
.L254:
	cmp	r9, r5
	str	r3, [r6], #4
	bne	.L227
.L219:
	mov	r0, r10
	str	r6, [r10, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L220:
	ldrd	r0, r1, [r4, #-12]
.LEHB24:
	bl	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0(PLT)
.LEHE24:
	ldr	r2, [r4, #-12]
	mov	r7, r0
	add	r3, r0, #12
	cbz	r2, .L224
	cmp	r2, #1
	beq	.L252
	mov	r0, r3
	mov	r1, r4
	bl	memcpy(PLT)
	ldr	r2, [r4, #-12]
	mov	r3, r0
.L224:
	ldr	r1, .L256+4
	ldr	r1, [r8, r1]
	cmp	r7, r1
	bne	.L253
.L223:
	cmp	r9, r5
	str	r3, [r6], #4
	bne	.L227
	mov	r0, r10
	str	r6, [r10, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L252:
	ldr	r1, .L256+4
	ldrb	r2, [r4]	@ zero_extendqisi2
	strb	r2, [r0, #12]
	ldr	r1, [r8, r1]
	ldr	r2, [r4, #-12]
	cmp	r7, r1
	beq	.L223
.L253:
	str	r2, [r7]
	add	r2, r2, r7
	movs	r1, #0
	str	r1, [r7, #8]
	strb	r1, [r2, #12]
	b	.L223
.L251:
	ldr	r3, .L256+8
	ldr	r3, [r8, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L222
	ldr	r3, [r4, #-4]
	adds	r3, r3, #1
	str	r3, [r4, #-4]
	mov	r3, r4
	b	.L254
.L222:
	dmb	ish
.L248:
	ldrex	r3, [r1]
	adds	r3, r3, #1
	strex	r2, r3, [r1]
	cmp	r2, #0
	bne	.L248
	mov	r3, r4
	dmb	ish
	b	.L254
.L218:
	str	r4, [r0]
	mov	r6, r4
	str	r4, [r0, #8]
	mov	r0, r10
	str	r6, [r10, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L250:
	ldr	r0, .L256+12
.LPIC25:
	add	r0, pc
.LEHB25:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE25:
.L239:
.L237:
	mov	r0, r10
	bl	_ZNSt12_Vector_baseISsSaISsEED2Ev(PLT)
.LEHB26:
	bl	__cxa_end_cleanup(PLT)
.LEHE26:
.L241:
	bl	__cxa_begin_catch(PLT)
.L229:
	cmp	fp, r6
	beq	.L255
	ldr	r2, .L256+4
	ldr	r3, [fp], #4
	sub	r0, r3, #12
	ldr	r2, [r8, r2]
	cmp	r0, r2
	beq	.L229
	ldr	r2, .L256+8
	subs	r1, r3, #4
	ldr	r2, [r8, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L232
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L233:
	cmp	r2, #0
	bgt	.L229
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L229
.L255:
.LEHB27:
	bl	__cxa_rethrow(PLT)
.LEHE27:
.L240:
	bl	__cxa_end_catch(PLT)
	b	.L237
.L232:
	dmb	ish
.L247:
	ldrex	r2, [r1]
	subs	r4, r2, #1
	strex	r5, r4, [r1]
	cmp	r5, #0
	bne	.L247
	dmb	ish
	b	.L233
.L257:
	.align	2
.L256:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC26+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.word	.LC3-(.LPIC25+4)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA13051:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT13051-.LLSDATTD13051
.LLSDATTD13051:
	.byte	0x1
	.uleb128 .LLSDACSE13051-.LLSDACSB13051
.LLSDACSB13051:
	.uleb128 .LEHB23-.LFB13051
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L239-.LFB13051
	.uleb128 0
	.uleb128 .LEHB24-.LFB13051
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L241-.LFB13051
	.uleb128 0x1
	.uleb128 .LEHB25-.LFB13051
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L239-.LFB13051
	.uleb128 0
	.uleb128 .LEHB26-.LFB13051
	.uleb128 .LEHE26-.LEHB26
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB27-.LFB13051
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L240-.LFB13051
	.uleb128 0
.LLSDACSE13051:
	.byte	0x1
	.byte	0
	.align	2
	.word	0
.LLSDATT13051:
	.section	.text._ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_,"axG",%progbits,_ZNSt6vectorISsSaISsEEC5ESt16initializer_listISsERKS0_,comdat
	.fnend
	.size	_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_, .-_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_
	.weak	_ZNSt6vectorISsSaISsEEC1ESt16initializer_listISsERKS0_
	.thumb_set _ZNSt6vectorISsSaISsEEC1ESt16initializer_listISsERKS0_,_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorISsSaISsEED1Ev.isra.0, %function
_ZNSt6vectorISsSaISsEED1Ev.isra.0:
	.fnstart
.LFB15361:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r8, .L270
	ldrd	r4, r6, [r0]
.LPIC27:
	add	r8, pc
	cmp	r4, r6
	beq	.L259
	ldr	r3, .L270+4
	ldr	r5, [r8, r3]
.L265:
	ldr	r3, [r4], #4
	sub	r0, r3, #12
	cmp	r0, r5
	bne	.L269
.L261:
	cmp	r6, r4
	bne	.L265
.L259:
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, lr}
	b	_ZNSt12_Vector_baseISsSaISsEED2Ev(PLT)
.L269:
	ldr	r2, .L270+8
	ldr	r2, [r8, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L262
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L263:
	cmp	r2, #0
	bgt	.L261
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L261
.L262:
	subs	r1, r3, #4
	dmb	ish
.L267:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L267
	dmb	ish
	b	.L263
.L271:
	.align	2
.L270:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC27+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt6vectorISsSaISsEED1Ev.isra.0, .-_ZNSt6vectorISsSaISsEED1Ev.isra.0
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj,"axG",%progbits,_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj, %function
_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj:
	.fnstart
.LFB14239:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	mov	r0, r2
	subs	r4, r3, r0
	mov	r9, r3
	ldr	r5, [r7]
	add	fp, r0, r1
	ldr	r10, .L306
	.pad #12
	sub	sp, sp, #12
	mov	r2, r1
	ldr	r3, [r5, #-12]
.LPIC28:
	add	r10, pc
	add	r4, r4, r3
	sub	r8, r3, fp
	ldr	r3, [r5, #-8]
	cmp	r4, r3
	bhi	.L273
	ldr	r3, .L306+4
	ldr	r3, [r10, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L303
	ldr	r3, [r5, #-4]
	cmp	r3, #0
	ble	.L276
.L275:
	mvn	r1, #-268435456
	ldr	r3, [r5, #-8]
	cmp	r4, r1
	bcs	.L296
	cmp	r4, r3
	bhi	.L278
	adds	r3, r4, #4
	mov	r5, r4
	lsls	r3, r3, #2
	str	r3, [sp]
	b	.L279
.L273:
	mvn	r1, #-268435456
	cmp	r4, r1
	bcs	.L296
.L278:
	lsls	r5, r3, #1
	cmp	r5, r4
	it	cc
	movcc	r5, r4
	adds	r1, r5, #4
	lsls	r1, r1, #2
	str	r1, [sp]
	adds	r1, r1, #16
	cmp	r1, #4096
	it	hi
	cmphi	r5, r3
	bls	.L279
	ubfx	r1, r1, #0, #12
	movw	r3, #65534
	movt	r3, 4095
	rsb	r1, r1, #4096
	add	r5, r5, r1, lsr #2
	cmp	r5, r3
	it	cs
	movcs	r5, r3
	adds	r3, r5, #4
	lsls	r3, r3, #2
	str	r3, [sp]
.L279:
	ldr	r0, [sp]
	str	r2, [sp, #4]
	bl	_Znwj(PLT)
	ldr	r2, [sp, #4]
	movs	r3, #0
	str	r5, [r0, #4]
	mov	r6, r0
	ldr	r1, [r7]
	add	r5, r0, #12
	str	r3, [r0, #8]
	cbz	r2, .L281
	cmp	r2, #1
	bne	.L284
	ldr	r3, [r1]
	str	r3, [r0, #12]
.L281:
	cmp	r8, #0
	beq	.L286
	add	r3, r9, r2
	add	ip, r1, fp, lsl #2
	cmp	r8, #1
	lsl	r3, r3, #2
	add	r3, r3, #12
	add	r0, r6, r3
	bne	.L287
	ldr	r2, [r1, fp, lsl #2]
	str	r2, [r6, r3]
.L286:
	ldr	r3, .L306+8
	sub	r0, r1, #12
	ldr	r3, [r10, r3]
	cmp	r0, r3
	bne	.L304
.L290:
	str	r5, [r7]
.L283:
	cmp	r6, r3
	itttt	ne
	strne	r4, [r5, #-12]
	movne	r3, #0
	strne	r3, [r5, #-4]
	strne	r3, [r5, r4, lsl #2]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L303:
	ldr	r3, [r5, #-4]
	dmb	ish
	ldr	r5, [r7]
	cmp	r3, #0
	bgt	.L275
.L276:
	cmp	r8, #0
	it	ne
	cmpne	r9, r0
	beq	.L302
	add	r2, r2, r9
	add	r1, r5, fp, lsl #2
	cmp	r8, #1
	add	r0, r5, r2, lsl #2
	beq	.L305
	mov	r2, r8
	bl	wmemmove(PLT)
	ldr	r3, .L306+8
	ldr	r5, [r7]
	sub	r6, r5, #12
	ldr	r3, [r10, r3]
	b	.L283
.L287:
	ldr	r2, [sp]
	mov	r1, ip
	cmp	r3, r2
	ite	cs
	rsbcs	r3, r3, r3
	rsbcc	r3, r3, r2
	mov	r2, r8
	lsrs	r3, r3, #2
	bl	__wmemcpy_chk(PLT)
	ldr	r1, [r7]
	b	.L286
.L284:
	ldr	r3, [sp]
	mov	r0, r5
	str	r2, [sp, #4]
	subs	r3, r3, #12
	lsrs	r3, r3, #2
	bl	__wmemcpy_chk(PLT)
	ldr	r1, [r7]
	ldr	r2, [sp, #4]
	b	.L281
.L305:
	ldr	r3, [r5, fp, lsl #2]
	str	r3, [r5, r2, lsl #2]
.L302:
	ldr	r3, .L306+8
	sub	r6, r5, #12
	ldr	r3, [r10, r3]
	b	.L283
.L296:
	ldr	r0, .L306+12
.LPIC29:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L304:
	ldr	r2, .L306+4
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L291
	ldr	r2, [r1, #-4]
	add	ip, r2, #-1
	str	ip, [r1, #-4]
.L292:
	cmp	r2, #0
	bgt	.L290
	ldr	r1, [r1, #-8]
	str	r3, [sp]
	adds	r1, r1, #4
	lsls	r1, r1, #2
	bl	_ZdlPvj(PLT)
	ldr	r3, [sp]
	b	.L290
.L291:
	sub	ip, r1, #4
	dmb	ish
.L300:
	ldrex	r2, [ip]
	add	lr, r2, #-1
	strex	r8, lr, [ip]
	cmp	r8, #0
	bne	.L300
	dmb	ish
	b	.L292
.L307:
	.align	2
.L306:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC28+4)
	.word	__libc_single_threaded(GOT)
	.word	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT)
	.word	.LC0-(.LPIC29+4)
	.fnend
	.size	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj, .-_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE7_M_leakEv,"axG",%progbits,_ZNSbIwSt11char_traitsIwESaIwEE7_M_leakEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE7_M_leakEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSbIwSt11char_traitsIwESaIwEE7_M_leakEv, %function
_ZNSbIwSt11char_traitsIwESaIwEE7_M_leakEv:
	.fnstart
.LFB13617:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	ldr	r2, .L323
	ldr	r1, [r3, #-4]
.LPIC30:
	add	r2, pc
	cmp	r1, #0
	bge	.L321
.L318:
	bx	lr
.L321:
	ldr	r1, [r3, #-12]
	cmp	r1, #0
	beq	.L318
	ldr	r1, .L323+4
	ldr	r2, [r2, r1]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L322
	ldr	r2, [r3, #-4]
	cmp	r2, #0
	bgt	.L313
.L319:
	mov	r2, #-1
	str	r2, [r3, #-4]
	bx	lr
.L322:
	ldr	r3, [r3, #-4]
	dmb	ish
	cmp	r3, #0
	bgt	.L313
	ldr	r3, [r0]
	b	.L319
.L313:
	push	{lr}
	.save {lr}
	movs	r3, #0
	mov	r2, r3
	.pad #12
	sub	sp, sp, #12
	mov	r1, r3
	str	r0, [sp, #4]
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj(PLT)
	ldr	r0, [sp, #4]
	mov	r2, #-1
	ldr	r3, [r0]
	str	r2, [r3, #-4]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L324:
	.align	2
.L323:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC30+4)
	.word	__libc_single_threaded(GOT)
	.fnend
	.size	_ZNSbIwSt11char_traitsIwESaIwEE7_M_leakEv, .-_ZNSbIwSt11char_traitsIwESaIwEE7_M_leakEv
	.section	.text._ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_,"axG",%progbits,_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_, %function
_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_:
	.fnstart
.LFB14620:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r5, .L333
	ldr	r3, .L333+4
	.pad #20
	sub	sp, sp, #20
.LPIC31:
	add	r5, pc
	mov	r7, r1
	mov	r6, r2
	ldr	r3, [r5, r3]
	str	r3, [sp, #12]
	mov	r0, r3
	bl	_ZNKSt6locale2id5_M_idEv(PLT)
	ldr	r3, [r4]
	ldr	r3, [r3, #4]
	ldr	r0, [r3, r0, lsl #2]
	cbz	r0, .L326
	ldr	r4, .L333+8
	ldr	r3, [r6]
	ldr	r1, [r7]
	ldr	r6, [r5, r4]
	ldr	r4, [r0]
	ldr	r2, [r1, #-12]
	ldr	r5, [r4, #8]
	add	r2, r2, r1
	ldr	r4, [r3, #-12]
	cmp	r5, r6
	add	r4, r4, r3
	bne	.L332
	str	r4, [sp]
	bl	_ZNKSt7collateIcE10do_compareEPKcS2_S2_S2_(PLT)
	rsbs	r0, r0, #0
	lsrs	r0, r0, #31
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L332:
	str	r4, [sp]
	blx	r5
	lsrs	r0, r0, #31
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L326:
	bl	_ZSt16__throw_bad_castv(PLT)
.L334:
	.align	2
.L333:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC31+4)
	.word	_ZNSt7collateIcE2idE(GOT)
	.word	_ZNK2Up10do_compareEPKcS1_S1_S1_(GOT)
	.fnend
	.size	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_, .-_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"axG",%progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_, %function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_:
	.fnstart
.LFB14256:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	ip, .L368
	cmp	r0, r1
.LPIC32:
	add	ip, pc
	beq	.L363
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	adds	r5, r0, #4
	mov	r7, r0
	.pad #44
	sub	sp, sp, #44
	mov	r3, r1
	cmp	r1, r5
	beq	.L335
	ldr	r1, .L368+4
	mov	fp, r2
	add	r9, sp, #36
	add	r10, sp, #28
	add	r8, sp, #32
	ldr	r2, [ip, r1]
	str	r2, [sp]
	str	ip, [sp, #20]
	adds	r2, r2, #12
	strd	r2, r3, [sp, #4]
.L356:
	mov	r2, r7
	mov	r1, r5
	mov	r0, fp
.LEHB28:
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
.LEHE28:
	cbz	r0, .L338
	subs	r1, r5, r7
	ldr	r2, [r5]
	mov	r6, r5
	str	r2, [sp, #36]
	asrs	r2, r1, #2
	cmp	r1, #0
	ldr	r3, [sp, #4]
	it	gt
	lslgt	r2, r2, #2
	str	r3, [r6], #4
	ittt	gt
	rsbgt	r2, r2, #4
	addgt	r4, r5, r2
	movgt	r5, r6
	ble	.L343
.L342:
	sub	r1, r5, #8
	subs	r5, r5, #4
	mov	r0, r5
	bl	_ZNSs4swapERSs(PLT)
	cmp	r5, r4
	bne	.L342
.L343:
	mov	r0, r7
	mov	r1, r9
	bl	_ZNSs4swapERSs(PLT)
	ldr	r3, [sp, #36]
	ldr	r2, [sp]
	sub	r0, r3, #12
	cmp	r0, r2
	bne	.L366
.L347:
	ldr	r3, [sp, #8]
	mov	r5, r6
	cmp	r6, r3
	bne	.L356
.L335:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L338:
	mov	r1, fp
	mov	r0, r10
	mov	r4, r5
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r1, r10
	mov	r0, r8
	bl	_ZNSt6localeC1ERKS_(PLT)
	ldr	r2, [r5]
	ldr	r3, [sp, #4]
	str	r2, [sp, #36]
	str	r3, [r4], #-4
	strd	r5, r2, [sp, #12]
	b	.L348
.L349:
	mov	r1, r5
	mov	r0, r6
	bl	_ZNSs4swapERSs(PLT)
.L348:
	mov	r2, r4
	mov	r1, r9
	mov	r0, r8
	adds	r6, r4, #4
	mov	r5, r4
.LEHB29:
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
.LEHE29:
	subs	r4, r4, #4
	cmp	r0, #0
	bne	.L349
	mov	r0, r6
	mov	r1, r9
	ldr	r5, [sp, #12]
	bl	_ZNSs4swapERSs(PLT)
	ldr	r2, [sp, #36]
	ldr	r3, [sp]
	sub	r0, r2, #12
	cmp	r0, r3
	bne	.L367
.L351:
	mov	r0, r8
	adds	r6, r5, #4
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L347
.L366:
	ldr	r2, .L368+8
	ldr	r1, [sp, #20]
	ldr	r2, [r1, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L345
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L346:
	cmp	r2, #0
	bgt	.L347
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L347
.L367:
	ldr	r1, .L368+8
	ldr	r3, [sp, #20]
	ldr	r1, [r3, r1]
	ldrb	r1, [r1]	@ zero_extendqisi2
	cbz	r1, .L352
	ldr	r1, [r2, #-4]
	subs	r4, r1, #1
	str	r4, [r2, #-4]
.L353:
	cmp	r1, #0
	bgt	.L351
	ldr	r1, [r2, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L351
.L363:
	bx	lr
.L352:
	subs	r4, r2, #4
	dmb	ish
.L360:
	ldrex	r1, [r4]
	subs	r6, r1, #1
	strex	ip, r6, [r4]
	cmp	ip, #0
	bne	.L360
	dmb	ish
	b	.L353
.L345:
	subs	r1, r3, #4
	dmb	ish
.L361:
	ldrex	r2, [r1]
	subs	r4, r2, #1
	strex	ip, r4, [r1]
	cmp	ip, #0
	bne	.L361
	dmb	ish
	b	.L346
.L357:
	ldr	r3, [sp, #16]
	sub	r0, r3, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	mov	r0, r8
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
.LEHB30:
	bl	__cxa_end_cleanup(PLT)
.LEHE30:
.L369:
	.align	2
.L368:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC32+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA14256:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14256-.LLSDACSB14256
.LLSDACSB14256:
	.uleb128 .LEHB28-.LFB14256
	.uleb128 .LEHE28-.LEHB28
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB29-.LFB14256
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L357-.LFB14256
	.uleb128 0
	.uleb128 .LEHB30-.LFB14256
	.uleb128 .LEHE30-.LEHB30
	.uleb128 0
	.uleb128 0
.LLSDACSE14256:
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"axG",%progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.fnend
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_, .-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,"axG",%progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_, %function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_:
	.fnstart
.LFB14676:
	@ args = 4, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r3
	subs	r3, r2, #1
	.pad #28
	sub	sp, sp, #28
	mov	fp, r2
	add	r3, r3, r3, lsr #31
	mov	r8, r1
	mov	r6, r0
	asr	r10, r3, #1
	ldr	r3, .L405
	cmp	r1, r10
.LPIC33:
	add	r3, pc
	str	r3, [sp]
	bge	.L371
	str	r7, [sp, #12]
	mov	r7, r8
	ldr	r9, [sp, #64]
	strd	r1, r2, [sp, #4]
	b	.L373
.L388:
	mov	r7, r5
.L373:
	adds	r1, r7, #1
	mov	r0, r9
	lsls	r4, r1, #1
	add	r8, r6, r1, lsl #3
	subs	r5, r4, #1
	mov	r1, r8
	add	fp, r6, r5, lsl #2
	mov	r2, fp
.LEHB31:
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
.LEHE31:
	cmp	r0, #0
	itee	ne
	movne	r1, fp
	moveq	r1, r8
	moveq	r5, r4
	add	r0, r6, r7, lsl #2
	bl	_ZNSs4swapERSs(PLT)
	cmp	r5, r10
	blt	.L388
	ldrd	r8, fp, [sp, #4]
	ldr	r7, [sp, #12]
	tst	fp, #1
	beq	.L386
.L376:
	add	r9, sp, #16
	ldr	r1, [sp, #64]
	mov	r0, r9
	subs	r4, r5, #1
	bl	_ZNSt6localeC1ERKS_(PLT)
	ldr	r2, [r7]
	ldr	r3, .L405+4
	add	r4, r4, r4, lsr #31
	str	r2, [sp, #4]
	cmp	r5, r8
	str	r2, [sp, #20]
	asr	r4, r4, #1
	ldr	r2, [sp]
	ldr	r10, [r2, r3]
	add	r3, r10, #12
	str	r3, [r7]
	ble	.L389
	add	fp, sp, #20
	b	.L379
.L402:
	mov	r0, r5
	mov	r1, r7
	bl	_ZNSs4swapERSs(PLT)
	subs	r3, r4, #1
	mov	r5, r4
	cmp	r8, r4
	add	r3, r3, r3, lsr #31
	asr	r3, r3, #1
	bge	.L401
	mov	r4, r3
.L379:
	add	r7, r6, r4, lsl #2
	mov	r2, fp
	mov	r1, r7
	mov	r0, r9
.LEHB32:
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
.LEHE32:
	add	r5, r6, r5, lsl #2
	cmp	r0, #0
	bne	.L402
	mov	r0, r5
.L378:
	mov	r1, fp
	bl	_ZNSs4swapERSs(PLT)
	ldr	r3, [sp, #20]
	sub	r0, r3, #12
	cmp	r0, r10
	bne	.L403
.L381:
	mov	r0, r9
	bl	_ZNSt6localeD1Ev(PLT)
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L371:
	tst	r2, #1
	bne	.L404
	mov	r5, r8
.L386:
	sub	fp, fp, #2
	add	fp, fp, fp, lsr #31
	cmp	r5, fp, asr #1
	bne	.L376
	lsls	r4, r5, #1
	add	r0, r6, r5, lsl #2
	adds	r5, r4, #1
	add	r1, r6, r5, lsl #2
	bl	_ZNSs4swapERSs(PLT)
	b	.L376
.L401:
	mov	r0, r7
	b	.L378
.L403:
	ldr	r2, .L405+8
	ldr	r1, [sp]
	ldr	r2, [r1, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L382
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L383:
	cmp	r2, #0
	bgt	.L381
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L381
.L404:
	add	r9, sp, #16
	ldr	r1, [sp, #64]
	mov	r0, r9
	bl	_ZNSt6localeC1ERKS_(PLT)
	ldr	r2, [r7]
	ldr	r3, .L405+4
	str	r2, [sp, #20]
	ldr	r2, [sp]
	ldr	r10, [r2, r3]
	add	r3, r10, #12
	str	r3, [r7]
.L377:
	add	r0, r6, r8, lsl #2
	add	fp, sp, #20
	b	.L378
.L382:
	subs	r1, r3, #4
	dmb	ish
.L399:
	ldrex	r2, [r1]
	subs	r4, r2, #1
	strex	r5, r4, [r1]
	cmp	r5, #0
	bne	.L399
	dmb	ish
	b	.L383
.L389:
	mov	r8, r5
	b	.L377
.L392:
	ldr	r3, [sp, #4]
	sub	r0, r3, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	mov	r0, r9
	bl	_ZNSt6localeD1Ev(PLT)
.LEHB33:
	bl	__cxa_end_cleanup(PLT)
.LEHE33:
.L406:
	.align	2
.L405:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC33+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA14676:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14676-.LLSDACSB14676
.LLSDACSB14676:
	.uleb128 .LEHB31-.LFB14676
	.uleb128 .LEHE31-.LEHB31
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB32-.LFB14676
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L392-.LFB14676
	.uleb128 0
	.uleb128 .LEHB33-.LFB14676
	.uleb128 .LEHE33-.LEHB33
	.uleb128 0
	.uleb128 0
.LLSDACSE14676:
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,"axG",%progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,comdat
	.fnend
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_, .-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,"axG",%progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_, %function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_:
	.fnstart
.LFB14004:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r0
	ldr	r0, .L470
	.pad #44
	sub	sp, sp, #44
	subs	r4, r1, r6
.LPIC34:
	add	r0, pc
	cmp	r4, #64
	strd	r2, r0, [sp, #12]
	str	r3, [sp, #8]
	ble	.L407
	mov	r9, r1
	add	fp, r6, #4
	add	r10, sp, #32
	add	r5, sp, #36
	cmp	r2, #0
	beq	.L466
.L412:
	asrs	r4, r4, #3
	ldr	r1, [sp, #8]
	mov	r0, r10
	sub	r7, r9, #4
	bl	_ZNSt6localeC1ERKS_(PLT)
	add	r4, r6, r4, lsl #2
	mov	r1, r10
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r2, r4
	mov	r1, fp
	mov	r0, r5
.LEHB34:
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
	mov	r2, r7
	cbz	r0, .L430
	mov	r1, r4
	mov	r0, r5
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
	cmp	r0, #0
	bne	.L435
	mov	r2, r7
	mov	r1, fp
	mov	r0, r5
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
.LEHE34:
	cbnz	r0, .L463
.L464:
	mov	r1, fp
	mov	r0, r6
	bl	_ZNSs4swapERSs(PLT)
.L432:
	mov	r8, r9
	mov	r4, fp
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r1, r10
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_(PLT)
.L436:
	mov	r2, r6
	mov	r1, r4
	mov	r0, r5
	mov	r7, r4
.LEHB35:
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
	adds	r4, r4, #4
	cmp	r0, #0
	bne	.L436
	sub	r4, r8, #4
.L437:
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	mov	r8, r4
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
.LEHE35:
	subs	r4, r4, #4
	cmp	r0, #0
	bne	.L437
	cmp	r7, r8
	bcs	.L467
	mov	r1, r8
	mov	r0, r7
	adds	r4, r7, #4
	bl	_ZNSs4swapERSs(PLT)
	b	.L436
.L430:
	mov	r1, fp
	mov	r0, r5
.LEHB36:
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
	cmp	r0, #0
	bne	.L464
	mov	r2, r7
	mov	r1, r4
	mov	r0, r5
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
.LEHE36:
	cbz	r0, .L435
.L463:
	mov	r1, r7
	mov	r0, r6
	bl	_ZNSs4swapERSs(PLT)
	b	.L432
.L435:
	mov	r1, r4
	mov	r0, r6
	bl	_ZNSs4swapERSs(PLT)
	b	.L432
.L418:
	mov	r5, r10
	mov	r10, r7
	ldr	r7, [sp, #20]
	mov	r0, fp
	bl	_ZNSt6localeD1Ev(PLT)
	subs	r3, r7, r6
	cmp	r3, #4
	ble	.L421
	add	r8, r9, #12
	mov	fp, r5
	mov	r4, r10
	mov	r5, r8
.L420:
	ldr	r8, [r7, #-4]!
	mov	r1, r6
	str	r5, [r7]
	mov	r0, r7
	sub	r10, r7, r6
	bl	_ZNSs4swapERSs(PLT)
	ldr	r1, [sp, #8]
	mov	r0, r4
	str	r8, [sp, #36]
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r3, fp
	asr	r2, r10, #2
	movs	r1, #0
	mov	r0, r6
	str	r4, [sp]
.LEHB37:
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_(PLT)
.LEHE37:
	mov	r0, r4
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [sp, #36]
	sub	r0, r3, #12
	cmp	r0, r9
	bne	.L468
.L425:
	cmp	r10, #4
	bgt	.L420
.L421:
	ldr	r0, [sp, #8]
	bl	_ZNSt6localeD1Ev(PLT)
.L407:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L467:
	ldr	r3, [sp, #12]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [sp, #12]
	mov	r4, r3
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r1, [sp, #8]
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r3, r5
	mov	r2, r4
	mov	r1, r9
	mov	r0, r7
.LEHB38:
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_(PLT)
.LEHE38:
	mov	r0, r5
	subs	r4, r7, r6
	bl	_ZNSt6localeD1Ev(PLT)
	cmp	r4, #64
	ble	.L407
	ldr	r3, [sp, #12]
	cbz	r3, .L410
	mov	r9, r7
	b	.L412
.L466:
	mov	r7, r1
	add	r10, sp, #32
	add	r5, sp, #36
.L410:
	add	r3, sp, #24
	ldr	r1, [sp, #8]
	mov	r8, r3
	mov	r0, r3
	add	fp, sp, #28
	str	r3, [sp, #8]
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r1, r8
	mov	r0, fp
	bl	_ZNSt6localeC1ERKS_(PLT)
	ldr	r3, .L470+4
	ldr	r1, [sp, #16]
	asrs	r2, r4, #2
	str	r2, [sp, #12]
	subs	r4, r2, #2
	ldr	r9, [r1, r3]
	asrs	r4, r4, #1
	str	r7, [sp, #20]
	mov	r7, r10
	add	r3, r9, #12
	mov	r10, r5
	add	r8, r6, r4, lsl #2
	mov	r5, r3
.L419:
	ldr	r3, [r8]
	mov	r1, fp
	mov	r0, r7
	str	r5, [r8], #-4
	str	r3, [sp, #36]
	bl	_ZNSt6localeC1ERKS_(PLT)
	ldr	r2, [sp, #12]
	mov	r3, r10
	mov	r1, r4
	mov	r0, r6
	str	r7, [sp]
.LEHB39:
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_(PLT)
.LEHE39:
	mov	r0, r7
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [sp, #36]
	sub	r0, r3, #12
	cmp	r0, r9
	bne	.L469
.L414:
	cmp	r4, #0
	beq	.L418
	subs	r4, r4, #1
	b	.L419
.L469:
	ldr	r2, .L470+8
	ldr	r1, [sp, #16]
	ldr	r2, [r1, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L415
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L416:
	cmp	r2, #0
	bgt	.L414
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L414
.L468:
	ldr	r2, .L470+8
	ldr	r1, [sp, #16]
	ldr	r2, [r1, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L426
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L427:
	cmp	r2, #0
	bgt	.L425
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L425
.L415:
	subs	r1, r3, #4
	dmb	ish
.L461:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L461
	dmb	ish
	b	.L416
.L426:
	subs	r1, r3, #4
	dmb	ish
.L460:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L460
	dmb	ish
	b	.L427
.L453:
.L465:
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
.LEHB40:
	bl	__cxa_end_cleanup(PLT)
.L449:
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	bl	__cxa_end_cleanup(PLT)
.L450:
	mov	r0, r7
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r0, [sp, #36]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	mov	r0, r9
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	mov	r0, fp
	bl	_ZNSt6localeD1Ev(PLT)
.L423:
	ldr	r0, [sp, #8]
	bl	_ZNSt6localeD1Ev(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE40:
.L451:
	mov	r0, r4
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r0, [sp, #36]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	mov	r0, r9
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	b	.L423
.L452:
	b	.L465
.L471:
	.align	2
.L470:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC34+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA14004:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14004-.LLSDACSB14004
.LLSDACSB14004:
	.uleb128 .LEHB34-.LFB14004
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L453-.LFB14004
	.uleb128 0
	.uleb128 .LEHB35-.LFB14004
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L452-.LFB14004
	.uleb128 0
	.uleb128 .LEHB36-.LFB14004
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L453-.LFB14004
	.uleb128 0
	.uleb128 .LEHB37-.LFB14004
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L451-.LFB14004
	.uleb128 0
	.uleb128 .LEHB38-.LFB14004
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L449-.LFB14004
	.uleb128 0
	.uleb128 .LEHB39-.LFB14004
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L450-.LFB14004
	.uleb128 0
	.uleb128 .LEHB40-.LFB14004
	.uleb128 .LEHE40-.LEHB40
	.uleb128 0
	.uleb128 0
.LLSDACSE14004:
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,"axG",%progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,comdat
	.fnend
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_, .-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
	.section	.text._ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,"axG",%progbits,_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_, %function
_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_:
	.fnstart
.LFB13053:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r0
	ldr	r3, .L501
	.pad #68
	sub	sp, sp, #68
	mov	r6, r1
	add	r4, sp, #36
.LPIC35:
	add	r3, pc
	mov	r1, r2
	add	r7, sp, #60
	mov	r0, r4
	mov	fp, r3
	str	r3, [sp, #20]
	add	r5, sp, #40
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r1, r4
	mov	r0, r7
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r1, r7
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r0, r7
	bl	_ZNSt6localeD1Ev(PLT)
	cmp	r6, r8
	beq	.L473
	sub	r9, r6, r8
	mov	r1, r5
	mov	r0, r7
	asr	r10, r9, #2
	bl	_ZNSt6localeC1ERKS_(PLT)
	clz	r10, r10
	mov	r3, r7
	rsb	r2, r10, #31
	mov	r1, r6
	mov	r0, r8
	lsls	r2, r2, #1
.LEHB41:
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_(PLT)
.LEHE41:
	mov	r0, r7
	bl	_ZNSt6localeD1Ev(PLT)
	add	r2, sp, #44
	mov	r1, r5
	mov	r0, r2
	mov	r10, r2
	str	r2, [sp, #16]
	bl	_ZNSt6localeC1ERKS_(PLT)
	cmp	r9, #64
	ble	.L474
	mov	r1, r10
	mov	r0, r7
	add	r9, r8, #64
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r2, r7
	mov	r1, r9
	mov	r0, r8
.LEHB42:
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_(PLT)
.LEHE42:
	mov	r0, r7
	bl	_ZNSt6localeD1Ev(PLT)
	add	r0, sp, #48
	mov	r1, r10
	str	r0, [sp]
	bl	_ZNSt6localeC1ERKS_(PLT)
	cmp	r9, r6
	beq	.L475
	ldr	r3, .L501+4
	add	r10, sp, #52
	add	r8, sp, #56
	ldr	r2, [fp, r3]
	str	r2, [sp, #8]
	add	r3, r2, #12
	strd	r4, r5, [sp, #24]
	str	r3, [sp, #4]
.L483:
	ldr	r1, [sp]
	mov	r0, r10
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r1, r10
	mov	r0, r8
	sub	r4, r9, #4
	bl	_ZNSt6localeC1ERKS_(PLT)
	ldr	fp, [r9]
	ldr	r3, [sp, #4]
	str	fp, [sp, #60]
	str	r3, [r9], #4
	str	fp, [sp, #12]
	b	.L476
.L477:
	mov	r1, fp
	mov	r0, r5
	bl	_ZNSs4swapERSs(PLT)
.L476:
	mov	r2, r4
	mov	r1, r7
	mov	r0, r8
	adds	r5, r4, #4
	mov	fp, r4
.LEHB43:
	bl	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_(PLT)
.LEHE43:
	subs	r4, r4, #4
	cmp	r0, #0
	bne	.L477
	mov	r0, r5
	mov	r1, r7
	bl	_ZNSs4swapERSs(PLT)
	ldr	r3, [sp, #60]
	ldr	r2, [sp, #8]
	sub	r0, r3, #12
	cmp	r0, r2
	bne	.L500
.L479:
	mov	r0, r8
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
	cmp	r6, r9
	bne	.L483
	ldrd	r4, r5, [sp, #24]
.L475:
	ldr	r0, [sp]
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r0, [sp, #16]
	bl	_ZNSt6localeD1Ev(PLT)
.L473:
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt6localeD1Ev(PLT)
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L474:
	ldr	r1, [sp, #16]
	mov	r0, r7
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r2, r7
	mov	r1, r6
	mov	r0, r8
.LEHB44:
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_(PLT)
.LEHE44:
	mov	r0, r7
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r0, [sp, #16]
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L473
.L500:
	ldr	r2, .L501+8
	ldr	r1, [sp, #20]
	ldr	r2, [r1, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L480
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L481:
	cmp	r2, #0
	bgt	.L479
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L479
.L480:
	subs	r1, r3, #4
	dmb	ish
.L497:
	ldrex	r2, [r1]
	subs	r4, r2, #1
	strex	r5, r4, [r1]
	cmp	r5, #0
	bne	.L497
	dmb	ish
	b	.L481
.L494:
	ldr	fp, [sp, #12]
	ldrd	r4, r5, [sp, #24]
	sub	r0, fp, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	mov	r0, r8
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r0, [sp]
	bl	_ZNSt6localeD1Ev(PLT)
.L485:
	ldr	r0, [sp, #16]
	bl	_ZNSt6localeD1Ev(PLT)
.L490:
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt6localeD1Ev(PLT)
.LEHB45:
	bl	__cxa_end_cleanup(PLT)
.LEHE45:
.L492:
.L499:
	mov	r0, r7
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L485
.L493:
	b	.L499
.L491:
	mov	r0, r7
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L490
.L502:
	.align	2
.L501:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC35+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA13053:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13053-.LLSDACSB13053
.LLSDACSB13053:
	.uleb128 .LEHB41-.LFB13053
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L491-.LFB13053
	.uleb128 0
	.uleb128 .LEHB42-.LFB13053
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L493-.LFB13053
	.uleb128 0
	.uleb128 .LEHB43-.LFB13053
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L494-.LFB13053
	.uleb128 0
	.uleb128 .LEHB44-.LFB13053
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L492-.LFB13053
	.uleb128 0
	.uleb128 .LEHB45-.LFB13053
	.uleb128 .LEHE45-.LEHB45
	.uleb128 0
	.uleb128 0
.LLSDACSE13053:
	.section	.text._ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,"axG",%progbits,_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,comdat
	.fnend
	.size	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_, .-_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
	.section	.rodata.str1.4
	.align	2
.LC4:
	.ascii	"1'234'567 yyy 2,5\000"
	.section	.rodata.str4.4,"aMS",%progbits,4
	.align	2
.LC5:
	.ascii	" \000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"b\000"
	.align	2
.LC7:
	.ascii	"c\000"
	.align	2
.LC8:
	.ascii	"a\000"
	.align	2
.LC9:
	.ascii	"%Y-%m-%d %A\000"
	.align	2
.LC10:
	.ascii	"2024-02-29\000"
	.align	2
.LC11:
	.ascii	"%Y-%m-%d\000"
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
.LFB12107:
	@ args = 0, pretend = 0, frame = 952
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r7, .L688+8
	.pad #988
	sub	sp, sp, #988
	add	r3, sp, #424
.LPIC36:
	add	r7, pc
	mov	r0, r3
	str	r3, [sp, #48]
	bl	_ZNSt6localeC1Ev(PLT)
	movs	r0, #12
.LEHB46:
	bl	_Znwj(PLT)
.LEHE46:
	ldr	r3, .L688+12
	movs	r1, #0
	str	r1, [r0, #4]
	mov	r4, r0
	ldr	r3, [r7, r3]
	str	r1, [r0, #8]
	adds	r3, r3, #8
	str	r3, [r0]
.LEHB47:
	bl	_ZNSt8numpunctIcE22_M_initialize_numpunctEP15__locale_struct(PLT)
.LEHE47:
	ldr	r3, .L688+16
	add	r5, sp, #608
	ldr	r9, [sp, #48]
	mov	r2, r4
	mov	r0, r5
	mov	r1, r9
	ldr	r3, [r7, r3]
	adds	r3, r3, #8
	str	r3, [r4]
.LEHB48:
	bl	_ZNSt6localeC1I1PIcEEERKS_PT_(PLT)
.LEHE48:
	ldr	r3, .L688+20
	add	fp, sp, #792
	mov	r2, r5
	mov	r0, fp
	ldr	r4, [r7, r3]
	adds	r1, r4, #4
.LEHB49:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale(PLT)
.LEHE49:
	mov	r0, fp
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r9
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [r4]
	vldr.64	d0, .L688
	mov	r0, r4
	ldr	r3, [r3, #-12]
	add	r3, r3, r4
	ldr	r2, [r3, #12]
	orr	r2, r2, #1
	str	r2, [r3, #12]
.LEHB50:
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	movs	r1, #1
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	movw	r1, #46143
	movt	r1, 150
	bl	_ZNSolsEi(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L688+24
	mov	r2, r5
	mov	r0, fp
.LPIC37:
	add	r1, pc
	bl	_ZNSsC1ISaIcEEEPKcRKS0_(PLT)
.LEHE50:
	movs	r2, #8
	mov	r1, fp
	mov	r0, r9
.LEHB51:
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode.isra.0(PLT)
.LEHE51:
	ldr	r0, [sp, #792]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	add	r1, r4, #112
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r2, r5
	add	r1, sp, #472
	mov	r0, fp
.LEHB52:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale(PLT)
.LEHE52:
	mov	r0, fp
	add	r8, sp, #108
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r1, r8
	mov	r0, r9
.LEHB53:
	bl	_ZNSi10_M_extractIlEERSiRT_(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	add	r6, sp, #107
	mov	r1, r6
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	orr	r2, r2, #1
	str	r2, [r3, #12]
	bl	_ZNSi10_M_extractIbEERSiRT_(PLT)
	add	r1, sp, #128
	bl	_ZNSi10_M_extractIdEERSiRT_(PLT)
	ldr	r1, [r8]
	mov	r0, r4
	bl	_ZNSo9_M_insertIlEERSoT_(PLT)
	ldrb	r1, [r6]	@ zero_extendqisi2
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	vldr.64	d0, [sp, #128]
	add	r3, sp, #136
	str	r3, [sp, #68]
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	ldr	r3, [r9, #68]
	tst	r3, #5
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE53:
	add	r8, sp, #284
	add	r6, sp, #240
	mov	r0, r8
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L688+28
	movs	r1, #0
	ldr	r3, [r7, r3]
	str	r3, [sp, #52]
	mov	r2, r3
	ldr	r3, .L688+32
	strd	r1, r1, [r6, #156]
	adds	r2, r2, #8
	strd	r1, r1, [r6, #168]
	strd	r1, r1, [r6, #176]
	strb	r1, [r6, #164]
	str	r2, [r6, #44]
	ldr	r3, [r7, r3]
	ldrd	r9, r3, [r3, #4]
	str	r9, [r6]
	str	r3, [sp, #40]
	ldr	r0, [r9, #-12]
	str	r3, [r6, r0]
	add	r0, r0, r6
.LEHB54:
	bl	_ZNSt9basic_iosIwSt11char_traitsIwEE4initEPSt15basic_streambufIwS1_E(PLT)
.LEHE54:
	ldr	r3, .L688+36
	add	r10, sp, #272
	ldr	r1, .L688+40
	ldr	r2, [r7, r3]
	movs	r3, #0
	add	r0, r2, #12
	adds	r2, r2, #32
	str	r0, [r6]
	mov	r0, r10
	str	r2, [r6, #44]
	ldr	r2, [r7, r1]
	str	r2, [sp, #56]
	strd	r3, r3, [r6, #8]
	strd	r3, r3, [r6, #16]
	add	r3, r2, #8
	movs	r2, #0
	str	r3, [r6, #4]
	movs	r3, #0
	strd	r2, [sp, #264]
	bl	_ZNSt6localeC1Ev(PLT)
	ldr	r3, .L688+44
	movs	r2, #16
	mov	r0, r8
	ldr	r3, [r7, r3]
	str	r3, [sp, #44]
	mov	r1, r3
	ldr	r3, .L688+48
	str	r2, [r6, #36]
	mov	r2, r1
	adds	r2, r2, #8
	str	r2, [r6, #4]
	add	r2, sp, #244
	ldr	r3, [r7, r3]
	mov	r1, r2
	str	r3, [sp, #60]
	str	r2, [sp, #36]
	adds	r3, r3, #12
	str	r3, [r6, #40]
.LEHB55:
	bl	_ZNSt9basic_iosIwSt11char_traitsIwEE4initEPSt15basic_streambufIwS1_E(PLT)
.LEHE55:
	add	r10, sp, #196
	mov	r0, r10
	bl	_ZNSt6localeC1Ev(PLT)
	movs	r0, #12
.LEHB56:
	bl	_Znwj(PLT)
.LEHE56:
	ldr	r3, .L688+52
	movs	r1, #0
	str	r1, [r0, #4]
	mov	r9, r0
	ldr	r3, [r7, r3]
	str	r1, [r0, #8]
	adds	r3, r3, #8
	str	r3, [r0]
.LEHB57:
	bl	_ZNSt8numpunctIwE22_M_initialize_numpunctEP15__locale_struct(PLT)
.LEHE57:
	ldr	r3, .L688+56
	mov	r2, r9
	mov	r1, r10
	mov	r0, r5
	ldr	r3, [r7, r3]
	adds	r3, r3, #8
	str	r3, [r9]
.LEHB58:
	bl	_ZNSt6localeC1I1PIwEEERKS_PT_(PLT)
.LEHE58:
	mov	r2, r5
	mov	r1, r8
	mov	r0, fp
.LEHB59:
	bl	_ZNSt9basic_iosIwSt11char_traitsIwEE5imbueERKSt6locale(PLT)
.LEHE59:
	mov	r0, fp
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
	movw	r1, #16960
	movt	r1, 15
	mov	r0, r6
.LEHB60:
	bl	_ZNSt13basic_ostreamIwSt11char_traitsIwEElsEi(PLT)
	ldr	r1, .L688+60
.LPIC38:
	add	r1, pc
	bl	_ZStlsIwSt11char_traitsIwEERSt13basic_ostreamIT_T0_ES6_PKS3_(PLT)
	vmov.f64	d0, #3.25e+0
	bl	_ZNSt13basic_ostreamIwSt11char_traitsIwEE9_M_insertIdEERS2_T_(PLT)
	add	r3, sp, #112
	ldr	r1, [sp, #36]
	mov	r0, r3
	mov	r8, r3
	str	r3, [sp, #44]
	bl	_ZNKSt15basic_stringbufIwSt11char_traitsIwESaIwEE3strEv(PLT)
.LEHE60:
	mov	r0, r8
.LEHB61:
	bl	_ZNSbIwSt11char_traitsIwESaIwEE7_M_leakEv(PLT)
	ldr	r8, [r8]
	ldr	r3, [r8, #-4]
	cmp	r3, #0
	bge	.L680
.L519:
	ldr	r3, [sp, #44]
	ldr	r3, [r3]
	ldr	r2, [r3, #-12]
	add	r9, r3, r2, lsl #2
	cmp	r8, r9
	bne	.L525
	b	.L523
.L681:
	movs	r2, #1
	mov	r1, r5
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	cmp	r9, r8
	beq	.L523
.L525:
	ldr	r1, [r8], #4
	ldr	r3, [r4]
	uxtb	r1, r1
	strb	r1, [r5]
	ldr	r3, [r3, #-12]
	add	r3, r3, r4
	ldr	r3, [r3, #8]
	cmp	r3, #0
	bne	.L681
	mov	r0, r4
	bl	_ZNSo3putEc(PLT)
	cmp	r9, r8
	bne	.L525
.L523:
	movs	r1, #10
	mov	r0, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE61:
	mov	r0, fp
	bl	_ZNSt6localeC1Ev(PLT)
	movs	r0, #12
.LEHB62:
	bl	_Znwj(PLT)
.LEHE62:
	ldr	r3, .L688+64
	movs	r2, #0
	str	r2, [r0, #4]
	mov	r8, r0
	ldr	r3, [r7, r3]
	adds	r3, r3, #8
	str	r3, [r0]
.LEHB63:
	bl	_ZNSt6locale5facet15_S_get_c_localeEv(PLT)
.LEHE63:
	ldr	r3, .L688+68
	mov	r2, r8
	str	r0, [r8, #8]
	mov	r1, fp
	ldr	r3, [r7, r3]
	adds	r3, r3, #8
	str	r3, [r8]
	add	r3, sp, #116
	str	r3, [sp, #40]
	mov	r0, r3
.LEHB64:
	bl	_ZNSt6localeC1I2UpEERKS_PT_(PLT)
.LEHE64:
	mov	r0, fp
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r1, .L688+72
	mov	r2, r10
	mov	r0, fp
.LPIC39:
	add	r1, pc
.LEHB65:
	bl	_ZNSsC1ISaIcEEEPKcRKS0_(PLT)
.LEHE65:
	ldr	r1, .L688+76
	mov	r2, r10
	add	r0, sp, #796
.LPIC40:
	add	r1, pc
.LEHB66:
	bl	_ZNSsC1ISaIcEEEPKcRKS0_(PLT)
.LEHE66:
	ldr	r1, .L688+80
	add	r3, sp, #800
	mov	r2, r10
	mov	r0, r3
.LPIC41:
	add	r1, pc
	str	r3, [sp, #36]
.LEHB67:
	bl	_ZNSsC1ISaIcEEEPKcRKS0_(PLT)
.LEHE67:
	add	r2, sp, #144
	movs	r3, #3
	str	fp, [sp, #144]
	str	r3, [sp, #148]
	add	r3, sp, #184
	mov	r0, r3
	str	r3, [sp, #52]
	ldm	r2, {r1, r2}
	mov	r3, r5
.LEHB68:
	bl	_ZNSt6vectorISsSaISsEEC1ESt16initializer_listISsERKS0_(PLT)
.LEHE68:
	ldr	r3, .L688+84
	add	r2, sp, #804
	mov	r8, r2
	ldr	r3, [r7, r3]
	str	r3, [sp, #72]
	mov	r9, r3
	str	r2, [sp, #56]
.L545:
	ldr	r3, [r8, #-4]!
	sub	r0, r3, #12
	cmp	r0, r9
	bne	.L682
.L541:
	cmp	r8, fp
	bne	.L545
	ldr	r3, [sp, #52]
	mov	r0, fp
	ldr	r1, [sp, #40]
	ldrd	r8, r9, [r3]
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r2, fp
	mov	r1, r9
	mov	r0, r8
.LEHB69:
	bl	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_(PLT)
.LEHE69:
	mov	r0, fp
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L677
.L689:
	.align	3
.L688:
	.word	-2147483648
	.word	1093850759
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC36+4)
	.word	_ZTVSt8numpunctIcE(GOT)
	.word	_ZTV1PIcE(GOT)
	.word	_ZSt4cout(GOT)
	.word	.LC4-(.LPIC37+4)
	.word	_ZTVSt9basic_iosIwSt11char_traitsIwEE(GOT)
	.word	_ZTTSt19basic_ostringstreamIwSt11char_traitsIwESaIwEE(GOT)
	.word	_ZTVSt19basic_ostringstreamIwSt11char_traitsIwESaIwEE(GOT)
	.word	_ZTVSt15basic_streambufIwSt11char_traitsIwEE(GOT)
	.word	_ZTVSt15basic_stringbufIwSt11char_traitsIwESaIwEE(GOT)
	.word	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT)
	.word	_ZTVSt8numpunctIwE(GOT)
	.word	_ZTV1PIwE(GOT)
	.word	.LC5-(.LPIC38+4)
	.word	_ZTVSt7collateIcE(GOT)
	.word	_ZTV2Up(GOT)
	.word	.LC6-(.LPIC39+4)
	.word	.LC7-(.LPIC40+4)
	.word	.LC8-(.LPIC41+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
.L683:
	ldr	r1, [r8], #4
	mov	r0, r4
	ldr	r2, [r1, #-12]
.LEHB70:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.LEHE70:
.L677:
	cmp	r9, r8
	bne	.L683
	mov	r0, r10
	bl	_ZNSt6localeC1Ev(PLT)
	mov	r1, r10
	mov	r0, r5
.LEHB71:
	bl	_ZNKSt6locale4nameEv(PLT)
.LEHE71:
	ldr	r1, [r5]
	mov	r0, r4
.LEHB72:
	bl	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0(PLT)
	mov	r8, r0
	ldr	r1, [sp, #40]
	mov	r0, fp
	bl	_ZNKSt6locale4nameEv(PLT)
.LEHE72:
	ldr	r1, [sp, #792]
	mov	r0, r8
.LEHB73:
	bl	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE73:
	ldr	r0, [sp, #792]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	ldr	r0, [r5]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
	add	r3, sp, #844
	mov	r0, r3
	str	r3, [sp, #64]
	adr	r3, .L690+8
	ldrd	r2, [r3]
	strd	r2, [sp, #136]
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L690+16
	movs	r1, #0
	ldr	r2, [r7, r3]
	ldr	r3, .L690+20
	strd	r1, r1, [sp, #964]
	strd	r1, r1, [sp, #972]
	strh	r1, [sp, #960]	@ movhi
	str	r2, [sp, #92]
	adds	r2, r2, #8
	str	r1, [sp, #956]
	str	r2, [sp, #844]
	ldr	r8, [r7, r3]
	ldr	r9, [r8, #8]
	ldr	r2, [r8, #12]
	str	r9, [sp, #792]
	ldr	r3, [r9, #-12]
	str	r2, [sp, #76]
	add	r3, r3, #984
	add	r3, sp, r3
	str	r2, [r3, #-192]
	str	r1, [sp, #796]
	ldr	r0, [r9, #-12]
	add	r0, r0, fp
.LEHB74:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE74:
	ldr	r3, [r8, #16]
	movs	r1, #0
	str	r3, [sp, #800]
	str	r3, [sp, #84]
	ldr	r0, [r3, #-12]
	ldr	r3, [sp, #36]
	ldr	r2, [r8, #20]
	str	r2, [sp, #88]
	str	r2, [r3, r0]
	add	r0, r0, r3
.LEHB75:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE75:
	ldr	r2, [r8, #4]
	add	r0, sp, #832
	str	r2, [sp, #80]
	mov	r1, r2
	ldr	r3, .L690+24
	ldr	r2, [r8, #24]
	str	r2, [sp, #60]
	movs	r2, #0
	ldr	r1, [r1, #-12]
	ldr	lr, .L690+28
	add	r1, r1, #984
	add	ip, sp, r1
	ldr	r1, [sp, #60]
	str	r1, [ip, #-192]
	ldr	r3, [r7, r3]
	add	ip, r3, #12
	str	ip, [sp, #792]
	add	ip, r3, #52
	adds	r3, r3, #32
	str	ip, [sp, #844]
	str	r3, [sp, #800]
	ldr	r3, [r7, lr]
	strd	r2, r2, [sp, #808]
	adds	r3, r3, #8
	strd	r2, r2, [sp, #816]
	str	r3, [sp, #804]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #824]
	bl	_ZNSt6localeC1Ev(PLT)
	ldr	r2, [sp, #72]
	ldr	r1, [sp, #56]
	adds	r2, r2, #12
	ldr	r0, [sp, #64]
	mov	r3, r2
	ldr	r2, .L690+32
	ldr	r2, [r7, r2]
	str	r3, [sp, #840]
	movs	r3, #24
	adds	r2, r2, #8
	str	r3, [sp, #836]
	str	r2, [sp, #804]
.LEHB76:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE76:
	ldr	r1, [sp, #36]
	mov	r0, r10
.LEHB77:
	bl	_ZNSo6sentryC1ERSo(PLT)
.LEHE77:
	ldrb	r3, [r10]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L555
	ldr	r3, [sp, #800]
	mov	r0, r5
	ldr	r1, [r3, #-12]
	ldr	r3, [sp, #36]
	add	r1, r1, r3
	adds	r1, r1, #108
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r0, r5
.LEHB78:
	bl	_ZSt9use_facetISt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEEERKT_RKSt6locale(PLT)
.LEHE78:
	mov	r8, r0
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [sp, #800]
	ldr	r7, [r3, #-12]
	ldr	r3, [sp, #36]
	add	r7, r7, r3
	mov	r0, r7
	ldr	r3, [r7, #120]
	str	r3, [sp, #60]
	clz	r9, r3
	lsr	r9, r9, #5
.LEHB79:
	bl	_ZNKSt9basic_iosIcSt11char_traitsIcEE4fillEv(PLT)
	ldr	r2, [sp, #60]
	add	r3, sp, #152
	str	r2, [sp, #152]
	mov	r1, r8
	ldr	r2, [r8]
	strb	r9, [sp, #156]
	strd	r7, r0, [sp, #4]
	movs	r0, #0
	str	r0, [sp]
	mov	r0, r5
	vldr.64	d0, .L690
	ldr	r7, [r2, #8]
	ldm	r3, {r2, r3}
	blx	r7
.LEHE79:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L684
.L555:
	mov	r0, r10
	bl	_ZNSo6sentryD2Ev.isra.0(PLT)
	ldr	r0, [sp, #36]
	movs	r1, #32
.LEHB80:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mov	r7, r0
	add	r8, sp, #176
	ldr	r0, [sp, #68]
	bl	__gmtime64(PLT)
	mov	r1, r7
	str	r0, [sp, #36]
	mov	r0, r8
	bl	_ZNSo6sentryC1ERSo(PLT)
.LEHE80:
	ldrb	r3, [r8]	@ zero_extendqisi2
	cbz	r3, .L565
	ldr	r3, [r7]
	mov	r0, r5
	ldr	r1, [r3, #-12]
	add	r1, r1, r7
	adds	r1, r1, #108
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r0, r5
.LEHB81:
	bl	_ZSt9use_facetISt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEEERKT_RKSt6locale(PLT)
.LEHE81:
	str	r0, [sp, #60]
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [r7]
	ldr	r3, [r3, #-12]
	add	r9, r7, r3
	mov	r0, r9
	ldr	r3, [r9, #120]
	str	r3, [r5]
	clz	r3, r3
	lsrs	r3, r3, #5
	strb	r3, [r5, #4]
.LEHB82:
	bl	_ZNKSt9basic_iosIcSt11char_traitsIcEE4fillEv(PLT)
	ldr	r3, [sp, #36]
	strd	r0, r3, [sp, #4]
	mov	r0, r10
	ldr	r3, .L690+36
	str	r9, [sp]
.LPIC42:
	add	r3, pc
	str	r3, [sp, #12]
	adds	r3, r3, #11
	str	r3, [sp, #16]
	ldr	r1, [sp, #60]
	ldm	r5, {r2, r3}
	bl	_ZNKSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE3putES3_RSt8ios_basecPK2tmPKcSB_(PLT)
.LEHE82:
	ldrb	r3, [r10, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L685
.L565:
	mov	r0, r8
	bl	_ZNSo6sentryD2Ev.isra.0(PLT)
	ldr	r1, [sp, #56]
	mov	r0, r5
.LEHB83:
	bl	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv(PLT)
.LEHE83:
	ldr	r1, [r5]
	mov	r0, r4
.LEHB84:
	bl	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE84:
	ldr	r0, [r5]
	add	r7, sp, #120
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	movs	r2, #44
	movs	r1, #0
	mov	r0, r10
	bl	memset(PLT)
	ldr	r1, .L690+40
	add	r2, sp, #100
	mov	r0, r7
.LPIC44:
	add	r1, pc
.LEHB85:
	bl	_ZNSsC1ISaIcEEEPKcRKS0_(PLT)
.LEHE85:
	movs	r2, #8
	mov	r1, r7
	mov	r0, r5
.LEHB86:
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode.isra.0(PLT)
.LEHE86:
	add	r9, sp, #104
	movs	r2, #0
	mov	r1, r5
	mov	r0, r9
.LEHB87:
	bl	_ZNSi6sentryC1ERSib(PLT)
.LEHE87:
	ldrb	r3, [r9]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L686
.L572:
	mov	r0, r5
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	ldr	r0, [r7]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	ldr	r1, [r10, #20]
	mov	r0, r4
.LEHB88:
	bl	_ZNSolsEi(PLT)
	ldr	r1, [r10, #16]
	bl	_ZNSolsEi(PLT)
	ldr	r1, [r10, #12]
	bl	_ZNSolsEi(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE88:
	mov	r0, fp
	bl	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	ldr	r0, [sp, #52]
	bl	_ZNSt6vectorISsSaISsEED1Ev.isra.0(PLT)
	ldr	r0, [sp, #40]
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r0, [sp, #44]
	bl	_ZNSbIwSt11char_traitsIwESaIwEED1Ev(PLT)
	mov	r0, r6
	bl	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEED1Ev(PLT)
	ldr	r0, [sp, #48]
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	movs	r0, #0
	add	sp, sp, #988
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L680:
	ldr	r3, [r8, #-12]
	cmp	r3, #0
	beq	.L519
	ldr	r3, .L690+44
	ldr	r3, [r7, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L687
	ldr	r3, [r8, #-4]
	cmp	r3, #0
	bgt	.L521
.L522:
	ldr	r3, [sp, #44]
	mov	r2, #-1
	ldr	r3, [r3]
	str	r2, [r3, #-4]
	b	.L519
.L686:
	ldr	r3, [r5]
	add	r9, sp, #124
	mov	r0, r8
	ldr	r1, [r3, #-12]
	movs	r3, #0
	str	r3, [r9]
	add	r1, r1, r5
	adds	r1, r1, #108
	bl	_ZNSt6localeC1ERKS_(PLT)
	mov	r0, r8
.LEHB89:
	bl	_ZSt9use_facetISt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEEERKT_RKSt6locale(PLT)
.LEHE89:
	str	r0, [sp, #36]
	mov	r0, r8
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [r5]
	ldr	r3, [r3, #-12]
	strd	r9, r10, [sp, #12]
	add	r3, r3, r5
	str	r3, [sp, #8]
	ldr	r2, [r3, #120]
	add	r3, sp, #168
	str	r2, [sp, #168]
	mov	r2, #-1
	str	r2, [r8, #4]
	str	r2, [sp, #172]
	movs	r2, #0
	str	r2, [r8]
	ldr	r2, .L690+48
.LPIC45:
	add	r2, pc
	str	r2, [sp, #20]
	adds	r2, r2, #8
	str	r2, [sp, #24]
	ldm	r8, {r0, r1}
	stm	sp, {r0, r1}
	ldr	r1, [sp, #36]
	add	r0, sp, #160
	ldm	r3, {r2, r3}
.LEHB90:
	bl	_ZNKSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE3getES3_S3_RSt8ios_baseRSt12_Ios_IostateP2tmPKcSC_(PLT)
.LEHE90:
.L579:
	ldr	r3, [r9]
	cmp	r3, #0
	beq	.L572
	ldr	r2, [r5]
	ldr	r0, [r2, #-12]
	add	r0, r0, r5
	ldr	r1, [r0, #20]
	orrs	r1, r1, r3
.LEHB91:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate(PLT)
.LEHE91:
	b	.L572
.L682:
	ldr	r2, .L690+44
	ldr	r2, [r7, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L542
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L543:
	cmp	r2, #0
	bgt	.L541
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L541
.L685:
	ldr	r3, [r7]
	ldr	r0, [r3, #-12]
	add	r0, r0, r7
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
.LEHB92:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate(PLT)
.LEHE92:
	b	.L565
.L684:
	ldr	r3, [sp, #800]
	ldr	r0, [r3, #-12]
	ldr	r3, [sp, #36]
	add	r0, r0, r3
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
.LEHB93:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate(PLT)
.LEHE93:
	b	.L555
.L687:
	ldr	r3, [r8, #-4]
	dmb	ish
	cmp	r3, #0
	ble	.L522
.L521:
	movs	r3, #0
	ldr	r0, [sp, #44]
	mov	r2, r3
	mov	r1, r3
.LEHB94:
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj(PLT)
.LEHE94:
	b	.L522
.L542:
	subs	r1, r3, #4
	dmb	ish
.L674:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L674
	dmb	ish
	b	.L543
.L631:
.L570:
	mov	r0, r8
	bl	_ZNSo6sentryD2Ev.isra.0(PLT)
.L562:
	mov	r0, fp
	bl	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	b	.L552
.L623:
.L550:
	ldr	r3, [sp, #92]
	ldr	r0, [sp, #64]
	adds	r3, r3, #8
	str	r3, [sp, #844]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	b	.L552
.L613:
	ldr	r0, [sp, #792]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.L594:
	ldr	r0, [r5]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.L595:
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
.L552:
	ldr	r0, [sp, #52]
	bl	_ZNSt6vectorISsSaISsEED1Ev.isra.0(PLT)
.L591:
	ldr	r0, [sp, #40]
	bl	_ZNSt6localeD1Ev(PLT)
.L588:
	ldr	r0, [sp, #44]
	bl	_ZNSbIwSt11char_traitsIwESaIwEED1Ev(PLT)
.L587:
	mov	r0, r6
	bl	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEED1Ev(PLT)
.L515:
	ldr	r0, [sp, #48]
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
.LEHB95:
	bl	__cxa_end_cleanup(PLT)
.LEHE95:
.L612:
	b	.L594
.L632:
	mov	r9, r1
.L567:
	cmp	r9, #1
	bne	.L568
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r7]
	mov	r1, r9
	ldr	r0, [r3, #-12]
	add	r0, r0, r7
.LEHB96:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate(PLT)
	bl	__cxa_rethrow(PLT)
.LEHE96:
.L633:
	mov	r9, r0
	mov	r0, r5
	str	r1, [sp, #36]
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [sp, #36]
	mov	r0, r9
	mov	r9, r3
	b	.L567
.L691:
	.align	3
.L690:
	.word	0
	.word	1086856320
	.word	31536000
	.word	0
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTSt18basic_stringstreamIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZTVSt18basic_stringstreamIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.word	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(GOT)
	.word	.LC9-(.LPIC42+4)
	.word	.LC10-(.LPIC44+4)
	.word	__libc_single_threaded(GOT)
	.word	.LC11-(.LPIC45+4)
.L622:
	mov	r0, r8
	bl	_ZNSt6locale5facetD2Ev(PLT)
	mov	r0, r8
	movs	r1, #12
	bl	_ZdlPvj(PLT)
.L529:
	mov	r0, fp
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L588
.L607:
	b	.L529
.L608:
	movs	r4, #3
	add	r5, sp, #804
.L539:
	ldr	r0, [r5, #-4]!
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	subs	r4, r4, #1
	bne	.L539
.L679:
	movs	r3, #2
.L532:
	rsb	r3, r3, #2
	add	r4, fp, r3, lsl #2
.L590:
	cmp	r4, fp
	beq	.L591
	ldr	r0, [r4, #-4]!
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	b	.L590
.L624:
	ldr	r0, [sp, #56]
	bl	_ZNSt15basic_stringbufIcSt11char_traitsIcESaIcEED1Ev(PLT)
	ldr	r3, [sp, #80]
	ldr	r2, [sp, #60]
	ldr	r3, [r3, #-12]
	add	r3, r3, #984
	add	r3, sp, r3
	str	r2, [r3, #-192]
	ldr	r3, [sp, #84]
	str	r3, [sp, #800]
	ldr	r2, [sp, #88]
	ldr	r3, [r3, #-12]
	add	r3, r3, #984
	add	r3, sp, r3
	str	r2, [r3, #-184]
.L678:
	ldr	r3, [r9, #-12]
	ldr	r2, [sp, #76]
	add	r3, r3, #984
	str	r9, [sp, #792]
	add	r3, sp, r3
	str	r2, [r3, #-192]
	movs	r3, #0
	str	r3, [sp, #796]
	b	.L550
.L615:
	ldr	r0, [r5]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	b	.L562
.L603:
.L518:
	mov	r0, r10
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L587
.L620:
	ldr	r3, [sp, #44]
	ldr	r2, [sp, #60]
	adds	r3, r3, #8
	str	r3, [r6, #4]
	ldr	r3, [r6, #40]
	sub	r0, r3, #12
	cmp	r0, r2
	beq	.L510
	ldr	r2, .L692
	subs	r1, r3, #4
	ldr	r2, [r7, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L511
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L512:
	cmp	r2, #0
	bgt	.L510
	ldr	r3, [r3, #-8]
	adds	r3, r3, #4
	lsls	r1, r3, #2
	bl	_ZdlPvj(PLT)
.L510:
	ldr	r3, [sp, #56]
	mov	r0, r10
	adds	r3, r3, #8
	str	r3, [r6, #4]
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [r9, #-12]
	ldr	r2, [sp, #40]
	str	r9, [r6]
	str	r2, [r6, r3]
.L514:
	ldr	r3, [sp, #52]
	mov	r0, r8
	adds	r3, r3, #8
	str	r3, [r6, #44]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	b	.L515
.L511:
	dmb	ish
.L675:
	ldrex	r2, [r1]
	subs	r4, r2, #1
	strex	r5, r4, [r1]
	cmp	r5, #0
	bne	.L675
	dmb	ish
	b	.L512
.L636:
	mov	r8, r1
.L577:
	cmp	r8, #1
	bne	.L578
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r5]
	mov	r1, r8
	ldr	r0, [r3, #-12]
	add	r0, r0, r5
.LEHB97:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate(PLT)
	bl	__cxa_rethrow(PLT)
.LEHE97:
.L601:
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L515
.L619:
	b	.L514
.L602:
	b	.L515
.L637:
	mov	r3, r0
	mov	r0, r8
	str	r1, [sp, #36]
	mov	r8, r3
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [sp, #36]
	mov	r0, r8
	mov	r8, r3
	b	.L577
.L626:
.L560:
	mov	r0, r10
	bl	_ZNSo6sentryD2Ev.isra.0(PLT)
	b	.L562
.L578:
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r5]
	movs	r1, #1
	ldr	r0, [r3, #-12]
	add	r0, r0, r5
.LEHB98:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate(PLT)
.LEHE98:
.LEHB99:
	bl	__cxa_end_catch(PLT)
.LEHE99:
	b	.L579
.L639:
	bl	__cxa_end_catch(PLT)
.L581:
	mov	r0, r5
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
.L597:
	ldr	r0, [r7]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	b	.L562
.L638:
	bl	__cxa_end_catch(PLT)
	b	.L581
.L598:
.L506:
	ldr	r0, [sp, #48]
	bl	_ZNSt6localeD1Ev(PLT)
.LEHB100:
	bl	__cxa_end_cleanup(PLT)
.LEHE100:
.L605:
	b	.L587
.L604:
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L518
.L621:
	mov	r0, r9
	bl	_ZNSt6locale5facetD2Ev(PLT)
	mov	r0, r9
	movs	r1, #12
	bl	_ZdlPvj(PLT)
	b	.L518
.L599:
	mov	r0, r5
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L506
.L618:
	mov	r0, r4
	bl	_ZNSt6locale5facetD2Ev(PLT)
	movs	r1, #12
	mov	r0, r4
	bl	_ZdlPvj(PLT)
	b	.L506
.L625:
	b	.L678
.L641:
	b	.L679
.L610:
	b	.L552
.L627:
	mov	r8, r1
.L557:
	cmp	r8, #1
	bne	.L558
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [sp, #800]
	mov	r1, r8
	ldr	r0, [r3, #-12]
	ldr	r3, [sp, #36]
	add	r3, r3, r0
	mov	r0, r3
.LEHB101:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate(PLT)
	bl	__cxa_rethrow(PLT)
.LEHE101:
.L628:
	mov	r7, r0
	mov	r0, r5
	mov	r8, r1
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r7
	b	.L557
.L614:
	b	.L562
.L609:
	mov	r0, fp
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L552
.L611:
	b	.L595
.L600:
	ldr	r0, [sp, #792]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.LEHB102:
	bl	__cxa_end_cleanup(PLT)
.LEHE102:
.L558:
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [sp, #800]
	movs	r1, #1
	ldr	r0, [r3, #-12]
	ldr	r3, [sp, #36]
	add	r0, r0, r3
.LEHB103:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate(PLT)
.LEHE103:
.LEHB104:
	bl	__cxa_end_catch(PLT)
.LEHE104:
	b	.L555
.L630:
	bl	__cxa_end_catch(PLT)
	b	.L560
.L629:
	bl	__cxa_end_catch(PLT)
	b	.L560
.L640:
	movs	r3, #0
	b	.L532
.L642:
	movs	r3, #1
	b	.L532
.L568:
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r7]
	movs	r1, #1
	ldr	r0, [r3, #-12]
	add	r0, r0, r7
.LEHB105:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate(PLT)
.LEHE105:
.LEHB106:
	bl	__cxa_end_catch(PLT)
.LEHE106:
	b	.L565
.L635:
	bl	__cxa_end_catch(PLT)
	b	.L570
.L634:
	bl	__cxa_end_catch(PLT)
	b	.L570
.L617:
	b	.L581
.L616:
	b	.L597
.L606:
	b	.L588
.L693:
	.align	2
.L692:
	.word	__libc_single_threaded(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA12107:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT12107-.LLSDATTD12107
.LLSDATTD12107:
	.byte	0x1
	.uleb128 .LLSDACSE12107-.LLSDACSB12107
.LLSDACSB12107:
	.uleb128 .LEHB46-.LFB12107
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L598-.LFB12107
	.uleb128 0
	.uleb128 .LEHB47-.LFB12107
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L618-.LFB12107
	.uleb128 0
	.uleb128 .LEHB48-.LFB12107
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L598-.LFB12107
	.uleb128 0
	.uleb128 .LEHB49-.LFB12107
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L599-.LFB12107
	.uleb128 0
	.uleb128 .LEHB50-.LFB12107
	.uleb128 .LEHE50-.LEHB50
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB51-.LFB12107
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L600-.LFB12107
	.uleb128 0
	.uleb128 .LEHB52-.LFB12107
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L601-.LFB12107
	.uleb128 0
	.uleb128 .LEHB53-.LFB12107
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L602-.LFB12107
	.uleb128 0
	.uleb128 .LEHB54-.LFB12107
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L619-.LFB12107
	.uleb128 0
	.uleb128 .LEHB55-.LFB12107
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L620-.LFB12107
	.uleb128 0
	.uleb128 .LEHB56-.LFB12107
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L603-.LFB12107
	.uleb128 0
	.uleb128 .LEHB57-.LFB12107
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L621-.LFB12107
	.uleb128 0
	.uleb128 .LEHB58-.LFB12107
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L603-.LFB12107
	.uleb128 0
	.uleb128 .LEHB59-.LFB12107
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L604-.LFB12107
	.uleb128 0
	.uleb128 .LEHB60-.LFB12107
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L605-.LFB12107
	.uleb128 0
	.uleb128 .LEHB61-.LFB12107
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L606-.LFB12107
	.uleb128 0
	.uleb128 .LEHB62-.LFB12107
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L607-.LFB12107
	.uleb128 0
	.uleb128 .LEHB63-.LFB12107
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L622-.LFB12107
	.uleb128 0
	.uleb128 .LEHB64-.LFB12107
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L607-.LFB12107
	.uleb128 0
	.uleb128 .LEHB65-.LFB12107
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L641-.LFB12107
	.uleb128 0
	.uleb128 .LEHB66-.LFB12107
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L642-.LFB12107
	.uleb128 0
	.uleb128 .LEHB67-.LFB12107
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L640-.LFB12107
	.uleb128 0
	.uleb128 .LEHB68-.LFB12107
	.uleb128 .LEHE68-.LEHB68
	.uleb128 .L608-.LFB12107
	.uleb128 0
	.uleb128 .LEHB69-.LFB12107
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L609-.LFB12107
	.uleb128 0
	.uleb128 .LEHB70-.LFB12107
	.uleb128 .LEHE70-.LEHB70
	.uleb128 .L610-.LFB12107
	.uleb128 0
	.uleb128 .LEHB71-.LFB12107
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L611-.LFB12107
	.uleb128 0
	.uleb128 .LEHB72-.LFB12107
	.uleb128 .LEHE72-.LEHB72
	.uleb128 .L612-.LFB12107
	.uleb128 0
	.uleb128 .LEHB73-.LFB12107
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L613-.LFB12107
	.uleb128 0
	.uleb128 .LEHB74-.LFB12107
	.uleb128 .LEHE74-.LEHB74
	.uleb128 .L623-.LFB12107
	.uleb128 0
	.uleb128 .LEHB75-.LFB12107
	.uleb128 .LEHE75-.LEHB75
	.uleb128 .L625-.LFB12107
	.uleb128 0
	.uleb128 .LEHB76-.LFB12107
	.uleb128 .LEHE76-.LEHB76
	.uleb128 .L624-.LFB12107
	.uleb128 0
	.uleb128 .LEHB77-.LFB12107
	.uleb128 .LEHE77-.LEHB77
	.uleb128 .L614-.LFB12107
	.uleb128 0
	.uleb128 .LEHB78-.LFB12107
	.uleb128 .LEHE78-.LEHB78
	.uleb128 .L628-.LFB12107
	.uleb128 0x3
	.uleb128 .LEHB79-.LFB12107
	.uleb128 .LEHE79-.LEHB79
	.uleb128 .L627-.LFB12107
	.uleb128 0x3
	.uleb128 .LEHB80-.LFB12107
	.uleb128 .LEHE80-.LEHB80
	.uleb128 .L614-.LFB12107
	.uleb128 0
	.uleb128 .LEHB81-.LFB12107
	.uleb128 .LEHE81-.LEHB81
	.uleb128 .L633-.LFB12107
	.uleb128 0x3
	.uleb128 .LEHB82-.LFB12107
	.uleb128 .LEHE82-.LEHB82
	.uleb128 .L632-.LFB12107
	.uleb128 0x3
	.uleb128 .LEHB83-.LFB12107
	.uleb128 .LEHE83-.LEHB83
	.uleb128 .L614-.LFB12107
	.uleb128 0
	.uleb128 .LEHB84-.LFB12107
	.uleb128 .LEHE84-.LEHB84
	.uleb128 .L615-.LFB12107
	.uleb128 0
	.uleb128 .LEHB85-.LFB12107
	.uleb128 .LEHE85-.LEHB85
	.uleb128 .L614-.LFB12107
	.uleb128 0
	.uleb128 .LEHB86-.LFB12107
	.uleb128 .LEHE86-.LEHB86
	.uleb128 .L616-.LFB12107
	.uleb128 0
	.uleb128 .LEHB87-.LFB12107
	.uleb128 .LEHE87-.LEHB87
	.uleb128 .L617-.LFB12107
	.uleb128 0
	.uleb128 .LEHB88-.LFB12107
	.uleb128 .LEHE88-.LEHB88
	.uleb128 .L614-.LFB12107
	.uleb128 0
	.uleb128 .LEHB89-.LFB12107
	.uleb128 .LEHE89-.LEHB89
	.uleb128 .L637-.LFB12107
	.uleb128 0x3
	.uleb128 .LEHB90-.LFB12107
	.uleb128 .LEHE90-.LEHB90
	.uleb128 .L636-.LFB12107
	.uleb128 0x3
	.uleb128 .LEHB91-.LFB12107
	.uleb128 .LEHE91-.LEHB91
	.uleb128 .L617-.LFB12107
	.uleb128 0
	.uleb128 .LEHB92-.LFB12107
	.uleb128 .LEHE92-.LEHB92
	.uleb128 .L631-.LFB12107
	.uleb128 0
	.uleb128 .LEHB93-.LFB12107
	.uleb128 .LEHE93-.LEHB93
	.uleb128 .L626-.LFB12107
	.uleb128 0
	.uleb128 .LEHB94-.LFB12107
	.uleb128 .LEHE94-.LEHB94
	.uleb128 .L606-.LFB12107
	.uleb128 0
	.uleb128 .LEHB95-.LFB12107
	.uleb128 .LEHE95-.LEHB95
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB96-.LFB12107
	.uleb128 .LEHE96-.LEHB96
	.uleb128 .L634-.LFB12107
	.uleb128 0
	.uleb128 .LEHB97-.LFB12107
	.uleb128 .LEHE97-.LEHB97
	.uleb128 .L638-.LFB12107
	.uleb128 0
	.uleb128 .LEHB98-.LFB12107
	.uleb128 .LEHE98-.LEHB98
	.uleb128 .L639-.LFB12107
	.uleb128 0
	.uleb128 .LEHB99-.LFB12107
	.uleb128 .LEHE99-.LEHB99
	.uleb128 .L617-.LFB12107
	.uleb128 0
	.uleb128 .LEHB100-.LFB12107
	.uleb128 .LEHE100-.LEHB100
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB101-.LFB12107
	.uleb128 .LEHE101-.LEHB101
	.uleb128 .L629-.LFB12107
	.uleb128 0
	.uleb128 .LEHB102-.LFB12107
	.uleb128 .LEHE102-.LEHB102
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB103-.LFB12107
	.uleb128 .LEHE103-.LEHB103
	.uleb128 .L630-.LFB12107
	.uleb128 0
	.uleb128 .LEHB104-.LFB12107
	.uleb128 .LEHE104-.LEHB104
	.uleb128 .L626-.LFB12107
	.uleb128 0
	.uleb128 .LEHB105-.LFB12107
	.uleb128 .LEHE105-.LEHB105
	.uleb128 .L635-.LFB12107
	.uleb128 0
	.uleb128 .LEHB106-.LFB12107
	.uleb128 .LEHE106-.LEHB106
	.uleb128 .L631-.LFB12107
	.uleb128 0
.LLSDACSE12107:
	.byte	0x2
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align	2
	.word	0
	.word	_ZTIN10__cxxabiv115__forced_unwindE(TARGET2)
.LLSDATT12107:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.weak	_ZTS2Up
	.section	.rodata._ZTS2Up,"aG",%progbits,_ZTS2Up,comdat
	.align	2
	.type	_ZTS2Up, %object
	.size	_ZTS2Up, 4
_ZTS2Up:
	.ascii	"2Up\000"
	.weak	_ZTI2Up
	.section	.data.rel.ro._ZTI2Up,"awG",%progbits,_ZTI2Up,comdat
	.align	2
	.type	_ZTI2Up, %object
	.size	_ZTI2Up, 12
_ZTI2Up:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS2Up
	.word	_ZTISt7collateIcE
	.weak	_ZTS1PIcE
	.section	.rodata._ZTS1PIcE,"aG",%progbits,_ZTS1PIcE,comdat
	.align	2
	.type	_ZTS1PIcE, %object
	.size	_ZTS1PIcE, 6
_ZTS1PIcE:
	.ascii	"1PIcE\000"
	.weak	_ZTI1PIcE
	.section	.data.rel.ro._ZTI1PIcE,"awG",%progbits,_ZTI1PIcE,comdat
	.align	2
	.type	_ZTI1PIcE, %object
	.size	_ZTI1PIcE, 12
_ZTI1PIcE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS1PIcE
	.word	_ZTISt8numpunctIcE
	.weak	_ZTS1PIwE
	.section	.rodata._ZTS1PIwE,"aG",%progbits,_ZTS1PIwE,comdat
	.align	2
	.type	_ZTS1PIwE, %object
	.size	_ZTS1PIwE, 6
_ZTS1PIwE:
	.ascii	"1PIwE\000"
	.weak	_ZTI1PIwE
	.section	.data.rel.ro._ZTI1PIwE,"awG",%progbits,_ZTI1PIwE,comdat
	.align	2
	.type	_ZTI1PIwE, %object
	.size	_ZTI1PIwE, 12
_ZTI1PIwE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS1PIwE
	.word	_ZTISt8numpunctIwE
	.weak	_ZTV2Up
	.section	.data.rel.ro._ZTV2Up,"awG",%progbits,_ZTV2Up,comdat
	.align	2
	.type	_ZTV2Up, %object
	.size	_ZTV2Up, 28
_ZTV2Up:
	.word	0
	.word	_ZTI2Up
	.word	_ZN2UpD1Ev
	.word	_ZN2UpD0Ev
	.word	_ZNK2Up10do_compareEPKcS1_S1_S1_
	.word	_ZNKSt7collateIcE12do_transformEPKcS2_
	.word	_ZNKSt7collateIcE7do_hashEPKcS2_
	.weak	_ZTV1PIcE
	.section	.data.rel.ro._ZTV1PIcE,"awG",%progbits,_ZTV1PIcE,comdat
	.align	2
	.type	_ZTV1PIcE, %object
	.size	_ZTV1PIcE, 36
_ZTV1PIcE:
	.word	0
	.word	_ZTI1PIcE
	.word	_ZN1PIcED1Ev
	.word	_ZN1PIcED0Ev
	.word	_ZNK1PIcE16do_decimal_pointEv
	.word	_ZNK1PIcE16do_thousands_sepEv
	.word	_ZNK1PIcE11do_groupingEv
	.word	_ZNK1PIcE11do_truenameEv
	.word	_ZNKSt8numpunctIcE12do_falsenameEv
	.weak	_ZTV1PIwE
	.section	.data.rel.ro._ZTV1PIwE,"awG",%progbits,_ZTV1PIwE,comdat
	.align	2
	.type	_ZTV1PIwE, %object
	.size	_ZTV1PIwE, 36
_ZTV1PIwE:
	.word	0
	.word	_ZTI1PIwE
	.word	_ZN1PIwED1Ev
	.word	_ZN1PIwED0Ev
	.word	_ZNK1PIwE16do_decimal_pointEv
	.word	_ZNK1PIwE16do_thousands_sepEv
	.word	_ZNK1PIwE11do_groupingEv
	.word	_ZNK1PIwE11do_truenameEv
	.word	_ZNKSt8numpunctIwE12do_falsenameEv
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
