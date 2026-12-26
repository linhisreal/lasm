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
	.file	"patterns.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5stopsPKcPK4stati, %function
_ZL5stopsPKcPK4stati:
	.fnstart
.LFB2123:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r2, #0
	ite	eq
	moveq	r0, #42
	movne	r0, #0
	bx	lr
	.cantunwind
	.fnend
	.size	_ZL5stopsPKcPK4stati, .-_ZL5stopsPKcPK4stati
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_, %function
_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_:
	.fnstart
.LFB2129:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	remove(PLT)
	.cantunwind
	.fnend
	.size	_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_, .-_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC17:
	.ascii	"%s %d:\000"
	.align	2
.LC18:
	.ascii	" %s\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5globsPKci, %function
_ZL5globsPKci:
	.fnstart
.LFB2106:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	movs	r2, #36
	mov	r4, r1
	.pad #40
	sub	sp, sp, #40
	mov	r5, r0
	add	r6, sp, #4
	movs	r1, #0
	mov	r0, r6
	bl	memset(PLT)
	mov	r1, r4
	mov	r3, r6
	movs	r2, #0
	mov	r0, r5
	bl	__glob64_time64(PLT)
	ldr	r1, .L14
	mov	r4, r0
	mov	r3, r0
.LPIC0:
	add	r1, pc
	mov	r2, r5
	movs	r0, #2
	bl	__printf_chk(PLT)
	cbnz	r4, .L7
	ldr	r3, [sp, #4]
	ldr	r5, .L14+4
.LPIC1:
	add	r5, pc
	cbz	r3, .L9
.L8:
	ldr	r3, [sp, #8]
	mov	r1, r5
	movs	r0, #2
	ldr	r2, [r3, r4, lsl #2]
	adds	r4, r4, #1
	bl	__printf_chk(PLT)
	ldr	r3, [sp, #4]
	cmp	r3, r4
	bhi	.L8
.L9:
	movs	r0, #10
	bl	putchar(PLT)
	mov	r0, r6
	bl	__globfree64_time64(PLT)
.L6:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L7:
	movs	r0, #10
	bl	putchar(PLT)
	b	.L6
.L15:
	.align	2
.L14:
	.word	.LC17-(.LPIC0+4)
	.word	.LC18-(.LPIC1+4)
	.fnend
	.size	_ZL5globsPKci, .-_ZL5globsPKci
	.section	.rodata.str1.4
	.align	2
.LC19:
	.ascii	" [%s]\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5wordsPKci, %function
_ZL5wordsPKci:
	.fnstart
.LFB2107:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r2, r1
	mov	r5, r0
	.pad #16
	sub	sp, sp, #16
	add	r6, sp, #4
	mov	r1, r6
	bl	wordexp(PLT)
	ldr	r1, .L24
	mov	r4, r0
	mov	r3, r0
.LPIC2:
	add	r1, pc
	mov	r2, r5
	movs	r0, #2
	bl	__printf_chk(PLT)
	cbnz	r4, .L17
	ldr	r3, [sp, #4]
	ldr	r5, .L24+4
.LPIC3:
	add	r5, pc
	cbz	r3, .L19
.L18:
	ldr	r3, [sp, #8]
	mov	r1, r5
	movs	r0, #2
	ldr	r2, [r3, r4, lsl #2]
	adds	r4, r4, #1
	bl	__printf_chk(PLT)
	ldr	r3, [sp, #4]
	cmp	r3, r4
	bhi	.L18
.L19:
	movs	r0, #10
	bl	putchar(PLT)
	mov	r0, r6
	bl	wordfree(PLT)
.L16:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L17:
	movs	r0, #10
	bl	putchar(PLT)
	b	.L16
.L25:
	.align	2
.L24:
	.word	.LC17-(.LPIC2+4)
	.word	.LC19-(.LPIC3+4)
	.fnend
	.size	_ZL5wordsPKci, .-_ZL5wordsPKci
	.section	.rodata.str1.4
	.align	2
.LC20:
	.ascii	"-\000"
	.align	2
.LC21:
	.ascii	"%s>%s\000"
	.align	2
.LC22:
	.ascii	" %s\012\000"
	.align	2
.LC23:
	.ascii	" %d %s left %d:\000"
	.align	2
.LC24:
	.ascii	" %02x\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL7convertPKcS0_S0_jj, %function
_ZL7convertPKcS0_S0_jj:
	.fnstart
.LFB2125:
	@ args = 4, pretend = 0, frame = 120
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r7, r0
	.pad #132
	sub	sp, sp, #132
	mov	r5, r2
	str	r3, [sp, #12]
	bl	iconv_open(PLT)
	ldr	r1, .L38
	mov	r2, r4
	mov	r6, r0
	mov	r3, r7
.LPIC6:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	adds	r2, r6, #1
	beq	.L36
	add	r3, sp, #152
	add	r2, sp, #12
	str	r3, [sp]
	add	r1, sp, #20
	add	r3, sp, #24
	mov	r0, r6
	add	r4, sp, #28
	strd	r5, r4, [sp, #20]
	bl	iconv(PLT)
	mov	r5, r0
	adds	r3, r0, #1
	beq	.L29
	ldr	r3, .L38+4
.LPIC5:
	add	r3, pc
.L30:
	ldr	r1, [sp, #12]
	mov	r2, r5
	str	r1, [sp]
	movs	r0, #2
	ldr	r1, .L38+8
.LPIC8:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r3, [sp, #24]
	cmp	r3, r4
	bls	.L31
	ldr	r5, .L38+12
.LPIC9:
	add	r5, pc
.L32:
	ldrb	r2, [r4], #1	@ zero_extendqisi2
	mov	r1, r5
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r3, [sp, #24]
	cmp	r3, r4
	bhi	.L32
.L31:
	movs	r0, #10
	bl	putchar(PLT)
	mov	r0, r6
	bl	iconv_close(PLT)
.L26:
	add	sp, sp, #132
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L29:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	cbnz	r0, .L37
	ldr	r3, .L38+16
.LPIC4:
	add	r3, pc
	b	.L30
.L37:
	bl	strerror(PLT)
	mov	r3, r0
	b	.L30
.L36:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L38+20
	mov	r2, r0
	movs	r0, #2
.LPIC7:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L26
.L39:
	.align	2
.L38:
	.word	.LC21-(.LPIC6+4)
	.word	.LC20-(.LPIC5+4)
	.word	.LC23-(.LPIC8+4)
	.word	.LC24-(.LPIC9+4)
	.word	.LC20-(.LPIC4+4)
	.word	.LC22-(.LPIC7+4)
	.fnend
	.size	_ZL7convertPKcS0_S0_jj, .-_ZL7convertPKcS0_S0_jj
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0:
	.fnstart
.LFB2790:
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
	bhi	.L50
	ldr	r0, [r0]
	cmp	r4, #1
	bne	.L43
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
.L43:
	cbnz	r4, .L42
	movs	r3, #0
	str	r4, [r5, #4]
	strb	r3, [r0, r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L50:
	movs	r2, #0
	add	r1, sp, #4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj(PLT)
	ldr	r3, [sp, #4]
	str	r3, [r5, #8]
	str	r0, [r5]
.L42:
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
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",%progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, %function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev:
	.fnstart
.LFB2783:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldrd	r4, r6, [r0]
	cmp	r4, r6
	beq	.L52
	add	r5, r4, #8
.L54:
	ldr	r0, [r5, #-8]
	cmp	r0, r5
	beq	.L53
	ldr	r1, [r4, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L53:
	adds	r4, r4, #24
	adds	r5, r5, #24
	cmp	r6, r4
	bne	.L54
	ldr	r6, [r7]
.L52:
	cbz	r6, .L55
	ldr	r1, [r7, #8]
	mov	r0, r6
	subs	r1, r1, r6
	bl	_ZdlPvj(PLT)
.L55:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, pc}
	.cantunwind
	.fnend
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
	.thumb_set _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0, %function
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0:
	.fnstart
.LFB2794:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	ldr	r7, [r0, #4]
	sub	sp, sp, #36
	mov	r4, r0
	ldr	r9, [r5], #8
	add	r3, sp, #16
	cmp	r9, r5
	str	r3, [sp, #4]
	str	r3, [sp, #8]
	beq	.L104
	ldr	r3, [r0, #8]
	str	r9, [sp, #8]
	str	r3, [sp, #16]
.L63:
	mov	r8, #0
	str	r5, [r4]
	str	r8, [r4, #4]
	subs	r4, r4, #16
	strb	r8, [r4, #24]
	str	r7, [sp, #12]
	b	.L64
.L65:
	cmp	r10, r4
	beq	.L66
	ldr	r3, [r4]
	ldr	r2, [r4, #24]
	strd	r10, r6, [r4, #16]
	str	r3, [r4, #24]
	cbz	r5, .L72
	str	r5, [r4, #-8]
	str	r2, [r4]
.L69:
	str	r8, [r4, #-4]
	subs	r4, r4, #24
	strb	r8, [r5]
	ldr	r5, [r4, #16]
	ldrd	r9, r7, [sp, #8]
.L64:
	add	fp, r4, #16
	ldrd	r10, r6, [r4, #-8]
	cmp	r6, r7
	mov	r2, r6
	it	cs
	movcs	r2, r7
	cbz	r2, .L73
	mov	r1, r10
	mov	r0, r9
	bl	memcmp(PLT)
	cbnz	r0, .L74
.L73:
	subs	r0, r7, r6
.L74:
	cmp	r0, #0
	bge	.L105
	add	r3, r4, #24
	cmp	r5, r3
	bne	.L65
	cmp	r10, r4
	beq	.L66
	ldr	r3, [r4]
	strd	r10, r6, [r4, #16]
	str	r3, [r4, #24]
.L72:
	mov	r5, r4
	str	r4, [r4, #-8]
	b	.L69
.L66:
	sub	r3, r4, #8
	cmp	fp, r3
	beq	.L85
	cbz	r6, .L70
	cmp	r6, #1
	beq	.L106
	mov	r2, r6
	mov	r0, r5
	mov	r1, r10
	bl	memcpy(PLT)
	ldr	r6, [r4, #-4]
	ldr	r5, [r4, #16]
.L70:
	str	r6, [r4, #20]
	strb	r8, [r5, r6]
	ldr	r5, [r4, #-8]
	b	.L69
.L105:
	add	r3, fp, #8
	cmp	r5, r3
	ldr	r3, [sp, #4]
	beq	.L107
	cmp	r9, r3
	beq	.L77
	ldr	r3, [sp, #16]
	ldr	r2, [fp, #8]
	str	r9, [fp]
	str	r7, [fp, #4]
	str	r3, [fp, #8]
	cbz	r5, .L83
	str	r5, [sp, #8]
	str	r2, [sp, #16]
.L82:
	movs	r3, #0
	str	r3, [sp, #12]
	strb	r3, [r5]
	ldrd	r3, r0, [sp, #4]
	cmp	r0, r3
	beq	.L61
	ldr	r1, [sp, #16]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L61:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L106:
	ldrb	r3, [r10]	@ zero_extendqisi2
	strb	r3, [r5]
	ldr	r6, [r4, #-4]
	ldr	r5, [r4, #16]
	str	r6, [r4, #20]
	strb	r8, [r5, r6]
	ldr	r5, [r4, #-8]
	b	.L69
.L107:
	cmp	r9, r3
	beq	.L77
	ldr	r3, [sp, #16]
	strd	r9, r7, [fp]
	str	r3, [fp, #8]
.L83:
	ldr	r3, [sp, #4]
	str	r3, [sp, #8]
	add	r3, sp, #16
	mov	r5, r3
	str	r3, [sp, #4]
	b	.L82
.L104:
	mov	r1, r9
	adds	r2, r7, #1
	mov	r0, r3
	mov	r9, r3
	bl	memcpy(PLT)
	b	.L63
.L77:
	cbz	r7, .L80
	cmp	r7, #1
	beq	.L108
	mov	r2, r7
	mov	r0, r5
	mov	r1, r9
	bl	memcpy(PLT)
	ldr	r7, [sp, #12]
	ldr	r5, [fp]
.L80:
	movs	r3, #0
	str	r7, [fp, #4]
	strb	r3, [r5, r7]
	ldr	r5, [sp, #8]
	b	.L82
.L85:
	mov	r5, r10
	b	.L69
.L108:
	ldrb	r3, [r9]	@ zero_extendqisi2
	strb	r3, [r5]
	ldr	r7, [sp, #12]
	ldr	r5, [fp]
	b	.L80
	.cantunwind
	.fnend
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0, .-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0, %function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0:
	.fnstart
.LFB2798:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, r1
	beq	.L160
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r9, r0, #24
	cmp	r1, r9
	sub	sp, sp, #52
	beq	.L109
	add	r3, sp, #32
	add	r7, r0, #48
	str	r3, [sp, #4]
	movs	r6, #0
	add	r3, r0, #8
	mov	r10, r0
	str	r3, [sp, #16]
	str	r1, [sp, #8]
	b	.L137
.L114:
	mov	r0, r9
	add	r9, r9, #24
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0(PLT)
.L136:
	ldr	r3, [sp, #8]
	adds	r7, r7, #24
	cmp	r3, r8
	beq	.L109
.L137:
	ldr	r4, [r7, #-20]
	mov	r8, r7
	ldr	r5, [r10, #4]
	mov	r2, r4
	ldr	fp, [r7, #-24]
	cmp	r4, r5
	ldr	r1, [r10]
	it	cs
	movcs	r2, r5
	cbz	r2, .L112
	mov	r0, fp
	bl	memcmp(PLT)
	cbnz	r0, .L113
.L112:
	subs	r0, r4, r5
.L113:
	cmp	r0, #0
	bge	.L114
	ldr	r3, [sp, #4]
	sub	r5, r7, #16
	cmp	fp, r5
	str	r3, [sp, #24]
	beq	.L115
	ldr	r2, [r7, #-16]
	str	fp, [sp, #24]
	str	r2, [sp, #32]
.L116:
	sub	fp, r9, r10
	str	r4, [sp, #28]
	cmp	fp, #0
	strd	r5, r6, [r7, #-24]
	strb	r6, [r7, #-16]
	ble	.L117
	add	r9, r9, #24
	sub	r5, r7, #40
	sub	fp, r9, fp
	mov	r4, r7
	str	r3, [sp, #12]
	mov	r3, r9
	mov	r9, r8
	mov	r8, r7
	mov	r7, fp
	b	.L126
.L118:
	cmp	r5, r1
	beq	.L119
	ldr	r2, [r4, #-44]
	str	r2, [r4, #-20]
	ldr	r2, [r4, #-40]
	str	r1, [r4, #-24]
	ldr	r1, [r4, #-16]
	str	r2, [r4, #-16]
	cbz	r0, .L125
	str	r1, [r4, #-40]
	sub	fp, r4, #24
	mov	r1, r0
	str	r0, [r4, #-48]
.L122:
	str	r6, [r4, #-44]
	subs	r5, r5, #24
	mov	r4, fp
	cmp	fp, r7
	strb	r6, [r1]
	beq	.L163
.L126:
	ldr	r0, [r4, #-24]
	sub	r2, r4, #16
	ldr	r1, [r4, #-48]
	cmp	r0, r2
	bne	.L118
	cmp	r5, r1
	beq	.L119
	ldr	r2, [r4, #-44]
	str	r2, [r4, #-20]
	ldr	r2, [r4, #-40]
	str	r1, [r4, #-24]
	str	r2, [r4, #-16]
.L125:
	mov	r1, r5
	sub	fp, r4, #24
	str	r5, [r4, #-48]
	cmp	fp, r7
	str	r6, [r4, #-44]
	sub	r5, r5, #24
	mov	r4, fp
	strb	r6, [r1]
	bne	.L126
.L163:
	ldr	r0, [r10]
	mov	r7, r8
	ldr	r2, [sp, #16]
	mov	r8, r9
	mov	r1, r0
	mov	r9, r3
	cmp	r0, r2
	ldr	r3, [sp, #12]
	beq	.L138
.L127:
	ldrd	r4, r2, [sp, #24]
	ldr	r5, [sp, #4]
	cmp	r4, r5
	beq	.L128
	strd	r4, r2, [r10]
	ldr	r2, [sp, #32]
	ldr	r4, [r10, #8]
	str	r2, [r10, #8]
	cmp	r0, #0
	beq	.L134
	str	r0, [sp, #24]
	str	r4, [sp, #32]
.L133:
	str	r6, [sp, #28]
	strb	r6, [r1]
	ldr	r0, [sp, #24]
	cmp	r0, r3
	beq	.L136
	ldr	r1, [sp, #32]
	adds	r7, r7, #24
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
	ldr	r3, [sp, #8]
	cmp	r3, r8
	bne	.L137
.L109:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L119:
	ldr	r2, [r4, #-44]
	sub	fp, r4, #24
	cbz	r2, .L123
	cmp	r2, #1
	beq	.L164
	str	r3, [sp, #20]
	bl	memcpy(PLT)
	ldr	r0, [r4, #-24]
	ldr	r2, [r4, #-44]
	ldr	r3, [sp, #20]
.L123:
	str	r2, [r4, #-20]
	strb	r6, [r0, r2]
	ldr	r1, [r4, #-48]
	b	.L122
.L117:
	mov	r2, r10
	add	r9, r9, #24
	ldr	r0, [r2], #8
	mov	r1, r0
	cmp	r0, r2
	bne	.L127
.L138:
	ldrd	r1, r2, [sp, #24]
	ldr	r4, [sp, #4]
	cmp	r1, r4
	beq	.L128
	ldr	r3, [sp, #32]
	strd	r1, r2, [r10]
	str	r3, [r10, #8]
.L134:
	ldr	r3, [sp, #4]
	str	r3, [sp, #24]
	add	r3, sp, #32
	mov	r1, r3
	b	.L133
.L164:
	ldrb	r2, [r1]	@ zero_extendqisi2
	strb	r2, [r0]
	ldr	r0, [r4, #-24]
	ldr	r2, [r4, #-44]
	b	.L123
.L115:
	ldr	r0, [sp, #4]
	adds	r2, r4, #1
	mov	r1, r5
	str	r3, [sp, #12]
	bl	memcpy(PLT)
	ldr	r3, [sp, #12]
	b	.L116
.L128:
	cbz	r2, .L131
	cmp	r2, #1
	beq	.L165
	ldr	r1, [sp, #4]
	str	r3, [sp, #12]
	bl	memcpy(PLT)
	ldr	r0, [r10]
	ldr	r2, [sp, #28]
	ldr	r3, [sp, #12]
.L131:
	movs	r1, #0
	str	r2, [r10, #4]
	strb	r1, [r0, r2]
	ldr	r1, [sp, #24]
	b	.L133
.L165:
	ldrb	r2, [sp, #32]	@ zero_extendqisi2
	strb	r2, [r0]
	ldr	r2, [sp, #28]
	ldr	r0, [r10]
	b	.L131
.L160:
	bx	lr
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
.LFB2800:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	ip, r2, #-1
	mov	r6, r2
	sub	sp, sp, #60
	add	ip, ip, ip, lsr #31
	mov	fp, r0
	mov	r8, r3
	asr	ip, ip, #1
	cmp	r1, ip
	str	r1, [sp, #16]
	bge	.L167
	mov	r9, r1
	mov	r10, #24
	strd	ip, r2, [sp, #20]
	str	r3, [sp, #28]
	b	.L179
.L170:
	add	r3, r6, #8
	cmp	r0, r3
	beq	.L218
.L171:
	add	r3, r4, #8
	cmp	r3, r8
	beq	.L172
	ldr	r1, [r6, #8]
	str	r8, [fp, r9]
	str	r7, [r6, #4]
	ldr	r2, [r4, #8]
	str	r2, [r6, #8]
	cmp	r0, #0
	beq	.L221
	mov	r9, r5
	str	r0, [r4]
	str	r1, [r4, #8]
.L175:
	movs	r3, #0
	str	r3, [r4, #4]
	strb	r3, [r0]
	ldr	r3, [sp, #20]
	cmp	r5, r3
	bge	.L257
.L179:
	add	r5, r9, #1
	lsls	r5, r5, #1
	subs	r3, r5, #1
	str	r3, [sp]
	mul	r2, r10, r5
	mul	r3, r10, r3
	add	r4, fp, r2
	ldr	r8, [fp, r2]
	add	r2, fp, r3
	ldr	r7, [r4, #4]
	ldr	r1, [fp, r3]
	ldr	r3, [r2, #4]
	str	r2, [sp, #4]
	mov	r2, r7
	cmp	r7, r3
	it	cs
	movcs	r2, r3
	cbz	r2, .L168
	mov	r0, r8
	strd	r1, r3, [sp, #8]
	bl	memcmp(PLT)
	mov	r2, r0
	ldrd	r1, r3, [sp, #8]
	cbnz	r0, .L169
.L168:
	subs	r2, r7, r3
.L169:
	mul	r9, r10, r9
	cmp	r2, #0
	add	r6, fp, r9
	ldr	r0, [fp, r9]
	bge	.L170
	add	r2, r6, #8
	mov	r8, r1
	ldrd	r5, r4, [sp]
	mov	r7, r3
	cmp	r0, r2
	bne	.L171
.L218:
	add	r3, r4, #8
	cmp	r3, r8
	beq	.L172
	str	r8, [fp, r9]
	mov	r0, r3
	str	r7, [r6, #4]
	mov	r9, r5
	ldr	r3, [r4, #8]
	str	r3, [r6, #8]
.L178:
	str	r0, [r4]
	b	.L175
.L172:
	cmp	r4, r6
	beq	.L220
	cbz	r7, .L176
	cmp	r7, #1
	beq	.L258
	mov	r2, r7
	mov	r1, r8
	bl	memcpy(PLT)
	ldr	r0, [fp, r9]
	ldr	r7, [r4, #4]
.L176:
	str	r7, [r6, #4]
	mov	r3, #0
	strb	r3, [r0, r7]
	mov	r9, r5
	ldr	r0, [r4]
	b	.L175
.L257:
	ldrd	r6, r8, [sp, #24]
.L180:
	lsls	r3, r6, #31
	bmi	.L181
	subs	r6, r6, #2
	add	r6, r6, r6, lsr #31
	cmp	r9, r6, asr #1
	beq	.L259
.L182:
	mov	r5, r8
	add	r7, sp, #40
	ldr	r2, [r8, #4]
	str	r7, [sp, #32]
	ldr	r1, [r5], #8
	cmp	r1, r5
	beq	.L191
.L217:
	ldr	r3, [r8, #8]
	str	r1, [sp, #32]
	str	r3, [sp, #40]
.L192:
	add	r6, r9, #-1
	mov	r3, r2
	str	r2, [sp, #36]
	movs	r2, #0
	add	r6, r6, r6, lsr #31
	str	r2, [r8, #4]
	strb	r2, [r8, #8]
	ldr	r2, [sp, #16]
	asrs	r6, r6, #1
	str	r5, [r8]
	cmp	r2, r9
	bge	.L193
	str	r7, [sp, #8]
	b	.L206
.L197:
	cmp	r10, r3
	beq	.L198
	ldr	r1, [r4, #8]
	str	r10, [fp, r9]
	str	r7, [r4, #4]
	ldr	r2, [r5, #8]
	str	r2, [r4, #8]
	cmp	r0, #0
	beq	.L225
	str	r0, [fp, r8]
	str	r1, [r5, #8]
.L201:
	subs	r3, r6, #1
	movs	r2, #0
	str	r2, [r5, #4]
	add	r3, r3, r3, lsr #31
	strb	r2, [r0]
	asrs	r2, r3, #1
	ldr	r3, [sp, #16]
	cmp	r3, r6
	bge	.L260
	ldrd	r1, r3, [sp, #32]
	mov	r9, r6
	mov	r6, r2
.L206:
	movs	r2, #24
	mul	r8, r2, r6
	add	r5, fp, r8
	ldr	r10, [fp, r8]
	ldr	r7, [r5, #4]
	cmp	r7, r3
	mov	r2, r7
	it	cs
	movcs	r2, r3
	cbz	r2, .L194
	mov	r0, r10
	strd	r1, r3, [sp]
	bl	memcmp(PLT)
	mov	r2, r0
	ldrd	r1, r3, [sp]
	cbnz	r0, .L195
.L194:
	subs	r2, r7, r3
.L195:
	movs	r0, #24
	cmp	r2, #0
	mul	r9, r0, r9
	add	r4, fp, r9
	ldr	r0, [fp, r9]
	bge	.L255
	add	r3, r4, #8
	cmp	r0, r3
	add	r3, r5, #8
	bne	.L197
	cmp	r10, r3
	beq	.L198
	str	r10, [fp, r9]
	mov	r0, r3
	str	r7, [r4, #4]
	ldr	r3, [r5, #8]
	str	r3, [r4, #8]
.L204:
	str	r0, [fp, r8]
	b	.L201
.L198:
	cmp	r5, r4
	beq	.L224
	cbz	r7, .L202
	cmp	r7, #1
	beq	.L261
	mov	r2, r7
	mov	r1, r10
	bl	memcpy(PLT)
	ldr	r0, [fp, r9]
	ldr	r7, [r5, #4]
.L202:
	str	r7, [r4, #4]
	mov	r3, #0
	strb	r3, [r0, r7]
	ldr	r0, [fp, r8]
	b	.L201
.L225:
	mov	r0, r3
	b	.L204
.L221:
	mov	r0, r3
	mov	r9, r5
	b	.L178
.L181:
	mov	r5, r8
	add	r7, sp, #40
	ldr	r2, [r8, #4]
	str	r7, [sp, #32]
	ldr	r1, [r5], #8
	cmp	r5, r1
	bne	.L217
.L191:
	adds	r2, r2, #1
	mov	r1, r5
	mov	r0, r7
	bl	memcpy(PLT)
	ldr	r2, [r8, #4]
	mov	r1, r7
	b	.L192
.L261:
	ldrb	r3, [r10]	@ zero_extendqisi2
	strb	r3, [r0]
	mov	r3, #0
	ldr	r0, [fp, r9]
	ldr	r7, [r5, #4]
	str	r7, [r4, #4]
	strb	r3, [r0, r7]
	ldr	r0, [fp, r8]
	b	.L201
.L258:
	ldrb	r3, [r8]	@ zero_extendqisi2
	strb	r3, [r0]
	mov	r3, #0
	ldr	r0, [fp, r9]
	mov	r9, r5
	ldr	r7, [r4, #4]
	str	r7, [r6, #4]
	strb	r3, [r0, r7]
	ldr	r0, [r4]
	b	.L175
.L255:
	mov	r2, r4
	ldr	r7, [sp, #8]
	ldr	r0, [r2], #8
	cmp	r0, r2
	beq	.L216
.L207:
	cmp	r1, r7
	beq	.L208
	str	r1, [r4]
	ldr	r1, [sp, #40]
	ldr	r2, [r4, #8]
	str	r3, [r4, #4]
	str	r1, [r4, #8]
	cbz	r0, .L214
	str	r0, [sp, #32]
	str	r2, [sp, #40]
.L213:
	movs	r3, #0
	str	r3, [sp, #36]
	strb	r3, [r0]
	ldr	r0, [sp, #32]
	cmp	r0, r7
	beq	.L166
	ldr	r1, [sp, #40]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L166:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L260:
	mov	r4, r5
	ldr	r7, [sp, #8]
	mov	r2, r4
	ldrd	r1, r3, [sp, #32]
	ldr	r0, [r2], #8
	cmp	r0, r2
	bne	.L207
.L216:
	cmp	r1, r7
	beq	.L262
	ldr	r2, [sp, #40]
	strd	r1, r3, [r4]
	str	r2, [r4, #8]
.L214:
	str	r7, [sp, #32]
	add	r7, sp, #40
	mov	r0, r7
	b	.L213
.L259:
	lsl	r3, r9, #1
	movs	r5, #24
	add	r9, r3, #1
	mla	r5, r3, r5, r5
	mov	r3, r4
	add	r6, fp, r5
	ldr	r0, [r3], #8
	ldr	r1, [fp, r5]
	cmp	r0, r3
	ldr	r2, [r6, #4]
	add	r3, r6, #8
	beq	.L263
	cmp	r3, r1
	beq	.L184
	strd	r1, r2, [r4]
	ldr	r1, [r4, #8]
	ldr	r2, [r6, #8]
	str	r2, [r4, #8]
	cmp	r0, #0
	beq	.L223
	str	r0, [fp, r5]
	str	r1, [r6, #8]
.L187:
	movs	r3, #0
	mov	r4, r6
	str	r3, [r6, #4]
	strb	r3, [r0]
	b	.L182
.L262:
	mov	r0, r2
.L208:
	cbz	r3, .L211
	cmp	r3, #1
	beq	.L264
	mov	r2, r3
	mov	r1, r7
	bl	memcpy(PLT)
	ldr	r3, [sp, #36]
.L211:
	ldr	r1, [r4]
	movs	r2, #0
	str	r3, [r4, #4]
	strb	r2, [r1, r3]
	ldr	r0, [sp, #32]
	b	.L213
.L224:
	mov	r0, r10
	b	.L201
.L220:
	mov	r9, r5
	b	.L175
.L167:
	ldr	r3, [sp, #16]
	movs	r4, #24
	mov	r9, r3
	mla	r4, r4, r3, r0
	b	.L180
.L193:
	mov	r2, r4
	ldr	r0, [r2], #8
	cmp	r0, r2
	bne	.L207
	mov	r2, r0
	b	.L216
.L264:
	ldrb	r3, [sp, #40]	@ zero_extendqisi2
	strb	r3, [r0]
	ldr	r3, [sp, #36]
	b	.L211
.L184:
	cmp	r6, r4
	beq	.L222
	cbz	r2, .L188
	cmp	r2, #1
	beq	.L265
	bl	memcpy(PLT)
	ldr	r2, [r6, #4]
	ldr	r0, [r4]
.L188:
	movs	r3, #0
	str	r2, [r4, #4]
	strb	r3, [r0, r2]
	ldr	r0, [fp, r5]
	b	.L187
.L263:
	cmp	r3, r1
	beq	.L184
	strd	r1, r2, [r4]
	mov	r0, r3
	ldr	r3, [r6, #8]
	str	r3, [r4, #8]
.L190:
	str	r0, [fp, r5]
	b	.L187
.L223:
	mov	r0, r3
	b	.L190
.L265:
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [r0]
	ldr	r2, [r6, #4]
	ldr	r0, [r4]
	b	.L188
.L222:
	mov	r0, r1
	b	.L187
	.cantunwind
	.fnend
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0, .-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
	.section	.rodata._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_.str1.4,"aMS",%progbits,1
	.align	2
.LC25:
	.ascii	"vector::_M_realloc_insert\000"
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",%progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, %function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_:
	.fnstart
.LFB2603:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r2
	movw	r2, #43691
	movt	r2, 43690
	mov	r6, r1
	ldrd	r9, r5, [r0]
	movw	r1, #21845
	movt	r1, 1365
	.pad #20
	sub	sp, sp, #20
	sub	r3, r5, r9
	asrs	r3, r3, #3
	mul	r3, r2, r3
	cmp	r3, r1
	beq	.L293
	mov	r10, r0
	sub	r2, r6, r9
	cmp	r9, r5
	beq	.L294
	lsls	r0, r3, #1
	cmp	r3, r0
	bhi	.L285
	cmp	r0, #0
	bne	.L295
	mov	r8, #24
	mov	fp, r0
	str	r0, [sp, #4]
.L272:
	mov	r1, r4
	add	r7, fp, r2
	add	ip, r7, #8
	ldr	r3, [r4, #4]
	str	ip, [fp, r2]
	ldr	r0, [r1], #8
	cmp	r0, r1
	beq	.L296
	str	r0, [fp, r2]
	ldr	r2, [r4, #8]
	str	r2, [r7, #8]
.L274:
	str	r3, [r7, #4]
	cmp	r6, r9
	mov	r3, #0
	str	r1, [r4]
	str	r3, [r4, #4]
	strb	r3, [r4, #8]
	beq	.L275
	add	r3, fp, #8
	add	r7, r9, #8
	mov	r4, r9
	b	.L278
.L276:
	ldr	r0, [r4, #8]
	str	r1, [r3, #-8]
	str	r0, [r3]
.L277:
	adds	r4, r4, #24
	str	r2, [r3, #-4]
	adds	r7, r7, #24
	adds	r3, r3, #24
	cmp	r6, r4
	beq	.L297
.L278:
	str	r3, [r3, #-8]
	ldrd	r1, r2, [r4]
	cmp	r1, r7
	bne	.L276
	adds	r2, r2, #1
	mov	r0, r3
	mov	r1, r7
	bl	memcpy(PLT)
	ldr	r2, [r4, #4]
	mov	r3, r0
	b	.L277
.L285:
	movw	r7, #65528
	movt	r7, 32767
.L271:
	mov	r0, r7
	str	r2, [sp, #8]
	bl	_Znwj(PLT)
	ldr	r2, [sp, #8]
	adds	r3, r0, r7
	mov	fp, r0
	add	r8, r0, #24
	str	r3, [sp, #4]
	b	.L272
.L297:
	sub	r8, r6, #24
	movw	r3, #43691
	movt	r3, 2730
	sub	r8, r8, r9
	lsr	r8, r8, #3
	mul	r8, r3, r8
	movs	r3, #24
	bic	r8, r8, #-536870912
	mla	r8, r3, r8, fp
	add	r8, r8, #48
.L275:
	cmp	r6, r5
	beq	.L279
	add	r1, r6, #8
	mov	r4, r6
	str	r6, [sp, #8]
	add	r3, r8, #8
	mov	r6, r1
	b	.L282
.L280:
	str	r2, [r3, #-8]
	ldr	r2, [r4, #8]
	str	r2, [r3]
.L281:
	adds	r4, r4, #24
	str	r7, [r3, #-4]
	adds	r6, r6, #24
	adds	r3, r3, #24
	cmp	r5, r4
	beq	.L298
.L282:
	ldr	r2, [r4]
	ldr	r7, [r4, #4]
	cmp	r2, r6
	str	r3, [r3, #-8]
	bne	.L280
	mov	r0, r3
	adds	r2, r7, #1
	mov	r1, r6
	bl	memcpy(PLT)
	mov	r3, r0
	b	.L281
.L298:
	ldr	r6, [sp, #8]
	movw	r2, #43691
	movt	r2, 2730
	subs	r3, r5, r6
	subs	r3, r3, #24
	lsrs	r3, r3, #3
	mul	r3, r2, r3
	movs	r2, #24
	bic	r3, r3, #-536870912
	mla	r2, r3, r2, r2
	add	r8, r8, r2
.L279:
	cmp	r9, #0
	beq	.L283
	ldr	r1, [r10, #8]
	mov	r0, r9
	sub	r1, r1, r9
	bl	_ZdlPvj(PLT)
.L283:
	ldr	r3, [sp, #4]
	strd	fp, r8, [r10]
	str	r3, [r10, #8]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L294:
	adds	r3, r3, #1
	bcs	.L285
	cmp	r3, r1
	it	cs
	movcs	r3, r1
	movs	r1, #24
	mul	r7, r1, r3
	b	.L271
.L296:
	adds	r2, r3, #1
	mov	r0, ip
	strd	r1, r3, [sp, #8]
	bl	memcpy(PLT)
	ldrd	r1, r3, [sp, #8]
	b	.L274
.L295:
	cmp	r1, r0
	mov	r7, #24
	it	cs
	movcs	r1, r0
	mul	r7, r1, r7
	b	.L271
.L293:
	ldr	r0, .L299
.LPIC10:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L300:
	.align	2
.L299:
	.word	.LC25-(.LPIC10+4)
	.fnend
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.section	.rodata.str1.4
	.align	2
.LC26:
	.ascii	"basic_string: construction from null is not valid\000"
	.align	2
.LC27:
	.ascii	"basic_string::append\000"
	.align	2
.LC28:
	.ascii	" \000"
	.align	2
.LC29:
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
	.type	_ZL5olderPKcPK4stati, %function
_ZL5olderPKcPK4stati:
	.fnstart
.LFB2122:
	@ args = 0, pretend = 0, frame = 384
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.pad #396
	sub	sp, sp, #396
	add	r8, sp, #44
	add	r3, sp, #52
	str	r1, [sp, #20]
	str	r3, [sp, #32]
	str	r3, [r8]
	cmp	r0, #0
	beq	.L414
	mov	r4, r0
	mov	r9, r2
	bl	strlen(PLT)
	mov	r1, r4
	adds	r2, r4, r0
	mov	r0, r8
.LEHB0:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0(PLT)
.LEHE0:
	ldr	r2, [r8, #4]
	mvn	r3, #-1073741824
	cmp	r2, r3
	beq	.L415
	ldr	r1, .L431
	movs	r2, #1
	mov	r0, r8
.LPIC13:
	add	r1, pc
.LEHB1:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj(PLT)
.LEHE1:
	add	r6, sp, #68
	mov	r4, r0
	add	r3, sp, #76
	str	r3, [sp, #12]
	ldr	r2, [r0, #4]
	mov	r5, r0
	str	r3, [r6]
	ldr	r3, [r4], #8
	cmp	r3, r4
	beq	.L416
	str	r3, [r6]
	ldr	r3, [r0, #8]
	str	r3, [r6, #8]
.L305:
	str	r4, [r5]
	eor	r4, r9, r9, asr #31
	sub	r4, r4, r9, asr #31
	movs	r3, #0
	lsr	r10, r9, #31
	cmp	r4, #9
	str	r2, [r6, #4]
	str	r3, [r5, #4]
	strb	r3, [r5, #8]
	bls	.L307
	cmp	r4, #99
	bls	.L381
	cmp	r4, #1000
	bcc	.L382
	movw	r3, #9999
	cmp	r4, r3
	bls	.L417
	movw	r3, #34463
	movt	r3, 1
	cmp	r4, r3
	it	ls
	movls	r1, #5
	bls	.L317
	movw	r3, #16959
	movt	r3, 15
	cmp	r4, r3
	bls	.L418
	movw	r3, #38528
	movt	r3, 152
	cmp	r4, r3
	itt	cc
	movcc	fp, #6
	movcc	r1, #7
	bcc	.L316
	movw	r3, #57599
	movt	r3, 1525
	cmp	r4, r3
	bls	.L384
	movw	r3, #51711
	movt	r3, 15258
	cmp	r4, r3
	bls	.L385
	mov	fp, #9
.L318:
	add	r1, fp, #1
.L308:
	add	r7, sp, #92
	add	r1, r1, r10
	movs	r2, #45
	mov	r0, r7
	add	r3, sp, #100
	str	r3, [sp, #24]
	str	r3, [r7]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r1, .L431+4
	add	r5, sp, #188
	ldr	r3, [r7]
	movs	r2, #201
.LPIC14:
	add	r1, pc
	mov	r0, r5
	add	r10, r10, r3
	bl	memcpy(PLT)
	cmp	r4, #99
	bhi	.L313
.L314:
	add	r3, sp, #392
	add	r4, r3, r4, lsl #1
	ldrb	r3, [r4, #-203]	@ zero_extendqisi2
	strb	r3, [r10, #1]
	ldrb	r4, [r4, #-204]	@ zero_extendqisi2
	b	.L322
.L385:
	movs	r1, #9
.L317:
	add	fp, r1, #-1
.L316:
	add	r7, sp, #92
	add	r1, r1, r10
	movs	r2, #45
	mov	r0, r7
	add	r3, sp, #100
	str	r3, [sp, #24]
	str	r3, [r7]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r1, .L431+8
	add	r5, sp, #188
	ldr	r3, [r7]
	movs	r2, #201
.LPIC25:
	add	r1, pc
	mov	r0, r5
	add	r10, r10, r3
	bl	memcpy(PLT)
.L313:
	add	r1, fp, #-1
	movw	ip, #34079
	movt	ip, 20971
	add	r1, r1, r10
	mov	fp, #100
	movw	lr, #9999
.L320:
	umull	r2, r3, ip, r4
	mov	r2, r4
	cmp	r2, lr
	lsr	r3, r3, #5
	mls	r0, fp, r3, r4
	mov	r4, r3
	ldrh	r3, [r5, r0, lsl #1]
	strh	r3, [r1], #-2	@ unaligned
	bhi	.L320
	cmp	r2, #1000
	bcs	.L314
.L321:
	adds	r4, r4, #48
	uxtb	r4, r4
.L322:
	strb	r4, [r10]
	ldr	r2, [r7, #4]
	ldr	r0, [r6, #4]
	ldr	r3, [r6]
	ldr	r1, [sp, #12]
	adds	r5, r0, r2
	cmp	r3, r1
	beq	.L419
	ldr	r4, [r6, #8]
	ldr	r1, [r7]
	cmp	r5, r4
	bls	.L324
	ldr	r4, [sp, #24]
	cmp	r1, r4
	it	eq
	moveq	r1, #15
	beq	.L326
.L325:
	ldr	r1, [r7, #8]
.L326:
	cmp	r5, r1
	bls	.L327
	ldr	r1, [r7]
.L324:
	mvn	r3, #-1073741824
	subs	r3, r3, r0
	cmp	r2, r3
	bhi	.L420
	mov	r0, r6
.LEHB2:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj(PLT)
.LEHE2:
.L411:
	add	r10, sp, #116
	mov	r5, r0
	add	r3, sp, #124
	str	r3, [sp, #28]
	ldr	r2, [r0, #4]
	mov	r4, r0
	str	r3, [r10]
	ldr	r3, [r5], #8
	cmp	r3, r5
	beq	.L421
	str	r3, [r10]
	ldr	r3, [r0, #8]
	str	r3, [r10, #8]
.L333:
	str	r2, [r10, #4]
	movs	r3, #0
	str	r3, [r4, #4]
	strb	r3, [r4, #8]
	mvn	r3, #-1073741824
	str	r5, [r4]
	ldr	r2, [r10, #4]
	cmp	r2, r3
	beq	.L422
	ldr	r1, .L431+12
	movs	r2, #1
	mov	r0, r10
.LPIC17:
	add	r1, pc
.LEHB3:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj(PLT)
.LEHE3:
	mov	r5, r0
	add	r3, sp, #148
	str	r3, [sp, #140]
	mov	r4, r0
	str	r3, [sp, #16]
	ldr	r3, [r5], #8
	ldr	r2, [r0, #4]
	cmp	r3, r5
	beq	.L423
	str	r3, [sp, #140]
	ldr	r3, [r0, #8]
	str	r3, [sp, #148]
.L336:
	movs	r3, #0
	str	r2, [sp, #144]
	str	r5, [r4]
	str	r3, [r4, #4]
	strb	r3, [r4, #8]
	cmp	r9, #0
	bne	.L388
	ldr	r3, [sp, #20]
	ldr	r4, [r3, #40]
	cmp	r4, #0
	itt	lt
	rsblt	r4, r4, #0
	movlt	r9, #1
	cmp	r4, #9
	it	ls
	addls	r1, r9, #1
	bls	.L337
	cmp	r4, #99
	bls	.L340
	cmp	r4, #1000
	bcc	.L390
	movw	r3, #9999
	cmp	r4, r3
	bls	.L424
	movw	r3, #34463
	movt	r3, 1
	cmp	r4, r3
	it	ls
	movls	r1, #5
	bls	.L349
	movw	r3, #16959
	movt	r3, 15
	cmp	r4, r3
	bls	.L425
	movw	r3, #38528
	movt	r3, 152
	cmp	r4, r3
	itt	cc
	movcc	fp, #6
	movcc	r1, #7
	bcc	.L348
	movw	r3, #57599
	movt	r3, 1525
	cmp	r4, r3
	bls	.L392
	movw	r3, #51711
	movt	r3, 15258
	cmp	r4, r3
	bls	.L393
	mov	fp, #9
.L350:
	add	r1, fp, #1
	add	r3, sp, #164
	add	r1, r1, r9
	str	r3, [sp, #36]
.L407:
	mov	r0, r3
	movs	r2, #45
	add	r3, sp, #172
	str	r3, [sp, #20]
	str	r3, [sp, #164]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r1, .L431+16
	add	r5, sp, #188
	ldr	r3, [sp, #164]
	movs	r2, #201
.LPIC19:
	add	r1, pc
	mov	r0, r5
	add	r9, r9, r3
	bl	memcpy(PLT)
	add	r2, fp, #-1
	movw	ip, #34079
	movt	ip, 20971
	add	r2, r2, r9
	mov	fp, #100
	movw	lr, #9999
.L352:
	umull	r1, r3, ip, r4
	mov	r1, r4
	cmp	r1, lr
	lsr	r3, r3, #5
	mls	r0, fp, r3, r4
	mov	r4, r3
	ldrh	r3, [r5, r0, lsl #1]
	strh	r3, [r2], #-2	@ unaligned
	bhi	.L352
	cmp	r1, #1000
	bcc	.L353
.L346:
	add	r3, sp, #392
	add	r4, r3, r4, lsl #1
	ldrb	r3, [r4, #-203]	@ zero_extendqisi2
	strb	r3, [r9, #1]
	ldrb	r4, [r4, #-204]	@ zero_extendqisi2
.L354:
	strb	r4, [r9]
	ldr	r0, [sp, #144]
	ldr	r2, [sp, #168]
	ldr	r3, [sp, #140]
	ldr	r1, [sp, #16]
	add	ip, r0, r2
	cmp	r3, r1
	beq	.L426
	ldr	r4, [sp, #164]
	ldr	r5, [sp, #148]
	mov	r1, r4
	cmp	ip, r5
	bls	.L356
	ldr	r1, [sp, #20]
	cmp	r4, r1
	it	eq
	moveq	r1, #15
	beq	.L358
.L357:
	ldr	r1, [sp, #172]
.L358:
	cmp	ip, r1
	it	hi
	movhi	r1, r4
	bls	.L427
.L356:
	mvn	r3, #-1073741824
	subs	r3, r3, r0
	cmp	r2, r3
	bhi	.L428
	add	r4, sp, #140
	mov	r0, r4
.LEHB4:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj(PLT)
.LEHE4:
.L413:
	mov	r9, r0
	add	r4, sp, #196
	str	r4, [sp, #188]
	mov	r5, r0
	ldr	r2, [r0, #4]
	ldr	r3, [r9], #8
	cmp	r3, r9
	beq	.L429
	str	r3, [sp, #188]
	ldr	r3, [r0, #8]
	str	r3, [sp, #196]
.L365:
	ldr	r0, .L431+20
	ldr	r3, [r5, #4]
.LPIC21:
	add	r0, pc
	str	r3, [sp, #192]
	movs	r3, #0
	strb	r3, [r5, #8]
	str	r9, [r5]
	str	r3, [r5, #4]
	ldrd	r5, r3, [r0, #4]
	cmp	r5, r3
	beq	.L366
	add	r0, r5, #8
	str	r0, [r5]
	ldr	r3, [sp, #188]
	cmp	r3, r4
	beq	.L430
	str	r3, [r5]
	ldr	r3, [sp, #196]
	str	r3, [r5, #8]
	ldr	r4, [sp, #192]
.L368:
	ldr	r3, .L431+24
	adds	r5, r5, #24
	str	r4, [r5, #-20]
.LPIC23:
	add	r3, pc
	str	r5, [r3, #4]
.L369:
	ldr	r0, [sp, #164]
	ldr	r3, [sp, #20]
	cmp	r0, r3
	beq	.L370
	ldr	r1, [sp, #172]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L370:
	ldr	r0, [sp, #140]
	ldr	r3, [sp, #16]
	cmp	r0, r3
	beq	.L371
	ldr	r1, [sp, #148]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L371:
	ldr	r0, [r10]
	ldr	r3, [sp, #28]
	cmp	r0, r3
	beq	.L372
	ldr	r1, [r10, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L372:
	ldr	r0, [r7]
	ldr	r3, [sp, #24]
	cmp	r0, r3
	beq	.L373
	ldr	r1, [r7, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L373:
	ldr	r0, [r6]
	ldr	r3, [sp, #12]
	cmp	r0, r3
	beq	.L374
	ldr	r1, [r6, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L374:
	ldr	r0, [r8]
	ldr	r3, [sp, #32]
	cmp	r0, r3
	beq	.L401
	ldr	r1, [r8, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L401:
	movs	r0, #0
	add	sp, sp, #396
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L393:
	movs	r1, #9
.L349:
	add	fp, r1, #-1
.L348:
	add	r3, sp, #164
	add	r1, r1, r9
	str	r3, [sp, #36]
	b	.L407
.L388:
	mov	r9, r3
	movs	r1, #1
	mov	r4, r3
.L337:
	add	r3, sp, #164
	movs	r2, #45
	mov	r0, r3
	str	r3, [sp, #36]
	add	r3, sp, #172
	str	r3, [sp, #20]
	str	r3, [sp, #164]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r3, [sp, #164]
	add	r9, r9, r3
.L353:
	adds	r4, r4, #48
	uxtb	r4, r4
	b	.L354
.L366:
	mov	r1, r5
	add	r5, sp, #188
	mov	r2, r5
.LEHB5:
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_(PLT)
.LEHE5:
	ldr	r0, [sp, #188]
	cmp	r0, r4
	beq	.L369
	ldr	r1, [sp, #196]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
	b	.L369
.L427:
	movs	r2, #0
	str	r0, [sp]
	mov	r1, r2
	ldr	r0, [sp, #36]
	add	r4, sp, #140
.LEHB6:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj(PLT)
.LEHE6:
	b	.L413
.L327:
	movs	r2, #0
	str	r0, [sp]
	mov	r1, r2
	mov	r0, r7
.LEHB7:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj(PLT)
.LEHE7:
	b	.L411
.L384:
	mov	fp, #7
	movs	r1, #8
	b	.L316
.L392:
	movs	r1, #8
	add	r3, sp, #164
	mov	fp, #7
	add	r1, r1, r9
	str	r3, [sp, #36]
	b	.L407
.L423:
	adds	r2, r2, #1
	ldr	r0, [sp, #16]
	mov	r1, r5
	bl	memcpy(PLT)
	ldr	r2, [r4, #4]
	b	.L336
.L429:
	adds	r2, r2, #1
	mov	r1, r9
	mov	r0, r4
	bl	memcpy(PLT)
	b	.L365
.L426:
	ldr	r1, [sp, #164]
	cmp	ip, #15
	mov	r4, r1
	bls	.L356
	ldr	r5, [sp, #20]
	cmp	r1, r5
	bne	.L357
	b	.L356
.L419:
	ldr	r1, [r7]
	cmp	r5, #15
	bls	.L324
	ldr	r4, [sp, #24]
	cmp	r1, r4
	bne	.L325
	b	.L324
.L421:
	adds	r2, r2, #1
	ldr	r0, [sp, #28]
	mov	r1, r5
	bl	memcpy(PLT)
	ldr	r2, [r4, #4]
	b	.L333
.L416:
	adds	r2, r2, #1
	ldr	r0, [sp, #12]
	mov	r1, r4
	bl	memcpy(PLT)
	ldr	r2, [r5, #4]
	b	.L305
.L430:
	mov	r1, r4
	ldr	r4, [sp, #192]
	adds	r2, r4, #1
	bl	memcpy(PLT)
	b	.L368
.L307:
	add	r7, sp, #92
	add	r1, r10, #1
	movs	r2, #45
	mov	r0, r7
	add	r3, sp, #100
	str	r3, [sp, #24]
	str	r3, [r7]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r3, [r7]
	add	r10, r10, r3
	b	.L321
.L340:
	add	r3, sp, #164
	add	r1, r9, #2
	mov	r0, r3
	movs	r2, #45
	str	r3, [sp, #36]
	add	r3, sp, #172
	str	r3, [sp, #20]
	str	r3, [sp, #164]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r1, .L431+28
	movs	r2, #201
	ldr	r3, [sp, #164]
	add	r0, sp, #188
.LPIC18:
	add	r1, pc
	add	r9, r9, r3
	bl	memcpy(PLT)
	b	.L346
.L381:
	movs	r1, #2
	mov	fp, #1
	b	.L308
.L424:
	mov	fp, #3
	movs	r1, #4
	b	.L348
.L390:
	mov	fp, #2
	movs	r1, #3
	b	.L348
.L417:
	mov	fp, #3
	movs	r1, #4
	b	.L316
.L382:
	mov	fp, #2
	movs	r1, #3
	b	.L316
.L418:
	mov	fp, #5
	b	.L318
.L425:
	mov	fp, #5
	b	.L350
.L422:
	ldr	r0, .L431+32
.LPIC16:
	add	r0, pc
.LEHB8:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE8:
.L420:
	ldr	r0, .L431+36
.LPIC15:
	add	r0, pc
.LEHB9:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE9:
.L414:
	ldr	r0, .L431+40
.LPIC11:
	add	r0, pc
.LEHB10:
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.LEHE10:
.L415:
	ldr	r0, .L431+44
.LPIC12:
	add	r0, pc
.LEHB11:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE11:
.L428:
	ldr	r0, .L431+48
	add	r4, sp, #140
.LPIC20:
	add	r0, pc
.LEHB12:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE12:
.L400:
	add	r4, sp, #140
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L377:
	ldr	r0, [sp, #36]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L378:
	mov	r0, r10
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L379:
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L380:
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB13:
	bl	__cxa_end_cleanup(PLT)
.LEHE13:
.L397:
	b	.L379
.L399:
	b	.L377
.L396:
	b	.L380
.L398:
	b	.L378
.L432:
	.align	2
.L431:
	.word	.LC28-(.LPIC13+4)
	.word	.LC29-(.LPIC14+4)
	.word	.LC29-(.LPIC25+4)
	.word	.LC28-(.LPIC17+4)
	.word	.LC29-(.LPIC19+4)
	.word	.LANCHOR0-(.LPIC21+4)
	.word	.LANCHOR0-(.LPIC23+4)
	.word	.LC29-(.LPIC18+4)
	.word	.LC27-(.LPIC16+4)
	.word	.LC27-(.LPIC15+4)
	.word	.LC26-(.LPIC11+4)
	.word	.LC27-(.LPIC12+4)
	.word	.LC27-(.LPIC20+4)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA2122:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2122-.LLSDACSB2122
.LLSDACSB2122:
	.uleb128 .LEHB0-.LFB2122
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB2122
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L396-.LFB2122
	.uleb128 0
	.uleb128 .LEHB2-.LFB2122
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L397-.LFB2122
	.uleb128 0
	.uleb128 .LEHB3-.LFB2122
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L398-.LFB2122
	.uleb128 0
	.uleb128 .LEHB4-.LFB2122
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L399-.LFB2122
	.uleb128 0
	.uleb128 .LEHB5-.LFB2122
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L400-.LFB2122
	.uleb128 0
	.uleb128 .LEHB6-.LFB2122
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L399-.LFB2122
	.uleb128 0
	.uleb128 .LEHB7-.LFB2122
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L397-.LFB2122
	.uleb128 0
	.uleb128 .LEHB8-.LFB2122
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L398-.LFB2122
	.uleb128 0
	.uleb128 .LEHB9-.LFB2122
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L397-.LFB2122
	.uleb128 0
	.uleb128 .LEHB10-.LFB2122
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB2122
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L396-.LFB2122
	.uleb128 0
	.uleb128 .LEHB12-.LFB2122
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L399-.LFB2122
	.uleb128 0
	.uleb128 .LEHB13-.LFB2122
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
.LLSDACSE2122:
	.text
	.fnend
	.size	_ZL5olderPKcPK4stati, .-_ZL5olderPKcPK4stati
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4skipPKcPK4statiP3FTW, %function
_ZL4skipPKcPK4statiP3FTW:
	.fnstart
.LFB2121:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	.pad #24
	sub	sp, sp, #24
	add	r7, sp, #8
	str	r7, [sp]
	cmp	r0, #0
	beq	.L444
	mov	r4, r0
	mov	r8, sp
	mov	r6, r3
	bl	strlen(PLT)
	mov	r1, r4
	adds	r2, r4, r0
	mov	r0, r8
.LEHB14:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0(PLT)
.LEHE14:
	ldr	r0, .L446
.LPIC27:
	add	r0, pc
	ldrd	r5, r3, [r0, #4]
	cmp	r5, r3
	beq	.L435
	add	r0, r5, #8
	str	r0, [r5]
	ldr	r1, [sp]
	cmp	r1, r7
	ldr	r7, [sp, #4]
	beq	.L445
	ldr	r3, [sp, #8]
	str	r3, [r5, #8]
	str	r1, [r5]
.L437:
	ldr	r3, .L446+4
	adds	r5, r5, #24
	str	r7, [r5, #-20]
.LPIC29:
	add	r3, pc
	str	r5, [r3, #4]
.L438:
	ldr	r3, [r6]
	adds	r2, r4, r3
	ldrb	r0, [r4, r3]	@ zero_extendqisi2
	subs	r0, r0, #120
	it	eq
	ldrbeq	r0, [r2, #1]	@ zero_extendqisi2
	clz	r0, r0
	lsrs	r0, r0, #5
	lsls	r0, r0, #1
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L435:
	mov	r1, r5
	mov	r2, r8
.LEHB15:
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_(PLT)
.LEHE15:
	ldr	r0, [sp]
	cmp	r0, r7
	beq	.L438
	ldr	r1, [sp, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
	b	.L438
.L445:
	adds	r2, r7, #1
	bl	memcpy(PLT)
	b	.L437
.L444:
	ldr	r0, .L446+8
.LPIC26:
	add	r0, pc
.LEHB16:
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L441:
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE16:
.L447:
	.align	2
.L446:
	.word	.LANCHOR0-(.LPIC27+4)
	.word	.LANCHOR0-(.LPIC29+4)
	.word	.LC26-(.LPIC26+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA2121:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2121-.LLSDACSB2121
.LLSDACSB2121:
	.uleb128 .LEHB14-.LFB2121
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB2121
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L441-.LFB2121
	.uleb128 0
	.uleb128 .LEHB16-.LFB2121
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
.LLSDACSE2121:
	.text
	.fnend
	.size	_ZL4skipPKcPK4statiP3FTW, .-_ZL4skipPKcPK4statiP3FTW
	.section	.rodata.str1.4
	.align	2
.LC30:
	.ascii	"%s kind %d base %d level %d folder %d in %s\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4tellPKcPK4statiP3FTW, %function
_ZL4tellPKcPK4statiP3FTW:
	.fnstart
.LFB2120:
	@ args = 0, pretend = 0, frame = 528
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r6, r0
	.pad #560
	sub	sp, sp, #560
	movs	r1, #200
	add	r4, sp, #60
	mov	r5, r3
	mov	r0, r4
	mov	r8, r2
	bl	getcwd(PLT)
	str	r8, [sp, #8]
	ldr	r2, [r7, #16]
	add	r7, sp, #44
	ldr	r3, .L458
	and	r2, r2, #61440
	sub	r2, r2, #16384
.LPIC32:
	add	r3, pc
	clz	r2, r2
	strd	r3, r6, [sp]
	ldr	r6, .L458+4
	mov	r3, #300
	lsrs	r2, r2, #5
	str	r2, [sp, #20]
.LPIC31:
	add	r6, pc
	movs	r2, #2
	ldrd	r1, r0, [r5]
	strd	r1, r0, [sp, #12]
	add	r5, sp, #260
	ldr	r1, [r6, #16]
	mov	r0, r5
	add	r4, r4, r1
	str	r4, [sp, #24]
	add	r4, sp, #36
	mov	r1, r3
	bl	__snprintf_chk(PLT)
	mov	r0, r5
	str	r7, [r4]
	bl	strlen(PLT)
	mov	r1, r5
	adds	r2, r5, r0
	mov	r0, r4
.LEHB17:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0(PLT)
.LEHE17:
	ldrd	r5, r3, [r6, #4]
	cmp	r5, r3
	beq	.L449
	add	r0, r5, #8
	str	r0, [r5]
	ldrd	r1, r6, [r4]
	cmp	r1, r7
	beq	.L457
	ldr	r3, [r4, #8]
	str	r1, [r5]
	str	r3, [r5, #8]
.L451:
	ldr	r3, .L458+8
	add	r2, r5, #24
	str	r6, [r5, #4]
.LPIC35:
	add	r3, pc
	str	r2, [r3, #4]
.L455:
	movs	r0, #0
	add	sp, sp, #560
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L449:
	mov	r2, r4
	mov	r1, r5
	mov	r0, r6
.LEHB18:
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_(PLT)
.LEHE18:
	ldr	r0, [r4]
	cmp	r0, r7
	beq	.L455
	ldr	r1, [r4, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
	movs	r0, #0
	add	sp, sp, #560
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L457:
	adds	r2, r6, #1
	bl	memcpy(PLT)
	b	.L451
.L454:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB19:
	bl	__cxa_end_cleanup(PLT)
.LEHE19:
.L459:
	.align	2
.L458:
	.word	.LC30-(.LPIC32+4)
	.word	.LANCHOR0-(.LPIC31+4)
	.word	.LANCHOR0-(.LPIC35+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA2120:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2120-.LLSDACSB2120
.LLSDACSB2120:
	.uleb128 .LEHB17-.LFB2120
	.uleb128 .LEHE17-.LEHB17
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB18-.LFB2120
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L454-.LFB2120
	.uleb128 0
	.uleb128 .LEHB19-.LFB2120
	.uleb128 .LEHE19-.LEHB19
	.uleb128 0
	.uleb128 0
.LLSDACSE2120:
	.text
	.fnend
	.size	_ZL4tellPKcPK4statiP3FTW, .-_ZL4tellPKcPK4statiP3FTW
	.section	.text._ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_,"axG",%progbits,_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_, %function
_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_:
	.fnstart
.LFB2712:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	r8, r1, r0
	mov	r5, r0
	sub	sp, sp, #76
	mov	fp, r1
	cmp	r8, #24
	str	r2, [sp, #4]
	ble	.L461
	asr	r2, r8, #3
	movw	r3, #43691
	movt	r3, 43690
	movs	r6, #24
	add	r10, sp, #32
	str	r8, [sp, #16]
	add	r9, sp, #56
	movs	r4, #0
	mul	r2, r3, r2
	add	r3, sp, #48
	mov	fp, r3
	str	r1, [sp, #20]
	subs	r7, r2, #2
	mov	r8, r2
	mov	r2, r10
	mov	r10, r0
	add	r7, r7, r7, lsr #31
	mov	r5, r2
	asrs	r7, r7, #1
	mla	r6, r6, r7, r0
	adds	r6, r6, #8
	b	.L470
.L462:
	ldr	r1, [r6]
	cmp	r2, r5
	strd	r2, r3, [sp, #24]
	it	eq
	addeq	r2, r3, #1
	strd	r6, r4, [r6, #-8]
	strb	r4, [r6]
	str	r1, [sp, #32]
	it	eq
	streq	r9, [sp, #48]
	beq	.L463
	str	r2, [sp, #48]
	str	r1, [sp, #56]
.L465:
	mov	r0, r10
	str	r3, [sp, #52]
	mov	r2, r8
	mov	r3, fp
	mov	r1, r7
	strd	r5, r4, [sp, #24]
	strb	r4, [sp, #32]
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0(PLT)
	ldr	r0, [sp, #48]
	cmp	r0, r9
	beq	.L466
	ldr	r1, [sp, #56]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L466:
	ldr	r0, [sp, #24]
	cbz	r7, .L497
	subs	r7, r7, #1
	cmp	r0, r5
	beq	.L469
	ldr	r1, [sp, #32]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L469:
	subs	r6, r6, #24
.L470:
	ldrd	r2, r3, [r6, #-8]
	cmp	r2, r6
	bne	.L462
	adds	r2, r3, #1
	mov	r1, r6
	mov	r0, r5
	str	r3, [sp, #12]
	str	r2, [sp, #8]
	bl	memcpy(PLT)
	ldrd	r2, r3, [sp, #8]
	str	r4, [r6, #-4]
	strb	r4, [r6]
	str	r9, [sp, #48]
.L463:
	mov	r1, r5
	mov	r0, r9
	str	r3, [sp, #8]
	bl	memcpy(PLT)
	ldr	r3, [sp, #8]
	b	.L465
.L497:
	mov	r3, r5
	mov	r5, r10
	ldrd	r8, fp, [sp, #16]
	cmp	r0, r3
	beq	.L461
	ldr	r1, [sp, #32]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L461:
	ldr	r3, [sp, #4]
	cmp	r3, fp
	bls	.L460
	asr	r8, r8, #3
	movw	r3, #43691
	movt	r3, 43690
	add	r4, fp, #24
	add	r10, sp, #32
	mov	r9, #0
	mul	r3, r3, r8
	str	r3, [sp, #12]
	add	r3, r5, #8
	str	r3, [sp, #8]
	b	.L487
.L474:
	ldr	r3, [sp, #4]
	adds	r4, r4, #24
	cmp	r3, r8
	bls	.L460
.L487:
	ldr	r6, [r4, #-20]
	mov	r8, r4
	ldr	r7, [r5, #4]
	mov	r2, r6
	ldr	fp, [r4, #-24]
	cmp	r6, r7
	ldr	r1, [r5]
	it	cs
	movcs	r2, r7
	cbz	r2, .L472
	mov	r0, fp
	bl	memcmp(PLT)
	cbnz	r0, .L473
.L472:
	subs	r0, r6, r7
.L473:
	cmp	r0, #0
	bge	.L474
	sub	r7, r4, #16
	str	r10, [sp, #24]
	cmp	fp, r7
	beq	.L475
	ldr	r3, [r4, #-16]
	str	fp, [sp, #24]
	str	r3, [sp, #32]
.L476:
	str	r7, [r4, #-24]
	strb	r9, [r4, #-16]
	ldr	r2, [sp, #8]
	ldr	r3, [r5]
	mov	r1, r2
	str	r6, [sp, #28]
	cmp	r3, r2
	str	r9, [r4, #-20]
	beq	.L498
	str	r3, [r4, #-24]
	ldr	r3, [r5, #4]
	str	r3, [r4, #-20]
	ldr	r3, [r5, #8]
	str	r3, [r4, #-16]
	ldr	r3, [sp, #8]
	str	r3, [r5]
.L479:
	str	r9, [r5, #4]
	add	r6, sp, #56
	strb	r9, [r1]
	ldr	r3, [sp, #24]
	str	r6, [sp, #48]
	cmp	r3, r10
	beq	.L499
	str	r3, [sp, #48]
	ldrd	r7, r3, [sp, #28]
	str	r3, [sp, #56]
.L484:
	mov	r0, r5
	ldr	r2, [sp, #12]
	add	r3, sp, #48
	movs	r1, #0
	str	r7, [sp, #52]
	strd	r10, r9, [sp, #24]
	strb	r9, [sp, #32]
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0(PLT)
	ldr	r0, [sp, #48]
	cmp	r0, r6
	beq	.L485
	ldr	r1, [sp, #56]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L485:
	ldr	r0, [sp, #24]
	cmp	r0, r10
	beq	.L474
	ldr	r1, [sp, #32]
	adds	r4, r4, #24
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
	ldr	r3, [sp, #4]
	cmp	r3, r8
	bhi	.L487
.L460:
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L499:
	ldr	r7, [sp, #28]
	mov	r1, r10
	mov	r0, r6
	adds	r2, r7, #1
	bl	memcpy(PLT)
	b	.L484
.L498:
	sub	r3, r4, #24
	ldr	r2, [r5, #4]
	cmp	r5, r3
	beq	.L479
	cbz	r2, .L480
	cmp	r2, #1
	beq	.L500
	ldr	r1, [sp, #8]
	mov	r0, r7
	bl	memcpy(PLT)
	ldr	r2, [r5, #4]
.L480:
	ldr	r3, [r4, #-24]
	movs	r1, #0
	str	r2, [r4, #-20]
	strb	r1, [r3, r2]
	ldr	r1, [r5]
	b	.L479
.L475:
	adds	r2, r6, #1
	mov	r1, r7
	mov	r0, r10
	bl	memcpy(PLT)
	b	.L476
.L500:
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	strb	r3, [r4, #-16]
	ldr	r2, [r5, #4]
	b	.L480
	.cantunwind
	.fnend
	.size	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_, .-_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0, %function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0:
	.fnstart
.LFB2809:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r3, r1, r0
	cmp	r3, #384
	ble	.L582
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	mov	fp, r2
	sub	sp, sp, #76
	mov	r4, r1
	cmp	r2, #0
	beq	.L547
	mov	r6, r1
	add	r2, r5, #24
	movw	lr, #43691
	movt	lr, 43690
	str	r2, [sp, #4]
	str	lr, [sp, #16]
.L504:
	sub	r1, r6, #24
	str	r1, [sp, #12]
	ldr	r1, [sp, #16]
	asrs	r2, r3, #3
	ldrd	r3, r7, [r5, #24]
	add	fp, fp, #-1
	mul	r2, r1, r2
	movs	r1, #24
	asrs	r2, r2, #1
	mul	r2, r1, r2
	add	r9, r5, r2
	ldr	r10, [r5, r2]
	mov	r2, r7
	ldr	r4, [r9, #4]
	cmp	r7, r4
	it	cs
	movcs	r2, r4
	cbz	r2, .L520
	mov	r0, r3
	mov	r1, r10
	str	r3, [sp, #8]
	bl	memcmp(PLT)
	ldr	r3, [sp, #8]
	cbnz	r0, .L521
.L520:
	subs	r0, r7, r4
.L521:
	ldrd	r1, r8, [r6, #-24]
	cmp	r0, #0
	mov	r2, r8
	blt	.L583
	cmp	r8, r7
	it	cs
	movcs	r2, r7
	cbz	r2, .L530
	mov	r0, r3
	str	r1, [sp, #8]
	bl	memcmp(PLT)
	ldr	r1, [sp, #8]
	cbnz	r0, .L531
.L530:
	sub	r0, r7, r8
.L531:
	cmp	r0, #0
	blt	.L581
	cmp	r8, r4
	mov	r2, r8
	it	cs
	movcs	r2, r4
	cbz	r2, .L533
	mov	r0, r10
	bl	memcmp(PLT)
	cbnz	r0, .L534
.L533:
	sub	r0, r4, r8
.L534:
	cmp	r0, #0
	blt	.L580
.L535:
	mov	r1, r9
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
.L526:
	ldr	r4, [sp, #4]
	mov	r7, r6
	mov	r9, r6
	mov	r8, r5
.L546:
	ldrd	r6, r5, [r8]
	mov	r10, r5
	b	.L536
.L539:
	adds	r4, r4, #24
.L536:
	ldr	r5, [r4, #4]
	mov	r1, r6
	ldr	r0, [r4]
	cmp	r5, r10
	mov	r2, r5
	it	cs
	movcs	r2, r10
	cbz	r2, .L537
	bl	memcmp(PLT)
	cbnz	r0, .L538
.L537:
	sub	r0, r5, r10
.L538:
	cmp	r0, #0
	blt	.L539
	subs	r7, r7, #24
	b	.L540
.L543:
	subs	r7, r7, #24
.L540:
	ldr	r5, [r7, #4]
	mov	r2, r10
	ldr	r1, [r7]
	mov	r0, r6
	cmp	r10, r5
	it	cs
	movcs	r2, r5
	cbz	r2, .L541
	bl	memcmp(PLT)
	cbnz	r0, .L542
.L541:
	sub	r0, r10, r5
.L542:
	cmp	r0, #0
	blt	.L543
	cmp	r4, r7
	bcs	.L584
	mov	r0, r4
	mov	r1, r7
	adds	r4, r4, #24
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
	b	.L546
.L584:
	mov	r5, r8
	mov	r2, fp
	mov	r1, r9
	mov	r0, r4
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0(PLT)
	subs	r3, r4, r5
	cmp	r3, #384
	ble	.L501
	cmp	fp, #0
	beq	.L547
	mov	r6, r4
	b	.L504
.L583:
	cmp	r8, r4
	it	cs
	movcs	r2, r4
	cbz	r2, .L523
	mov	r0, r10
	str	r3, [sp, #20]
	str	r1, [sp, #8]
	bl	memcmp(PLT)
	ldr	r1, [sp, #8]
	ldr	r3, [sp, #20]
	cbnz	r0, .L524
.L523:
	sub	r0, r4, r8
.L524:
	cmp	r0, #0
	blt	.L535
	cmp	r8, r7
	mov	r2, r8
	it	cs
	movcs	r2, r7
	cbz	r2, .L527
	mov	r0, r3
	bl	memcmp(PLT)
	cbz	r0, .L527
	cmp	r0, #0
	blt	.L580
.L581:
	ldr	r1, [sp, #4]
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
	b	.L526
.L527:
	sub	r0, r7, r8
	cmp	r0, #0
	bge	.L581
.L580:
	ldr	r1, [sp, #12]
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_(PLT)
	b	.L526
.L501:
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L547:
	mov	r2, r4
	mov	r1, r4
	mov	r6, r4
	mov	r3, #0
	subs	r4, r4, #24
	mov	r0, r5
	add	r8, sp, #32
	bl	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_(PLT)
	mov	r10, r4
	add	r3, r5, #8
	movw	ip, #43691
	movt	ip, 43690
	str	r3, [sp, #8]
	sub	r9, r6, #16
	add	r3, sp, #56
	movs	r7, #0
	str	r3, [sp, #4]
	mov	r4, r8
	add	r3, sp, #48
	str	ip, [sp, #16]
	str	r3, [sp, #12]
	b	.L505
.L507:
	str	r3, [sp, #24]
	ldr	r3, [r6, #-16]
	str	r3, [sp, #32]
.L508:
	str	r9, [r6, #-24]
	strb	r7, [r6, #-16]
	ldr	r3, [r6, #-20]
	ldr	r2, [sp, #8]
	str	r3, [sp, #28]
	ldr	r3, [r5]
	mov	r1, r2
	str	r7, [r6, #-20]
	cmp	r3, r2
	beq	.L585
	str	r3, [r6, #-24]
	ldr	r3, [r5, #4]
	str	r3, [r6, #-20]
	ldr	r3, [r5, #8]
	str	r3, [r6, #-16]
	ldr	r3, [sp, #8]
	str	r3, [r5]
.L511:
	sub	fp, r10, r5
	ldr	r2, [sp, #16]
	ldr	r3, [sp, #4]
	asr	r8, fp, #3
	str	r7, [r5, #4]
	strb	r7, [r1]
	str	r3, [sp, #48]
	ldr	r3, [sp, #24]
	mul	r8, r2, r8
	cmp	r3, r4
	beq	.L586
	str	r3, [sp, #48]
	ldrd	r3, r2, [sp, #28]
	str	r2, [sp, #56]
.L516:
	mov	r0, r5
	str	r3, [sp, #52]
	mov	r2, r8
	ldr	r3, [sp, #12]
	movs	r1, #0
	strd	r4, r7, [sp, #24]
	strb	r7, [sp, #32]
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0(PLT)
	ldr	r0, [sp, #48]
	ldr	r3, [sp, #4]
	cmp	r0, r3
	beq	.L517
	ldr	r1, [sp, #56]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L517:
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.L518
	ldr	r1, [sp, #32]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L518:
	sub	r10, r10, #24
	subs	r6, r6, #24
	sub	r9, r9, #24
	cmp	fp, #24
	ble	.L501
.L505:
	ldr	r3, [r6, #-24]
	str	r4, [sp, #24]
	cmp	r3, r9
	bne	.L507
	ldr	r2, [r6, #-20]
	mov	r1, r9
	mov	r0, r4
	adds	r2, r2, #1
	bl	memcpy(PLT)
	b	.L508
.L586:
	ldr	r3, [sp, #28]
	mov	r1, r4
	ldr	r0, [sp, #4]
	adds	r2, r3, #1
	str	r3, [sp, #20]
	bl	memcpy(PLT)
	ldr	r3, [sp, #20]
	b	.L516
.L585:
	ldr	r2, [r5, #4]
	cmp	r5, r10
	beq	.L511
	cbz	r2, .L512
	cmp	r2, #1
	beq	.L587
	ldr	r1, [sp, #8]
	mov	r0, r9
	bl	memcpy(PLT)
	ldr	r2, [r5, #4]
.L512:
	ldr	r3, [r6, #-24]
	str	r2, [r6, #-20]
	strb	r7, [r3, r2]
	ldr	r1, [r5]
	b	.L511
.L587:
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	strb	r3, [r6, #-16]
	ldr	r2, [r5, #4]
	b	.L512
.L582:
	bx	lr
	.cantunwind
	.fnend
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0, .-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0
	.section	.rodata.str1.4
	.align	2
.LC31:
	.ascii	"%s %d\012\000"
	.align	2
.LC32:
	.ascii	"  %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4showPKci, %function
_ZL4showPKci:
	.fnstart
.LFB2124:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	mov	r3, r1
	ldr	r1, .L605
	mov	r2, r0
	movs	r0, #2
.LPIC37:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r3, .L605+4
.LPIC38:
	add	r3, pc
	ldrd	r6, r5, [r3]
	cmp	r5, r6
	beq	.L588
	subs	r4, r5, r6
	movw	r3, #43691
	movt	r3, 43690
	mov	r1, r5
	asrs	r2, r4, #3
	mov	r0, r6
	mul	r2, r3, r2
	clz	r2, r2
	rsb	r2, r2, #31
	lsls	r2, r2, #1
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0(PLT)
	cmp	r4, #384
	bgt	.L604
	mov	r1, r5
	mov	r0, r6
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0(PLT)
.L592:
	ldr	r3, .L605+8
.LPIC40:
	add	r3, pc
	ldrd	r4, r5, [r3]
	cmp	r5, r4
	beq	.L588
	ldr	r6, .L605+12
.LPIC42:
	add	r6, pc
.L595:
	ldr	r2, [r4], #24
	mov	r1, r6
	movs	r0, #2
	bl	__printf_chk(PLT)
	cmp	r5, r4
	bne	.L595
	ldr	r3, .L605+16
.LPIC43:
	add	r3, pc
	ldrd	r7, r6, [r3]
	cmp	r7, r6
	beq	.L588
	add	r4, r7, #8
	mov	r5, r7
.L598:
	ldr	r0, [r4, #-8]
	cmp	r4, r0
	beq	.L597
	ldr	r1, [r5, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L597:
	adds	r5, r5, #24
	adds	r4, r4, #24
	cmp	r6, r5
	bne	.L598
	ldr	r3, .L605+20
.LPIC45:
	add	r3, pc
	str	r7, [r3, #4]
.L588:
	pop	{r3, r4, r5, r6, r7, pc}
.L604:
	add	r4, r6, #384
	mov	r0, r6
	mov	r1, r4
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0(PLT)
	cmp	r5, r4
	beq	.L592
.L593:
	mov	r0, r4
	adds	r4, r4, #24
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0(PLT)
	cmp	r5, r4
	bne	.L593
	b	.L592
.L606:
	.align	2
.L605:
	.word	.LC31-(.LPIC37+4)
	.word	.LANCHOR0-(.LPIC38+4)
	.word	.LANCHOR0-(.LPIC40+4)
	.word	.LC32-(.LPIC42+4)
	.word	.LANCHOR0-(.LPIC43+4)
	.word	.LANCHOR0-(.LPIC45+4)
	.fnend
	.size	_ZL4showPKci, .-_ZL4showPKci
	.section	.rodata.str1.4
	.align	2
.LC36:
	.ascii	"la\000"
	.align	2
.LC0:
	.ascii	"a\000"
	.align	2
.LC37:
	.ascii	"dang\000"
	.align	2
.LC38:
	.ascii	"nowhere\000"
	.align	2
.LC39:
	.ascii	"w\000"
	.align	2
.LC12:
	.ascii	"c.c\000"
	.align	2
.LC40:
	.ascii	"int main;\012\000"
	.align	2
.LC41:
	.ascii	"*\000"
	.align	2
.LC42:
	.ascii	".*\000"
	.align	2
.LC43:
	.ascii	"*/f?\000"
	.align	2
.LC44:
	.ascii	"*/*/\000"
	.align	2
.LC45:
	.ascii	"[a-c]*.c\000"
	.align	2
.LC46:
	.ascii	"{d,c}.c\000"
	.align	2
.LC47:
	.ascii	"{a,b}/{f1,x/*}\000"
	.align	2
.LC48:
	.ascii	"none*\000"
	.align	2
.LC49:
	.ascii	"none\000"
	.align	2
.LC50:
	.ascii	"\\[x\\]\000"
	.align	2
.LC51:
	.ascii	"./a/../b/*\000"
	.align	2
.LC52:
	.ascii	"/tmp/home\000"
	.align	2
.LC53:
	.ascii	"HOME\000"
	.align	2
.LC54:
	.ascii	"~/nothing\000"
	.align	2
.LC55:
	.ascii	"*.c\000"
	.align	2
.LC56:
	.ascii	"b/*\000"
	.align	2
.LC57:
	.ascii	"append %d %d %s %s\012\000"
	.align	2
.LC58:
	.ascii	"one two\000"
	.align	2
.LC59:
	.ascii	"X\000"
	.align	2
.LC60:
	.ascii	"NO\000"
	.align	2
.LC61:
	.ascii	"a 'b c' \"$X\" $X\000"
	.align	2
.LC62:
	.ascii	"*.c \"*.c\"\000"
	.align	2
.LC63:
	.ascii	"~/bin ${NO:-other} ${X%% *} ${#X} $((2 * (3 + 4)))\000"
	.align	2
.LC64:
	.ascii	"$(echo from; echo shell) `echo old`\000"
	.align	2
.LC65:
	.ascii	"$(echo no)\000"
	.align	2
.LC66:
	.ascii	"$NO\000"
	.align	2
.LC67:
	.ascii	"a | b\000"
	.align	2
.LC68:
	.ascii	"'open\000"
	.align	2
.LC69:
	.ascii	"\000"
	.align	2
.LC70:
	.ascii	"a/x/up\000"
	.align	2
.LC71:
	.ascii	"../..\000"
	.align	2
.LC72:
	.ascii	"nftw\000"
	.align	2
.LC73:
	.ascii	"./a/\000"
	.align	2
.LC74:
	.ascii	"depth\000"
	.align	2
.LC75:
	.ascii	"moves\000"
	.align	2
.LC76:
	.ascii	"follows\000"
	.align	2
.LC77:
	.ascii	"skips\000"
	.align	2
.LC2:
	.ascii	"a/x/y\000"
	.align	2
.LC78:
	.ascii	"ftw\000"
	.align	2
.LC79:
	.ascii	"through links\000"
	.align	2
.LC80:
	.ascii	"stops\000"
	.align	2
.LC81:
	.ascii	"nothing\000"
	.align	2
.LC82:
	.ascii	"missing\000"
	.align	2
.LC83:
	.ascii	"/\000"
	.align	2
.LC84:
	.ascii	"%d\012\000"
	.align	2
.LC85:
	.ascii	"removed %d\012\000"
	.align	2
.LC86:
	.ascii	"caf\351\000"
	.align	2
.LC87:
	.ascii	"ISO-8859-1\000"
	.align	2
.LC88:
	.ascii	"UTF-8\000"
	.align	2
.LC89:
	.ascii	"caf\303\251\000"
	.align	2
.LC90:
	.ascii	"latin1\000"
	.align	2
.LC91:
	.ascii	"a\360\237\230\200\000"
	.align	2
.LC92:
	.ascii	"UTF-16\000"
	.align	2
.LC94:
	.ascii	"\342\202\254\000"
	.align	2
.LC95:
	.ascii	"UTF-32LE\000"
	.align	2
.LC96:
	.ascii	"\320\237\321\200\320\270\000"
	.align	2
.LC97:
	.ascii	"CP1251\000"
	.align	2
.LC98:
	.ascii	"\360\322\311\000"
	.align	2
.LC99:
	.ascii	"KOI8-R\000"
	.align	2
.LC100:
	.ascii	"caf\303\251!\000"
	.align	2
.LC101:
	.ascii	"ASCII\000"
	.align	2
.LC102:
	.ascii	"\342\200\234x\342\200\235 \342\202\254 \344\270\200"
	.ascii	"\000"
	.align	2
.LC103:
	.ascii	"ASCII//TRANSLIT\000"
	.align	2
.LC104:
	.ascii	"a\344\270\200z\000"
	.align	2
.LC105:
	.ascii	"ASCII//IGNORE\000"
	.align	2
.LC106:
	.ascii	"a\342\202\000"
	.align	2
.LC107:
	.ascii	"UTF-16LE\000"
	.align	2
.LC108:
	.ascii	"a\377\000"
	.align	2
.LC109:
	.ascii	"abcdef\000"
	.align	2
.LC110:
	.ascii	"\200\000"
	.align	2
.LC111:
	.ascii	"WINDOWS-1252\000"
	.align	2
.LC112:
	.ascii	"WCHAR_T\000"
	.align	2
.LC113:
	.ascii	"C.UTF-8\000"
	.align	2
.LC114:
	.ascii	"lasm\000"
	.align	2
.LC115:
	.ascii	"hello %d\000"
	.align	2
.LC116:
	.ascii	"mask %d\012\000"
	.align	2
.LC117:
	.ascii	"not this\000"
	.align	2
.LC118:
	.ascii	"why: %m\000"
	.align	2
.LC119:
	.ascii	"%s\000"
	.align	2
.LC33:
	.ascii	"/tmp/lasm-patternsXXXXXX\000"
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
.LFB2127:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L617
	movs	r3, #0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #2
	ldr	r4, .L617+4
.LPIC46:
	add	r0, pc
	ldr	r5, .L617+8
	.pad #108
	sub	sp, sp, #108
	mov	r1, r3
.LPIC47:
	add	r5, pc
	add	r8, sp, #84
	ldr	r0, [r0, r4]
	add	r4, sp, #36
	mov	r6, r4
	ldr	r0, [r0]
	bl	setvbuf(PLT)
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2}
	stmia	r4!, {r0, r1}
	mov	r0, r6
	add	r5, sp, #64
	strb	r2, [r4]
	bl	mkdtemp(PLT)
	mov	r0, r6
	mov	r7, r5
	bl	chdir(PLT)
	mov	r0, r6
	bl	strlen(PLT)
	ldr	r2, .L617+12
	str	r0, [sp]
	mov	r3, r6
.LPIC48:
	add	r2, pc
	movs	r1, #0
	mov	r0, r2
	mov	r4, r5
	adds	r0, r0, #12
	ldr	r2, [r2, #16]
.LEHB20:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj(PLT)
	ldr	ip, .L617+16
.LPIC50:
	add	ip, pc
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldr	r3, [ip]
	str	r3, [r5]
.L608:
	ldr	r0, [r4], #4
	movw	r1, #493
	bl	mkdir(PLT)
	cmp	r4, r8
	bne	.L608
	ldr	ip, .L617+20
	mov	r5, r7
	mov	r4, r7
.LPIC51:
	add	ip, pc
	add	ip, ip, #20
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	ip, {r0, r1}
	stm	r5, {r0, r1}
.L609:
	ldr	r0, [r4], #4
	mov	r2, #420
	movs	r1, #65
	bl	open64(PLT)
	bl	close(PLT)
	add	r3, sp, #104
	cmp	r4, r3
	bne	.L609
	ldr	r9, .L617+24
	mov	r8, #2
	ldr	r5, .L617+28
.LPIC52:
	add	r9, pc
	ldr	r10, .L617+32
.LPIC53:
	add	r5, pc
	mov	r1, r9
	mov	r0, r5
.LPIC54:
	add	r10, pc
	bl	symlink(PLT)
	ldr	r0, .L617+36
	mov	r1, r10
	mov	fp, r5
.LPIC55:
	add	r0, pc
	bl	symlink(PLT)
	ldr	r1, .L617+40
	ldr	r0, .L617+44
.LPIC56:
	add	r1, pc
.LPIC57:
	add	r0, pc
	bl	fopen64(PLT)
	mov	r4, r0
	ldr	r0, .L617+48
	mov	r3, r4
	movs	r2, #10
	movs	r1, #1
.LPIC58:
	add	r0, pc
	bl	fwrite(PLT)
	mov	r0, r4
	ldr	r4, .L617+52
	bl	fclose(PLT)
	movs	r1, #0
.LPIC59:
	add	r4, pc
	mov	r0, r4
	bl	_ZL5globsPKci(PLT)
	mov	r0, r4
	movs	r1, #2
	ldr	r4, .L617+56
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+60
	movs	r1, #0
.LPIC67:
	add	r4, pc
.LPIC61:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+64
	movs	r1, #0
.LPIC62:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+68
	movs	r1, #0
.LPIC63:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+72
	movs	r1, #0
.LPIC64:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+76
	mov	r1, #1024
.LPIC65:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+80
	mov	r1, #1024
.LPIC66:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	mov	r0, r4
	movs	r1, #0
	bl	_ZL5globsPKci(PLT)
	mov	r0, r4
	movs	r1, #16
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+84
	mov	r1, #2048
.LPIC69:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+88
	movs	r1, #0
.LPIC70:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+92
	movs	r1, #0
.LPIC71:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r1, .L617+96
	ldr	r0, .L617+100
	movs	r2, #1
.LPIC72:
	add	r1, pc
.LPIC73:
	add	r0, pc
	bl	setenv(PLT)
	ldr	r0, .L617+104
	movw	r1, #4112
.LPIC74:
	add	r0, pc
	bl	_ZL5globsPKci(PLT)
	ldr	r0, .L617+108
	mov	r3, r7
	movs	r2, #0
	movs	r1, #8
.LPIC75:
	add	r0, pc
	str	r8, [sp, #72]
	bl	__glob64_time64(PLT)
	ldr	r0, .L617+112
	mov	r3, r7
	movs	r2, #0
	movs	r1, #40
.LPIC76:
	add	r0, pc
	bl	__glob64_time64(PLT)
	ldr	r1, .L617+116
	ldrd	r2, r4, [sp, #64]
.LPIC77:
	add	r1, pc
	mov	r0, r8
	ldr	r3, [r4]
	ldr	r5, [r4, #16]
	str	r5, [sp, #4]
	clz	r3, r3
	movs	r5, #100
	ldr	r4, [r4, #8]
	lsrs	r3, r3, #5
	str	r4, [sp]
	bl	__printf_chk(PLT)
	mov	r0, r7
	bl	__globfree64_time64(PLT)
	ldr	r1, .L617+120
	ldr	r0, .L617+124
	movs	r2, #1
.LPIC78:
	add	r1, pc
	ldr	r7, .L617+128
.LPIC79:
	add	r0, pc
	ldr	r4, .L617+132
	bl	setenv(PLT)
	ldr	r0, .L617+136
.LPIC89:
	add	r7, pc
.LPIC92:
	add	r4, pc
.LPIC80:
	add	r0, pc
	bl	unsetenv(PLT)
	ldr	r0, .L617+140
	movs	r1, #0
.LPIC81:
	add	r0, pc
	bl	_ZL5wordsPKci(PLT)
	ldr	r0, .L617+144
	movs	r1, #0
.LPIC82:
	add	r0, pc
	bl	_ZL5wordsPKci(PLT)
	ldr	r0, .L617+148
	movs	r1, #0
.LPIC83:
	add	r0, pc
	bl	_ZL5wordsPKci(PLT)
	ldr	r0, .L617+152
	movs	r1, #0
.LPIC84:
	add	r0, pc
	bl	_ZL5wordsPKci(PLT)
	ldr	r0, .L617+156
	movs	r1, #4
.LPIC85:
	add	r0, pc
	bl	_ZL5wordsPKci(PLT)
	ldr	r0, .L617+160
	movs	r1, #32
.LPIC86:
	add	r0, pc
	bl	_ZL5wordsPKci(PLT)
	ldr	r0, .L617+164
	movs	r1, #0
.LPIC87:
	add	r0, pc
	bl	_ZL5wordsPKci(PLT)
	ldr	r0, .L617+168
	movs	r1, #0
.LPIC88:
	add	r0, pc
	bl	_ZL5wordsPKci(PLT)
	movs	r1, #0
	mov	r0, r7
	bl	_ZL5wordsPKci(PLT)
	ldr	r1, .L617+172
	ldr	r0, .L617+176
.LPIC90:
	add	r1, pc
.LPIC91:
	add	r0, pc
	bl	symlink(PLT)
	movs	r3, #1
	movs	r2, #8
	mov	r1, r4
	mov	r0, fp
	bl	__nftw64_time64(PLT)
	mov	r1, r0
	ldr	r0, .L617+180
.LPIC94:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	ldr	r0, .L617+184
	movs	r3, #13
	movs	r2, #8
	mov	r1, r4
.LPIC96:
	add	r0, pc
	bl	__nftw64_time64(PLT)
	mov	r1, r0
	ldr	r0, .L617+188
.LPIC97:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	movs	r3, #5
	movs	r2, #8
	mov	r1, r4
	mov	r0, fp
	bl	__nftw64_time64(PLT)
	mov	r1, r0
	ldr	r0, .L617+192
.LPIC100:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	mov	r1, r4
	movs	r3, #0
	movs	r2, #8
	mov	r0, r10
	ldr	r4, .L617+196
	bl	__nftw64_time64(PLT)
	mov	r1, r0
	ldr	r0, .L617+200
.LPIC107:
	add	r4, pc
	ldr	r10, .L617+204
.LPIC103:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	ldr	r1, .L617+208
	movs	r3, #17
	movs	r2, #8
.LPIC104:
	add	r1, pc
	mov	r0, fp
	bl	__nftw64_time64(PLT)
	mov	r1, r0
	ldr	r0, .L617+212
.LPIC117:
	add	r10, pc
.LPIC106:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	ldr	r0, .L617+216
	movs	r2, #8
	mov	r1, r4
.LPIC108:
	add	r0, pc
	bl	__ftw64_time64(PLT)
	mov	r1, r0
	ldr	r0, .L617+220
.LPIC109:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	mov	r1, r4
	movs	r2, #8
	mov	r0, r9
	bl	__ftw64_time64(PLT)
	ldr	r4, .L617+224
	mov	r1, r0
	ldr	r0, .L617+228
.LPIC113:
	add	r4, pc
	ldr	r9, .L617+232
.LPIC112:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	movs	r2, #8
	mov	r1, r4
	mov	r0, fp
	bl	__ftw64_time64(PLT)
	mov	r1, r0
	ldr	r0, .L617+236
.LPIC149:
	add	r9, pc
	ldr	fp, .L617+240
.LPIC115:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	movs	r2, #8
	mov	r1, r4
	mov	r0, r10
	bl	__ftw64_time64(PLT)
	mov	r1, r0
	ldr	r0, .L617+244
.LPIC126:
	add	fp, pc
	ldr	r4, .L617+248
.LPIC118:
	add	r0, pc
	bl	_ZL4showPKci(PLT)
	ldr	r0, .L617+252
.LPIC125:
	add	r4, pc
.LPIC119:
	add	r0, pc
	bl	chdir(PLT)
	ldr	r1, .L617+256
	movs	r3, #9
	movs	r2, #8
.LPIC120:
	add	r1, pc
	mov	r0, r6
	bl	__nftw64_time64(PLT)
	ldr	r1, .L617+260
	mov	r2, r0
	mov	r0, r8
.LPIC121:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r1, #0
	mov	r0, r6
	ldr	r6, .L617+264
	bl	access(PLT)
	ldr	r1, .L617+268
	mov	r2, r0
	mov	r0, r8
.LPIC122:
	add	r1, pc
.LPIC131:
	add	r6, pc
	bl	__printf_chk(PLT)
	ldr	r2, .L617+272
	ldr	r1, .L617+276
	mov	r0, r4
.LPIC123:
	add	r2, pc
	movs	r3, #4
.LPIC124:
	add	r1, pc
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r0, .L617+280
	mov	r1, r4
	movs	r3, #5
.LPIC128:
	add	r0, pc
	mov	r2, fp
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+284
	mov	r1, r4
	mov	r0, r6
.LPIC129:
	add	r2, pc
	movs	r3, #5
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+288
	mov	r1, r6
	mov	r0, r4
.LPIC132:
	add	r2, pc
	movs	r3, #8
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+292
	ldr	r0, .L617+296
	mov	r1, r4
.LPIC135:
	add	r2, pc
	movs	r3, #3
.LPIC137:
	add	r0, pc
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+300
	ldr	r0, .L617+304
	mov	r1, r4
.LPIC138:
	add	r2, pc
	movs	r3, #6
.LPIC140:
	add	r0, pc
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+308
	ldr	r1, .L617+312
	mov	r0, r4
.LPIC141:
	add	r2, pc
	movs	r3, #3
.LPIC142:
	add	r1, pc
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+316
	ldr	r0, .L617+320
	mov	r1, r4
.LPIC144:
	add	r2, pc
	movs	r3, #6
.LPIC146:
	add	r0, pc
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+324
	mov	r1, r4
	movs	r3, #15
.LPIC147:
	add	r2, pc
	mov	r0, r9
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+328
	ldr	r0, .L617+332
	mov	r1, r4
.LPIC150:
	add	r2, pc
	movs	r3, #5
.LPIC152:
	add	r0, pc
	ldr	r6, .L617+336
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+340
.LPIC155:
	add	r6, pc
	mov	r1, r4
	mov	r0, r6
.LPIC153:
	add	r2, pc
	movs	r3, #3
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+344
	mov	r1, r4
	mov	r0, r6
.LPIC156:
	add	r2, pc
	mov	r3, r8
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+348
	mov	r0, r6
	mov	r1, r4
	movs	r6, #5
.LPIC159:
	add	r2, pc
	movs	r3, #6
	str	r6, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r2, .L617+352
	ldr	r1, .L617+356
	movs	r3, #1
	ldr	r0, .L617+360
.LPIC162:
	add	r2, pc
.LPIC163:
	add	r1, pc
	str	r5, [sp]
.LPIC164:
	add	r0, pc
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	mov	r2, r7
	movs	r3, #0
	mov	r1, r4
	mov	r0, r10
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r1, .L617+364
	movs	r0, #6
.LPIC168:
	add	r1, pc
	bl	setlocale(PLT)
	mov	r3, r6
	mov	r1, r4
	mov	r2, fp
	mov	r0, r9
	str	r5, [sp]
	bl	_ZL7convertPKcS0_S0_jj(PLT)
	ldr	r0, .L617+368
	movs	r2, #8
	movs	r1, #32
.LPIC172:
	add	r0, pc
	add	r4, sp, #12
	bl	openlog(PLT)
	mov	r1, r8
	movs	r0, #1
	bl	dup2(PLT)
	ldr	r2, .L617+372
	mov	r3, r6
	mov	r1, r8
.LPIC173:
	add	r2, pc
	movs	r0, #6
	bl	__syslog_chk(PLT)
	movs	r0, #31
	bl	setlogmask(PLT)
	ldr	r1, .L617+376
	mov	r2, r0
	mov	r0, r8
.LPIC174:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r2, .L617+380
	mov	r1, r8
	movs	r0, #6
.LPIC175:
	add	r2, pc
	bl	__syslog_chk(PLT)
	bl	__errno_location(PLT)
	mov	r3, r0
	ldr	r2, .L617+384
	mov	r1, r8
	movs	r0, #3
.LPIC176:
	add	r2, pc
	str	r8, [r3]
	bl	__syslog_chk(PLT)
	movs	r2, #120
	mov	r0, r4
	movw	r1, #1500
	add	r3, sp, #20
	str	r3, [sp, #12]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
.LEHE20:
	ldr	r3, [sp, #12]
	ldr	r2, .L617+388
	movs	r0, #33
	mov	r1, r8
	strb	r0, [r3, #1499]
.LPIC177:
	add	r2, pc
	movs	r0, #3
.LEHB21:
	bl	__syslog_chk(PLT)
	bl	closelog(PLT)
.LEHE21:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	movs	r0, #0
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L611:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB22:
	bl	__cxa_end_cleanup(PLT)
.LEHE22:
.L618:
	.align	2
.L617:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC46+4)
	.word	stdout(GOT)
	.word	.LC33-(.LPIC47+4)
	.word	.LANCHOR0-(.LPIC48+4)
	.word	.LANCHOR1-(.LPIC50+4)
	.word	.LANCHOR1-(.LPIC51+4)
	.word	.LC36-(.LPIC52+4)
	.word	.LC0-(.LPIC53+4)
	.word	.LC37-(.LPIC54+4)
	.word	.LC38-(.LPIC55+4)
	.word	.LC39-(.LPIC56+4)
	.word	.LC12-(.LPIC57+4)
	.word	.LC40-(.LPIC58+4)
	.word	.LC41-(.LPIC59+4)
	.word	.LC48-(.LPIC67+4)
	.word	.LC42-(.LPIC61+4)
	.word	.LC43-(.LPIC62+4)
	.word	.LC44-(.LPIC63+4)
	.word	.LC45-(.LPIC64+4)
	.word	.LC46-(.LPIC65+4)
	.word	.LC47-(.LPIC66+4)
	.word	.LC49-(.LPIC69+4)
	.word	.LC50-(.LPIC70+4)
	.word	.LC51-(.LPIC71+4)
	.word	.LC52-(.LPIC72+4)
	.word	.LC53-(.LPIC73+4)
	.word	.LC54-(.LPIC74+4)
	.word	.LC55-(.LPIC75+4)
	.word	.LC56-(.LPIC76+4)
	.word	.LC57-(.LPIC77+4)
	.word	.LC58-(.LPIC78+4)
	.word	.LC59-(.LPIC79+4)
	.word	.LC69-(.LPIC89+4)
	.word	_ZL4tellPKcPK4statiP3FTW-(.LPIC92+4)
	.word	.LC60-(.LPIC80+4)
	.word	.LC61-(.LPIC81+4)
	.word	.LC62-(.LPIC82+4)
	.word	.LC63-(.LPIC83+4)
	.word	.LC64-(.LPIC84+4)
	.word	.LC65-(.LPIC85+4)
	.word	.LC66-(.LPIC86+4)
	.word	.LC67-(.LPIC87+4)
	.word	.LC68-(.LPIC88+4)
	.word	.LC70-(.LPIC90+4)
	.word	.LC71-(.LPIC91+4)
	.word	.LC72-(.LPIC94+4)
	.word	.LC73-(.LPIC96+4)
	.word	.LC74-(.LPIC97+4)
	.word	.LC75-(.LPIC100+4)
	.word	_ZL5olderPKcPK4stati-(.LPIC107+4)
	.word	.LC76-(.LPIC103+4)
	.word	.LC81-(.LPIC117+4)
	.word	_ZL4skipPKcPK4statiP3FTW-(.LPIC104+4)
	.word	.LC77-(.LPIC106+4)
	.word	.LC2-(.LPIC108+4)
	.word	.LC78-(.LPIC109+4)
	.word	_ZL5stopsPKcPK4stati-(.LPIC113+4)
	.word	.LC79-(.LPIC112+4)
	.word	.LC103-(.LPIC149+4)
	.word	.LC80-(.LPIC115+4)
	.word	.LC89-(.LPIC126+4)
	.word	.LC82-(.LPIC118+4)
	.word	.LC88-(.LPIC125+4)
	.word	.LC83-(.LPIC119+4)
	.word	_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_-(.LPIC120+4)
	.word	.LC84-(.LPIC121+4)
	.word	.LC92-(.LPIC131+4)
	.word	.LC85-(.LPIC122+4)
	.word	.LC86-(.LPIC123+4)
	.word	.LC87-(.LPIC124+4)
	.word	.LC90-(.LPIC128+4)
	.word	.LC91-(.LPIC129+4)
	.word	.LANCHOR2-(.LPIC132+4)
	.word	.LC94-(.LPIC135+4)
	.word	.LC95-(.LPIC137+4)
	.word	.LC96-(.LPIC138+4)
	.word	.LC97-(.LPIC140+4)
	.word	.LC98-(.LPIC141+4)
	.word	.LC99-(.LPIC142+4)
	.word	.LC100-(.LPIC144+4)
	.word	.LC101-(.LPIC146+4)
	.word	.LC102-(.LPIC147+4)
	.word	.LC104-(.LPIC150+4)
	.word	.LC105-(.LPIC152+4)
	.word	.LC107-(.LPIC155+4)
	.word	.LC106-(.LPIC153+4)
	.word	.LC108-(.LPIC156+4)
	.word	.LC109-(.LPIC159+4)
	.word	.LC110-(.LPIC162+4)
	.word	.LC111-(.LPIC163+4)
	.word	.LC112-(.LPIC164+4)
	.word	.LC113-(.LPIC168+4)
	.word	.LC114-(.LPIC172+4)
	.word	.LC115-(.LPIC173+4)
	.word	.LC116-(.LPIC174+4)
	.word	.LC117-(.LPIC175+4)
	.word	.LC118-(.LPIC176+4)
	.word	.LC119-(.LPIC177+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA2127:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2127-.LLSDACSB2127
.LLSDACSB2127:
	.uleb128 .LEHB20-.LFB2127
	.uleb128 .LEHE20-.LEHB20
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB21-.LFB2127
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L611-.LFB2127
	.uleb128 0
	.uleb128 .LEHB22-.LFB2127
	.uleb128 .LEHE22-.LEHB22
	.uleb128 0
	.uleb128 0
.LLSDACSE2127:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_GLOBAL__sub_I_main, %function
_GLOBAL__sub_I_main:
	.fnstart
.LFB2785:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r6, #0
	ldr	r4, .L621
	ldr	r5, .L621+4
	sub	sp, sp, #12
.LPIC178:
	add	r4, pc
	ldr	r3, .L621+8
.LPIC181:
	add	r5, pc
	ldr	r7, .L621+12
	mov	r0, r4
	strd	r6, r6, [r4]
.LPIC180:
	add	r7, pc
	str	r6, [r4, #8]
	mov	r2, r7
	ldr	r3, [r5, r3]
	str	r3, [sp, #4]
	mov	r1, r3
	bl	__aeabi_atexit(PLT)
	add	r3, r4, #20
	strd	r3, r6, [r4, #12]
	mov	r2, r7
	ldr	r3, .L621+16
	add	r0, r4, #12
	strb	r6, [r4, #20]
	ldr	r3, [r5, r3]
	str	r3, [sp, #4]
	mov	r1, r3
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__aeabi_atexit(PLT)
.L622:
	.align	2
.L621:
	.word	.LANCHOR0-(.LPIC178+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC181+4)
	.word	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev(GOT)
	.word	__dso_handle-(.LPIC180+4)
	.word	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev(GOT)
	.cantunwind
	.fnend
	.size	_GLOBAL__sub_I_main, .-_GLOBAL__sub_I_main
	.section	.init_array,"aw"
	.align	2
	.word	_GLOBAL__sub_I_main
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"a/f1\000"
	.align	2
.LC7:
	.ascii	"a/f2.c\000"
	.align	2
.LC8:
	.ascii	"a/x/f1\000"
	.align	2
.LC9:
	.ascii	"a/x/y/z\000"
	.align	2
.LC10:
	.ascii	"b/f1\000"
	.align	2
.LC11:
	.ascii	".dot\000"
	.align	2
.LC13:
	.ascii	"d.c\000"
	.align	2
.LC14:
	.ascii	"q s\000"
	.align	2
.LC15:
	.ascii	"[x]\000"
	.align	2
.LC1:
	.ascii	"a/x\000"
	.align	2
.LC3:
	.ascii	"b\000"
	.align	2
.LC4:
	.ascii	".hid\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR2,. + 0
.LC93:
	.ascii	"\376\377\000a\330=\336\000\000"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
.LC34:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
.LC35:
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
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZL4seen, %object
	.size	_ZL4seen, 12
_ZL4seen:
	.space	12
	.type	_ZL3top, %object
	.size	_ZL3top, 24
_ZL3top:
	.space	24
	.hidden	__dso_handle
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
