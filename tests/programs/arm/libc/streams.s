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
	.file	"streams.cpp"
	.text
	.syntax unified
	.globl _ZSt21ios_base_library_initv
	.thumb
	.syntax unified
	.section	.text._ZNKSt5ctypeIcE8do_widenEc,"axG",%progbits,_ZNKSt5ctypeIcE8do_widenEc,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNKSt5ctypeIcE8do_widenEc
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt5ctypeIcE8do_widenEc, %function
_ZNKSt5ctypeIcE8do_widenEc:
	.fnstart
.LFB1801:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNKSt5ctypeIcE8do_widenEc, .-_ZNKSt5ctypeIcE8do_widenEc
	.section	.text._ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0,"axG",%progbits,_ZNSt3setIiSt4lessIiESaIiEEC5ESt16initializer_listIiERKS1_RKS2_,comdat
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0, %function
_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0:
	.fnstart
.LFB6570:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r4, [r1, #8]
	mov	r6, r2
	cbnz	r4, .L4
	b	.L16
.L12:
	mov	r4, r3
.L4:
	ldrd	r3, r5, [r4, #12]
	ldr	r2, [r4, #8]
	cmp	r5, r6
	itet	gt
	movgt	r3, r2
	movle	r2, #0
	movgt	r2, #1
	cmp	r3, #0
	bne	.L12
	mov	r3, r4
	cbnz	r2, .L5
.L7:
	cmp	r6, r5
	itete	gt
	movgt	r2, #0
	movle	r3, #0
	strdgt	r2, r3, [r7]
	strdle	r4, r3, [r7]
.L3:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, pc}
.L16:
	adds	r4, r1, #4
.L5:
	ldr	r3, [r1, #12]
	cmp	r3, r4
	itt	eq
	moveq	r3, #0
	strdeq	r3, r4, [r7]
	beq	.L3
	mov	r0, r4
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(PLT)
	mov	r3, r4
	ldr	r5, [r0, #16]
	mov	r4, r0
	b	.L7
	.cantunwind
	.fnend
	.size	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0, .-_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0, %function
_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0:
	.fnstart
.LFB6571:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r0
	mov	r0, r2
	mov	r6, r2
	bl	strlen(PLT)
	cmp	r0, r5
	mov	r2, r0
	mov	r4, r0
	it	cs
	movcs	r2, r5
	cbz	r2, .L18
	mov	r1, r6
	mov	r0, r7
	bl	memcmp(PLT)
	cbnz	r0, .L17
.L18:
	subs	r0, r5, r4
.L17:
	pop	{r3, r4, r5, r6, r7, pc}
	.cantunwind
	.fnend
	.size	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0, .-_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0, %function
_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0:
	.fnstart
.LFB6572:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	ldr	r6, .L32
.LPIC0:
	add	r6, pc
	cbz	r0, .L30
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	mov	r5, r1
	mov	r4, r0
	cbz	r3, .L26
	adds	r1, r0, r1
	ldrb	r0, [r1, #29]	@ zero_extendqisi2
	pop	{r4, r5, r6, pc}
.L26:
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv(PLT)
	ldr	r3, .L32+4
	ldr	r1, [r4]
	ldr	r2, [r6, r3]
	ldr	r3, [r1, #24]
	cmp	r3, r2
	bne	.L31
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L31:
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3
.L30:
	bl	_ZSt16__throw_bad_castv(PLT)
.L33:
	.align	2
.L32:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC0+4)
	.word	_ZNKSt5ctypeIcE8do_widenEc(GOT)
	.fnend
	.size	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0, .-_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0, %function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0:
	.fnstart
.LFB6574:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L43
	push	{r3, r4, r5, lr}
	mov	r4, r0
.L37:
	mov	r5, r4
	ldr	r0, [r4, #12]
	bl	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0(PLT)
	add	r3, r4, #24
	ldr	r0, [r5, #16]
	ldr	r4, [r4, #8]
	cmp	r0, r3
	beq	.L36
	ldr	r1, [r5, #24]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L36:
	movs	r1, #44
	mov	r0, r5
	bl	_ZdlPvj(PLT)
	cmp	r4, #0
	bne	.L37
	pop	{r3, r4, r5, pc}
.L43:
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0, .-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0, %function
_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0:
	.fnstart
.LFB6579:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #0
	beq	.L102
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	sub	sp, sp, #12
.L64:
	ldr	r8, [r7, #12]
	cmp	r8, #0
	beq	.L48
.L63:
	ldr	r9, [r8, #12]
	cmp	r9, #0
	beq	.L49
.L62:
	ldr	r10, [r9, #12]
	cmp	r10, #0
	beq	.L50
.L61:
	ldr	r4, [r10, #12]
	cmp	r4, #0
	beq	.L51
.L60:
	ldr	fp, [r4, #12]
	cmp	fp, #0
	beq	.L52
.L59:
	ldr	r6, [fp, #12]
	cbz	r6, .L53
.L58:
	ldr	r5, [r6, #12]
	cbz	r5, .L54
.L57:
	ldr	r3, [r5, #12]
	cbz	r3, .L55
.L56:
	ldr	r0, [r3, #12]
	str	r3, [sp, #4]
	bl	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0(PLT)
	ldr	r3, [sp, #4]
	movs	r1, #20
	mov	r0, r3
	ldr	r3, [r3, #8]
	str	r3, [sp, #4]
	bl	_ZdlPvj(PLT)
	ldr	r3, [sp, #4]
	cmp	r3, #0
	bne	.L56
.L55:
	mov	r0, r5
	ldr	r5, [r5, #8]
	movs	r1, #20
	bl	_ZdlPvj(PLT)
	cmp	r5, #0
	bne	.L57
.L54:
	mov	r0, r6
	ldr	r6, [r6, #8]
	movs	r1, #20
	bl	_ZdlPvj(PLT)
	cmp	r6, #0
	bne	.L58
.L53:
	ldr	r5, [fp, #8]
	movs	r1, #20
	mov	r0, fp
	bl	_ZdlPvj(PLT)
	cbz	r5, .L52
	mov	fp, r5
	b	.L59
.L52:
	mov	r0, r4
	ldr	r4, [r4, #8]
	movs	r1, #20
	bl	_ZdlPvj(PLT)
	cmp	r4, #0
	bne	.L60
.L51:
	ldr	r4, [r10, #8]
	movs	r1, #20
	mov	r0, r10
	bl	_ZdlPvj(PLT)
	cbz	r4, .L50
	mov	r10, r4
	b	.L61
.L50:
	ldr	r4, [r9, #8]
	movs	r1, #20
	mov	r0, r9
	bl	_ZdlPvj(PLT)
	cbz	r4, .L49
	mov	r9, r4
	b	.L62
.L49:
	ldr	r4, [r8, #8]
	movs	r1, #20
	mov	r0, r8
	bl	_ZdlPvj(PLT)
	cbz	r4, .L48
	mov	r8, r4
	b	.L63
.L48:
	mov	r0, r7
	ldr	r7, [r7, #8]
	movs	r1, #20
	bl	_ZdlPvj(PLT)
	cmp	r7, #0
	bne	.L64
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L102:
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0, .-_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC7:
	.ascii	", \000"
	.text
	.align	1
	.p2align 2,,3
	.global	_ZlsRSoRK1P
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZlsRSoRK1P, %function
_ZlsRSoRK1P:
	.fnstart
.LFB5094:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	movs	r2, #40
	ldr	r3, [r0]
	.pad #12
	sub	sp, sp, #12
	mov	r5, r1
	strb	r2, [sp, #7]
	ldr	r3, [r3, #-12]
	add	r3, r3, r0
	ldr	r3, [r3, #8]
	cbz	r3, .L106
	movs	r2, #1
	add	r1, sp, #7
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	mov	r4, r0
.L107:
	ldr	r1, [r5]
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L111
	mov	r4, r0
	movs	r2, #2
.LPIC1:
	add	r1, pc
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r1, [r5, #4]
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	movs	r1, #41
	strb	r1, [sp, #7]
	mov	r4, r0
	ldr	r3, [r0]
	ldr	r3, [r3, #-12]
	add	r3, r3, r0
	ldr	r3, [r3, #8]
	cbz	r3, .L108
	movs	r2, #1
	add	r1, sp, #7
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	mov	r4, r0
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L106:
	mov	r1, r2
	mov	r4, r0
	bl	_ZNSo3putEc(PLT)
	b	.L107
.L108:
	bl	_ZNSo3putEc(PLT)
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L112:
	.align	2
.L111:
	.word	.LC7-(.LPIC1+4)
	.fnend
	.size	_ZlsRSoRK1P, .-_ZlsRSoRK1P
	.section	.text._ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_,"axG",%progbits,_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_, %function
_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_:
	.fnstart
.LFB5176:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r2
	mov	r9, r1
	.pad #12
	sub	sp, sp, #12
	mov	r6, r3
	mov	r7, r0
	bl	__errno_location(PLT)
	mov	r4, r0
	movs	r3, #0
	ldr	r2, [sp, #40]
	add	r1, sp, #4
	mov	r0, r5
	ldr	r8, [r4]
	str	r3, [r4]
.LEHB0:
	blx	r7
	ldr	r3, [sp, #4]
	cmp	r3, r5
	beq	.L125
	ldr	r2, [r4]
	cmp	r2, #34
	beq	.L126
	cbz	r6, .L116
	subs	r3, r3, r5
	str	r3, [r6]
	ldr	r2, [r4]
.L116:
	cbnz	r2, .L113
	str	r8, [r4]
.L113:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L126:
	mov	r0, r9
	bl	_ZSt20__throw_out_of_rangePKc(PLT)
.L125:
	mov	r0, r9
	bl	_ZSt24__throw_invalid_argumentPKc(PLT)
.LEHE0:
.L120:
	ldr	r3, [r4]
	cbnz	r3, .L119
	str	r8, [r4]
.L119:
.LEHB1:
	bl	__cxa_end_cleanup(PLT)
.LEHE1:
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5176:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5176-.LLSDACSB5176
.LLSDACSB5176:
	.uleb128 .LEHB0-.LFB5176
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L120-.LFB5176
	.uleb128 0
	.uleb128 .LEHB1-.LFB5176
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
.LLSDACSE5176:
	.section	.text._ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_,"axG",%progbits,_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_,comdat
	.fnend
	.size	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_, .-_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z,"axG",%progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z, %function
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z:
	.fnstart
.LFB5274:
	@ args = 4, pretend = 4, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 1
	push	{r3}
	.save {r3}
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	adds	r2, r2, #7
	.pad #12
	sub	sp, sp, #12
	.setfp r7, sp, #0
	add	r7, sp, #0
	mov	r8, r1
	add	r3, r7, #36
	bic	r1, r2, #7
	sub	sp, sp, r1
	mov	r4, r0
	mov	r6, sp
	mov	r1, r5
	ldr	r2, [r3], #4
	mov	r0, r6
	str	r3, [r7]
	blx	r8
	add	r3, r4, #8
	movs	r2, #0
	mov	r5, r0
	cmp	r0, #15
	strd	r3, r2, [r4]
	str	r0, [r7, #4]
	bhi	.L136
	cmp	r0, #1
	bne	.L130
	ldrb	r2, [r6]	@ zero_extendqisi2
	strb	r2, [r4, #8]
.L131:
	movs	r2, #0
	mov	r0, r4
	str	r5, [r4, #4]
	adds	r7, r7, #12
	strb	r2, [r3, r5]
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	add	sp, sp, #4
	bx	lr
.L130:
	cmp	r0, #0
	beq	.L131
	b	.L129
.L136:
	adds	r1, r7, #4
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj(PLT)
	ldr	r2, [r7, #4]
	mov	r3, r0
	str	r2, [r4, #8]
	str	r0, [r4]
.L129:
	mov	r2, r5
	mov	r0, r3
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r5, [r7, #4]
	ldr	r3, [r4]
	b	.L131
	.fnend
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z, .-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.str1.4,"aMS",%progbits,1
	.align	2
.LC8:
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
.LFB5489:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	add	r7, r0, #8
	.pad #12
	sub	sp, sp, #12
	str	r7, [r0]
	cbz	r1, .L147
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen(PLT)
	mov	r5, r0
	cmp	r0, #15
	str	r0, [sp, #4]
	bhi	.L148
	cmp	r0, #1
	bne	.L141
	ldrb	r3, [r6]	@ zero_extendqisi2
	strb	r3, [r4, #8]
.L142:
	movs	r3, #0
	mov	r0, r4
	str	r5, [r4, #4]
	strb	r3, [r7, r5]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L141:
	cmp	r0, #0
	beq	.L142
	b	.L140
.L148:
	movs	r2, #0
	add	r1, sp, #4
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj(PLT)
	ldr	r3, [sp, #4]
	mov	r7, r0
	str	r3, [r4, #8]
	str	r0, [r4]
.L140:
	mov	r2, r5
	mov	r0, r7
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r5, [sp, #4]
	ldr	r7, [r4]
	b	.L142
.L147:
	ldr	r0, .L149
.LPIC2:
	add	r0, pc
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L150:
	.align	2
.L149:
	.word	.LC8-(.LPIC2+4)
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	.thumb_set _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.section	.text._ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,"axG",%progbits,_ZNSt3setIiSt4lessIiESaIiEEC5ESt16initializer_listIiERKS1_RKS2_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_, %function
_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_:
	.fnstart
.LFB5533:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	add	r8, r1, r2, lsl #2
	.pad #20
	sub	sp, sp, #20
	movs	r3, #0
	mov	r0, sp
	add	r9, r4, #4
	cmp	r8, r1
	strd	r3, r3, [r4, #4]
	strd	r9, r9, [r4, #12]
	stm	r0, {r1, r2}
	str	r3, [r4, #20]
	beq	.L163
	mov	r6, r1
	add	r10, sp, #8
.L157:
	ldr	fp, [r6], #4
	cbz	r3, .L153
	ldr	r7, [r4, #16]
	ldr	r3, [r7, #16]
	cmp	fp, r3
	bgt	.L159
.L153:
	mov	r2, fp
	mov	r1, r4
	mov	r0, r10
	bl	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0(PLT)
	ldrd	r5, r7, [sp, #8]
	cbz	r7, .L155
	subs	r5, r5, #0
	it	ne
	movne	r5, #1
.L154:
	cmp	r9, r7
	it	eq
	orreq	r5, r5, #1
	cbz	r5, .L169
.L156:
	movs	r0, #20
.LEHB2:
	bl	_Znwj(PLT)
.LEHE2:
	mov	r1, r0
	mov	r0, r5
	ldr	r5, [r6, #-4]
	mov	r3, r9
	mov	r2, r7
	str	r5, [r1, #16]
	bl	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_(PLT)
	ldr	r3, [r4, #20]
	adds	r3, r3, #1
	str	r3, [r4, #20]
.L155:
	cmp	r8, r6
	beq	.L163
	ldr	r3, [r4, #20]
	b	.L157
.L163:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L169:
	ldr	r5, [r7, #16]
	cmp	fp, r5
	ite	ge
	movge	r5, #0
	movlt	r5, #1
	b	.L156
.L159:
	movs	r5, #0
	b	.L154
.L160:
	ldr	r0, [r4, #8]
	bl	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0(PLT)
.LEHB3:
	bl	__cxa_end_cleanup(PLT)
.LEHE3:
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5533:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5533-.LLSDACSB5533
.LLSDACSB5533:
	.uleb128 .LEHB2-.LFB5533
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L160-.LFB5533
	.uleb128 0
	.uleb128 .LEHB3-.LFB5533
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
.LLSDACSE5533:
	.section	.text._ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,"axG",%progbits,_ZNSt3setIiSt4lessIiESaIiEEC5ESt16initializer_listIiERKS1_RKS2_,comdat
	.fnend
	.size	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_, .-_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
	.weak	_ZNSt3setIiSt4lessIiESaIiEEC1ESt16initializer_listIiERKS1_RKS2_
	.thumb_set _ZNSt3setIiSt4lessIiESaIiEEC1ESt16initializer_listIiERKS1_RKS2_,_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev,"axG",%progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev, %function
_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev:
	.fnstart
.LFB5559:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldr	r5, [r0, #8]
	cbz	r5, .L171
.L173:
	mov	r4, r5
	ldr	r5, [r5]
	add	r3, r4, #12
	ldr	r0, [r4, #4]
	cmp	r0, r3
	beq	.L172
	ldr	r1, [r4, #12]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L172:
	movs	r1, #36
	mov	r0, r4
	bl	_ZdlPvj(PLT)
	cmp	r5, #0
	bne	.L173
.L171:
	ldrd	r0, r2, [r6]
	movs	r1, #0
	lsls	r2, r2, #2
	bl	memset(PLT)
	ldr	r0, [r6]
	add	r3, r6, #24
	movs	r2, #0
	ldr	r1, [r6, #4]
	cmp	r0, r3
	strd	r2, r2, [r6, #8]
	beq	.L174
	lsls	r1, r1, #2
	bl	_ZdlPvj(PLT)
.L174:
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.cantunwind
	.fnend
	.size	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev, .-_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED1Ev
	.thumb_set _ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED1Ev,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev
	.section	.text._ZNSt7__cxx114listIiSaIiEE4sortEv,"axG",%progbits,_ZNSt7__cxx114listIiSaIiEE4sortEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx114listIiSaIiEE4sortEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx114listIiSaIiEE4sortEv, %function
_ZNSt7__cxx114listIiSaIiEE4sortEv:
	.fnstart
.LFB5578:
	@ args = 0, pretend = 0, frame = 520
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r5, [r0]
	sub	sp, sp, #520
	cmp	r5, r0
	beq	.L180
	ldr	r3, [r5]
	mov	r8, r0
	cmp	r0, r3
	beq	.L180
	mov	r9, sp
	add	r10, sp, #8
	mov	r3, r10
	str	r9, [r9]
	str	r9, [sp, #4]
.L182:
	add	r2, sp, #520
	strd	r3, r3, [r3]
	adds	r3, r3, #8
	cmp	r3, r2
	bne	.L182
	mov	r7, r10
.L193:
	ldr	r2, [r5]
	mov	r1, r5
	mov	r0, r9
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_(PLT)
	cmp	r7, r10
	beq	.L213
	mov	r5, r10
.L190:
	ldr	r4, [r5]
	cmp	r4, r5
	beq	.L184
	ldr	r1, [r9]
	cmp	r1, r9
	bne	.L185
	b	.L186
.L188:
	cmp	r4, r5
	it	ne
	cmpne	r1, r9
	beq	.L216
.L185:
	ldr	r3, [r4, #8]
	ldr	r2, [r1, #8]
	cmp	r2, r3
	it	ge
	ldrge	r4, [r4]
	bge	.L188
	ldr	r6, [r1]
	mov	r0, r4
	mov	r2, r6
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_(PLT)
	mov	r1, r6
	cmp	r4, r5
	it	ne
	cmpne	r1, r9
	bne	.L185
.L216:
	cmp	r1, r9
	beq	.L186
	mov	r2, r9
	mov	r0, r5
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_(PLT)
.L186:
	mov	r1, r5
	mov	r0, r9
	adds	r5, r5, #8
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_(PLT)
	cmp	r7, r5
	bne	.L190
.L213:
	mov	r1, r7
	mov	r0, r9
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_(PLT)
.L202:
	adds	r7, r7, #8
.L192:
	ldr	r5, [r8]
	cmp	r8, r5
	bne	.L193
	add	r8, sp, #16
	cmp	r7, r8
	it	ne
	movne	r6, r10
	beq	.L201
.L200:
	ldr	r4, [r6, #8]
	ldr	r1, [r8, #-8]
.L215:
	cmp	r1, r6
	it	ne
	cmpne	r4, r8
	beq	.L195
.L217:
	ldr	r3, [r4, #8]
	ldr	r2, [r1, #8]
	cmp	r2, r3
	it	ge
	ldrge	r4, [r4]
	bge	.L215
	ldr	r9, [r1]
	mov	r0, r4
	mov	r2, r9
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_(PLT)
	mov	r1, r9
	cmp	r1, r6
	it	ne
	cmpne	r4, r8
	bne	.L217
.L195:
	cmp	r6, r1
	beq	.L199
	mov	r2, r6
	mov	r0, r8
	bl	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_(PLT)
.L199:
	add	r8, r8, #8
	adds	r6, r6, #8
	cmp	r7, r8
	bne	.L200
.L201:
	mov	r1, r5
	sub	r0, r7, #8
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_(PLT)
.L180:
	add	sp, sp, #520
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L184:
	mov	r1, r5
	mov	r0, r9
	bl	_ZNSt8__detail15_List_node_base4swapERS0_S1_(PLT)
	cmp	r7, r5
	bne	.L192
	b	.L202
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx114listIiSaIiEE4sortEv, .-_ZNSt7__cxx114listIiSaIiEE4sortEv
	.section	.text._ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED2Ev,"axG",%progbits,_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED2Ev, %function
_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED2Ev:
	.fnstart
.LFB5587:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, .L221
	ldr	r3, .L221+4
	add	r2, r0, #44
.LPIC3:
	add	r5, pc
	ldr	r0, [r0, #36]
	cmp	r0, r2
	ldr	r3, [r5, r3]
	add	r3, r3, #8
	str	r3, [r4]
	beq	.L219
	ldr	r1, [r4, #44]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L219:
	ldr	r3, .L221+8
	mov	r0, r4
	ldr	r3, [r5, r3]
	adds	r3, r3, #8
	str	r3, [r0], #28
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L222:
	.align	2
.L221:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC3+4)
	.word	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED2Ev, .-_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED2Ev
	.weak	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED1Ev
	.thumb_set _ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED1Ev,_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED2Ev
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode.isra.0, %function
_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode.isra.0:
	.fnstart
.LFB6594:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r8, r0, #68
	mov	r4, r0
	.pad #28
	sub	sp, sp, #28
	ldr	r10, .L247
	mov	r0, r8
	mov	r6, r1
	mov	r5, r2
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L247+4
.LPIC4:
	add	r10, pc
	movs	r1, #0
	ldr	r3, [r10, r3]
	str	r3, [sp, #12]
	mov	r2, r3
	ldr	r3, .L247+8
	strh	r1, [r4, #184]	@ movhi
	adds	r2, r2, #8
	strd	r1, r1, [r4, #188]
	strd	r1, r1, [r4, #196]
	str	r2, [r4, #68]
	str	r1, [r4, #180]
	ldr	r3, [r10, r3]
	ldrd	r7, r3, [r3, #4]
	str	r3, [sp, #4]
	str	r7, [r4]
	mov	r2, r3
	ldr	r3, [r7, #-12]
	str	r2, [r4, r3]
	str	r1, [r4, #4]
	ldr	r0, [r7, #-12]
	add	r0, r0, r4
.LEHB4:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE4:
	orr	r3, r5, #8
	str	r3, [sp]
	ldr	r3, .L247+12
	add	fp, r4, #36
	ldr	r1, .L247+16
	movs	r5, #0
	add	r9, r4, #8
	ldr	r2, [r10, r3]
	add	r0, r2, #12
	adds	r2, r2, #32
	str	r0, [r4]
	mov	r0, fp
	str	r2, [r4, #68]
	ldr	r3, [r10, r1]
	strd	r5, r5, [r4, #12]
	add	r2, r3, #8
	strd	r5, r5, [r4, #20]
	strd	r5, r5, [r4, #28]
	str	r2, [r4, #8]
	str	r3, [sp, #8]
	bl	_ZNSt6localeC1Ev(PLT)
	ldr	r2, .L247+20
	add	r3, r4, #44
	add	r0, r4, #52
	ldr	r2, [r10, r2]
	ldrd	r10, r6, [r6]
	adds	r2, r2, #8
	str	r2, [r4, #8]
	clz	r2, r10
	cmp	r6, #0
	str	r5, [r4, #40]
	mov	r5, r3
	lsr	r2, r2, #5
	str	r0, [r4, #44]
	it	eq
	moveq	r2, #0
	cbnz	r2, .L245
	cmp	r6, #15
	str	r6, [sp, #20]
	bhi	.L246
	cmp	r6, #1
	bne	.L227
	ldrb	r3, [r10]	@ zero_extendqisi2
	strb	r3, [r4, #52]
.L228:
	ldr	r3, [sp, #20]
	movs	r0, #0
	ldr	r2, [r4, #44]
	str	r3, [r4, #48]
	ldr	r1, [sp]
	strb	r0, [r2, r3]
	mov	r0, r9
.LEHB5:
	bl	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE17_M_stringbuf_initESt13_Ios_Openmode(PLT)
.LEHE5:
	mov	r1, r9
	mov	r0, r8
.LEHB6:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE6:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L227:
	cmp	r6, #0
	beq	.L228
	b	.L226
.L246:
	add	r1, sp, #20
	mov	r0, r3
.LEHB7:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj(PLT)
	ldr	r3, [sp, #20]
	str	r0, [r4, #44]
	str	r3, [r4, #52]
.L226:
	mov	r2, r6
	mov	r1, r10
	bl	memcpy(PLT)
	b	.L228
.L245:
	ldr	r0, .L247+24
.LPIC5:
	add	r0, pc
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.LEHE7:
.L235:
.L234:
	ldr	r3, [sp, #12]
	mov	r0, r8
	adds	r3, r3, #8
	str	r3, [r4, #68]
	bl	_ZNSt8ios_baseD2Ev(PLT)
.LEHB8:
	bl	__cxa_end_cleanup(PLT)
.LEHE8:
.L238:
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L231:
	ldr	r3, [sp, #8]
	mov	r0, fp
	adds	r3, r3, #8
	str	r3, [r4, #8]
	bl	_ZNSt6localeD1Ev(PLT)
.L232:
	ldr	r3, [r7, #-12]
	ldr	r2, [sp, #4]
	str	r7, [r4]
	str	r2, [r4, r3]
	movs	r3, #0
	str	r3, [r4, #4]
	b	.L234
.L236:
	mov	r0, r9
	bl	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED1Ev(PLT)
	b	.L232
.L237:
	b	.L231
.L248:
	.align	2
.L247:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC4+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.word	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(GOT)
	.word	.LC8-(.LPIC5+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6594:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6594-.LLSDACSB6594
.LLSDACSB6594:
	.uleb128 .LEHB4-.LFB6594
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L235-.LFB6594
	.uleb128 0
	.uleb128 .LEHB5-.LFB6594
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L238-.LFB6594
	.uleb128 0
	.uleb128 .LEHB6-.LFB6594
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L236-.LFB6594
	.uleb128 0
	.uleb128 .LEHB7-.LFB6594
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L237-.LFB6594
	.uleb128 0
	.uleb128 .LEHB8-.LFB6594
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
.LLSDACSE6594:
	.text
	.fnend
	.size	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode.isra.0, .-_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode.isra.0
	.section	.text._ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED0Ev,"axG",%progbits,_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED0Ev, %function
_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED0Ev:
	.fnstart
.LFB5589:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, .L252
	ldr	r3, .L252+4
	add	r2, r0, #44
.LPIC6:
	add	r5, pc
	ldr	r0, [r0, #36]
	cmp	r0, r2
	ldr	r3, [r5, r3]
	add	r3, r3, #8
	str	r3, [r4]
	beq	.L250
	ldr	r1, [r4, #44]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L250:
	ldr	r3, .L252+8
	mov	r0, r4
	ldr	r3, [r5, r3]
	adds	r3, r3, #8
	str	r3, [r0], #28
	bl	_ZNSt6localeD1Ev(PLT)
	mov	r0, r4
	movs	r1, #60
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L253:
	.align	2
.L252:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC6+4)
	.word	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED0Ev, .-_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED0Ev
	.section	.text._ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"axG",%progbits,_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE, %function
_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE:
	.fnstart
.LFB5623:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	movs	r3, #0
	.pad #48
	sub	sp, sp, #48
	mov	r4, r1
	add	r8, sp, #20
	ldr	r9, .L283
	mov	r0, r8
	add	r7, sp, #32
	str	r3, [sp, #28]
.LPIC7:
	add	r9, pc
	strb	r3, [sp, #32]
	ldr	r3, [r5]
	ldr	r1, [r3, #-12]
	str	r7, [sp, #24]
	add	r1, r1, r5
	adds	r1, r1, #108
	bl	_ZNSt6localeC1ERKS_(PLT)
	ldr	r3, .L283+4
	ldr	r3, [r9, r3]
	str	r3, [sp, #12]
	mov	r0, r3
	bl	_ZNKSt6locale2id5_M_idEv(PLT)
	ldr	r3, [sp, #20]
	ldr	r3, [r3, #4]
	ldr	r6, [r3, r0, lsl #2]
	cmp	r6, #0
	beq	.L255
	mov	r0, r8
	bl	_ZNSt6localeD1Ev(PLT)
	ldrb	r3, [r6, #28]	@ zero_extendqisi2
	cbz	r3, .L280
	ldrb	r9, [r6, #77]	@ zero_extendqisi2
.L258:
	ldrb	r6, [r6, #78]	@ zero_extendqisi2
.L261:
	add	r8, sp, #24
	ldr	r2, [sp, #28]
	movs	r3, #8
	movs	r1, #0
	mov	r0, r8
	str	r9, [sp]
.LEHB9:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEjjjc(PLT)
	ldr	r3, [r4]
	cbnz	r3, .L281
.L262:
	ldrd	r1, r2, [sp, #24]
	mov	r0, r5
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r3, [sp, #24]
	mov	r4, r0
	cmp	r3, r7
	beq	.L254
	ldr	r1, [sp, #32]
	mov	r0, r3
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L254:
	mov	r0, r4
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L281:
	rbit	r3, r3
	clz	r3, r3
	cmp	r3, #7
	bgt	.L262
.L263:
	rsb	r2, r3, #7
	ldr	r1, [sp, #24]
	adds	r3, r3, #1
	strb	r6, [r1, r2]
	ldr	r2, [r4]
	lsrs	r2, r2, r3
	beq	.L262
	rbit	r2, r2
	clz	r2, r2
	add	r3, r3, r2
	cmp	r3, #7
	bls	.L263
	b	.L262
.L280:
	mov	r0, r6
	add	r8, sp, #24
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv(PLT)
	ldr	r3, .L283+8
	ldr	r10, [r9, r3]
	ldr	r3, [r6]
	ldr	r3, [r3, #24]
	cmp	r3, r10
	it	eq
	moveq	r9, #48
	bne	.L282
.L259:
	ldrb	r3, [r6, #28]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L258
	mov	r0, r6
	add	r8, sp, #24
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv(PLT)
	ldr	r3, [r6]
	ldr	r3, [r3, #24]
	cmp	r3, r10
	it	eq
	moveq	r6, #49
	beq	.L261
	mov	r0, r6
	movs	r1, #49
	blx	r3
	mov	r6, r0
	b	.L261
.L282:
	movs	r1, #48
	mov	r0, r6
	blx	r3
.LEHE9:
	mov	r9, r0
	b	.L259
.L255:
.LEHB10:
	bl	_ZSt16__throw_bad_castv(PLT)
.LEHE10:
.L270:
.L266:
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB11:
	bl	__cxa_end_cleanup(PLT)
.LEHE11:
.L269:
	mov	r0, r8
	add	r8, sp, #24
	bl	_ZNSt6localeD1Ev(PLT)
	b	.L266
.L284:
	.align	2
.L283:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC7+4)
	.word	_ZNSt5ctypeIcE2idE(GOT)
	.word	_ZNKSt5ctypeIcE8do_widenEc(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5623:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5623-.LLSDACSB5623
.LLSDACSB5623:
	.uleb128 .LEHB9-.LFB5623
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L270-.LFB5623
	.uleb128 0
	.uleb128 .LEHB10-.LFB5623
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L269-.LFB5623
	.uleb128 0
	.uleb128 .LEHB11-.LFB5623
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
.LLSDACSE5623:
	.section	.text._ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"axG",%progbits,_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.fnend
	.size	_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE, .-_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.section	.text._ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv,"axG",%progbits,_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv, %function
_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv:
	.fnstart
.LFB5879:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, [r0]
	cmp	r4, r0
	beq	.L285
	mov	r5, r0
.L287:
	mov	r0, r4
	ldr	r4, [r4]
	movs	r1, #12
	bl	_ZdlPvj(PLT)
	cmp	r4, r5
	bne	.L287
.L285:
	pop	{r3, r4, r5, pc}
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv, .-_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_,"axG",%progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_, %function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_:
	.fnstart
.LFB6079:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r0
	ldr	r4, [r1, #8]
	add	r9, r1, #4
	cbz	r4, .L291
	ldrd	r8, r7, [r2]
.L310:
	ldrd	fp, r5, [r4, #16]
	cmp	r5, r7
	mov	r6, r5
	it	cs
	movcs	r6, r7
	cbz	r6, .L336
	mov	r2, r6
	mov	r1, r8
	mov	r0, fp
	bl	memcmp(PLT)
	cmp	r0, #0
	itt	eq
	subeq	r3, r5, r7
	cmpeq	r3, #0
	blt	.L293
	mov	r2, r6
	mov	r1, fp
	mov	r0, r8
	bl	memcmp(PLT)
	cbnz	r0, .L298
.L294:
	subs	r0, r7, r5
.L298:
	ldr	r5, [r4, #8]
	cmp	r0, #0
	bge	.L337
	mov	r9, r4
	mov	r4, r5
	cmp	r4, #0
	bne	.L310
.L291:
	mov	r0, r10
	strd	r9, r9, [r10]
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L336:
	subs	r3, r5, r7
	cmp	r3, #0
	bge	.L294
.L293:
	ldr	r4, [r4, #12]
	cmp	r4, #0
	bne	.L310
	b	.L291
.L337:
	ldr	r6, [r4, #12]
	cbz	r5, .L299
.L338:
	ldr	fp, [r5, #20]
	mov	r2, r7
	mov	r1, r8
	cmp	r7, fp
	it	cs
	movcs	r2, fp
	cbz	r2, .L300
	ldr	r0, [r5, #16]
	bl	memcmp(PLT)
	cbnz	r0, .L301
.L300:
	sub	r0, fp, r7
.L301:
	ldrd	r3, r2, [r5, #8]
	cmp	r0, #0
	itet	ge
	movge	r4, r5
	movlt	r5, r2
	movge	r5, r3
	cmp	r5, #0
	bne	.L338
.L299:
	cbz	r6, .L304
.L339:
	ldr	r5, [r6, #20]
	mov	r2, r7
	mov	r0, r8
	cmp	r7, r5
	it	cs
	movcs	r2, r5
	cbz	r2, .L305
	ldr	r1, [r6, #16]
	bl	memcmp(PLT)
	cbnz	r0, .L306
.L305:
	subs	r0, r7, r5
.L306:
	ldrd	r2, r3, [r6, #8]
	cmp	r0, #0
	itet	lt
	movlt	r9, r6
	movge	r6, r3
	movlt	r6, r2
	cmp	r6, #0
	bne	.L339
.L304:
	mov	r0, r10
	strd	r4, r9, [r10]
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.cantunwind
	.fnend
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_, .-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_,"axG",%progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_, %function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_:
	.fnstart
.LFB6251:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r1
	ldr	r4, [r1, #8]
	sub	sp, sp, #12
	mov	r8, r0
	str	r2, [sp, #4]
	cmp	r4, #0
	beq	.L363
	ldr	r3, [sp, #4]
	ldrd	r7, r6, [r3]
	b	.L346
.L354:
	mov	r4, r3
.L346:
	ldr	r5, [r4, #20]
	mov	r9, r6
	ldr	fp, [r4, #16]
	mov	r0, r7
	cmp	r6, r5
	it	cs
	movcs	r9, r5
	cmp	r9, #0
	beq	.L343
	mov	r2, r9
	mov	r1, fp
	bl	memcmp(PLT)
	cbnz	r0, .L344
.L343:
	subs	r0, r6, r5
.L344:
	ldrd	r3, r1, [r4, #8]
	cmp	r0, #0
	itee	lt
	movlt	r1, #1
	movge	r3, r1
	movge	r1, #0
	cmp	r3, #0
	bne	.L354
	cbnz	r1, .L342
	mov	r10, r4
.L347:
	cmp	r9, #0
	beq	.L350
	mov	r2, r9
	mov	r1, r7
	mov	r0, fp
	bl	memcmp(PLT)
	cbz	r0, .L350
.L351:
	movs	r3, #0
	cmp	r0, #0
	ite	lt
	strdlt	r3, r10, [r8]
	strdge	r4, r3, [r8]
.L340:
	mov	r0, r8
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L350:
	subs	r0, r5, r6
	b	.L351
.L363:
	adds	r4, r1, #4
.L342:
	ldr	r3, [r10, #12]
	cmp	r3, r4
	itt	eq
	moveq	r3, #0
	strdeq	r3, r4, [r8]
	beq	.L340
	mov	r0, r4
	mov	r10, r4
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(PLT)
	ldr	r3, [sp, #4]
	ldrd	fp, r5, [r0, #16]
	mov	r4, r0
	ldrd	r7, r6, [r3]
	mov	r9, r5
	cmp	r5, r6
	it	cs
	movcs	r9, r6
	b	.L347
	.cantunwind
	.fnend
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_, .-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
	.global	__aeabi_uidivmod
	.section	.text._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j,"axG",%progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j, %function
_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j:
	.fnstart
.LFB6300:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r3
	ldr	r3, [r0]
	ldr	r7, [r3, r1, lsl #2]
	cbz	r7, .L364
	ldr	r5, [r7]
	mov	r8, r0
	mov	r9, r1
	mov	fp, r2
	ldr	r6, [r5, #32]
	b	.L367
.L366:
	ldr	r4, [r5]
	mov	r7, r5
	cbz	r4, .L368
	ldr	r6, [r4, #32]
	mov	r5, r4
	ldr	r1, [r8, #4]
	mov	r0, r6
	bl	__aeabi_uidivmod(PLT)
	cmp	r9, r1
	bne	.L380
.L367:
	cmp	r6, r10
	bne	.L366
	ldr	r2, [fp, #4]
	ldr	r3, [r5, #8]
	cmp	r2, r3
	bne	.L366
	cbz	r2, .L364
	ldr	r1, [r5, #4]
	ldr	r0, [fp]
	bl	memcmp(PLT)
	cmp	r0, #0
	bne	.L366
.L364:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L368:
	mov	r7, r4
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L380:
	movs	r7, #0
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.cantunwind
	.fnend
	.size	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j, .-_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j
	.section	.rodata._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_.str1.4,"aMS",%progbits,1
	.align	2
.LC9:
	.ascii	"unordered_map::at\000"
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,"axG",%progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_, %function
_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_:
	.fnstart
.LFB5867:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #12]
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	cmp	r3, #20
	bhi	.L382
	ldr	r4, [r0, #8]
	cbz	r4, .L383
	ldr	r5, [r1, #4]
	b	.L386
.L384:
	ldr	r4, [r4]
	cbz	r4, .L383
.L386:
	ldr	r3, [r4, #8]
	cmp	r5, r3
	bne	.L384
	ldr	r0, [r6]
	ldr	r1, [r4, #4]
	cbz	r5, .L385
	mov	r2, r5
	bl	memcmp(PLT)
	cmp	r0, #0
	bne	.L384
.L385:
	add	r0, r4, #28
	pop	{r4, r5, r6, pc}
.L382:
	ldrd	r0, r1, [r1]
	movw	r2, #26887
	movt	r2, 50959
	bl	_ZSt11_Hash_bytesPKvjj(PLT)
	ldr	r1, [r4, #4]
	mov	r5, r0
	bl	__aeabi_uidivmod(PLT)
	mov	r3, r5
	mov	r2, r6
	mov	r0, r4
	bl	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j(PLT)
	cbz	r0, .L383
	ldr	r4, [r0]
	cmp	r4, #0
	bne	.L385
.L383:
	ldr	r0, .L404
.LPIC8:
	add	r0, pc
.LEHB12:
	bl	_ZSt20__throw_out_of_rangePKc(PLT)
.LEHE12:
.L405:
	.align	2
.L404:
	.word	.LC9-(.LPIC8+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5867:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5867-.LLSDACSB5867
.LLSDACSB5867:
	.uleb128 .LEHB12-.LFB5867
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
.LLSDACSE5867:
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,"axG",%progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,comdat
	.fnend
	.size	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_, .-_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_
	.section	.text._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"axG",%progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_, %function
_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_:
	.fnstart
.LFB6138:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r3, [r0, #12]
	mov	r6, r1
	cmp	r3, #20
	bhi	.L407
	ldr	r4, [r0, #8]
	cbz	r4, .L408
	ldr	r5, [r1, #4]
	b	.L411
.L409:
	ldr	r4, [r4]
	cbz	r4, .L408
.L411:
	ldr	r3, [r4, #8]
	cmp	r5, r3
	bne	.L409
	cbz	r5, .L408
	ldr	r7, [r6]
.L410:
	ldr	r1, [r4, #4]
	mov	r2, r5
	mov	r0, r7
	bl	memcmp(PLT)
	cbz	r0, .L408
	ldr	r4, [r4]
	cbz	r4, .L408
	ldr	r3, [r4, #8]
	cmp	r3, r5
	beq	.L410
	ldr	r4, [r4]
	cmp	r4, #0
	bne	.L411
.L408:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L407:
	ldrd	r0, r1, [r1]
	movw	r2, #26887
	movt	r2, 50959
	bl	_ZSt11_Hash_bytesPKvjj(PLT)
	ldr	r1, [r4, #4]
	mov	r5, r0
	bl	__aeabi_uidivmod(PLT)
	mov	r0, r4
	mov	r3, r5
	mov	r2, r6
	bl	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L408
	ldr	r4, [r0]
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA6138:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6138-.LLSDACSB6138
.LLSDACSB6138:
.LLSDACSE6138:
	.section	.text._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"axG",%progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
	.fnend
	.size	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_, .-_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj,"axG",%progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj, %function
_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj:
	.fnstart
.LFB6305:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	itt	eq
	moveq	r9, r0
	moveq	r3, #0
	mov	r6, r1
	mov	r5, r0
	itt	eq
	streq	r3, [r9, #24]!
	moveq	r10, r9
	beq	.L433
	mov	r4, r2
	cmp	r1, #536870912
	bcs	.L455
	lsls	r7, r1, #2
	mov	r0, r7
.LEHB13:
	bl	_Znwj(PLT)
	add	r9, r5, #24
	mov	r2, r7
	movs	r1, #0
	mov	r10, r0
	bl	memset(PLT)
.L433:
	ldr	fp, [r5, #8]
	movs	r7, #0
	str	r7, [r5, #8]
	cmp	fp, #0
	beq	.L436
	add	r8, r5, #8
.L440:
	mov	r4, fp
	mov	r1, r6
	ldr	fp, [fp]
	ldr	r0, [r4, #32]
	bl	__aeabi_uidivmod(PLT)
	ldr	r3, [r10, r1, lsl #2]
	cbz	r3, .L456
	ldr	r3, [r3]
	str	r3, [r4]
	ldr	r3, [r10, r1, lsl #2]
	str	r4, [r3]
	cmp	fp, #0
	bne	.L440
.L436:
	ldrd	r0, r1, [r5]
	cmp	r0, r9
	beq	.L441
	lsls	r1, r1, #2
	bl	_ZdlPvj(PLT)
.L441:
	strd	r10, r6, [r5]
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L456:
	ldr	r3, [r5, #8]
	str	r3, [r4]
	str	r4, [r5, #8]
	str	r8, [r10, r1, lsl #2]
	ldr	r3, [r4]
	cbz	r3, .L438
	str	r4, [r10, r7, lsl #2]
.L438:
	mov	r7, r1
	cmp	fp, #0
	bne	.L440
	b	.L436
.L455:
	cmp	r1, #1073741824
	bcc	.L435
	bl	_ZSt28__throw_bad_array_new_lengthv(PLT)
.L435:
	bl	_ZSt17__throw_bad_allocv(PLT)
.LEHE13:
.L444:
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r4]
	str	r3, [r5, #20]
.LEHB14:
	bl	__cxa_rethrow(PLT)
.LEHE14:
.L445:
	bl	__cxa_end_catch(PLT)
.LEHB15:
	bl	__cxa_end_cleanup(PLT)
.LEHE15:
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA6305:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT6305-.LLSDATTD6305
.LLSDATTD6305:
	.byte	0x1
	.uleb128 .LLSDACSE6305-.LLSDACSB6305
.LLSDACSB6305:
	.uleb128 .LEHB13-.LFB6305
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L444-.LFB6305
	.uleb128 0x1
	.uleb128 .LEHB14-.LFB6305
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L445-.LFB6305
	.uleb128 0
	.uleb128 .LEHB15-.LFB6305
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
.LLSDACSE6305:
	.byte	0x1
	.byte	0
	.align	2
	.word	0
.LLSDATT6305:
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj,"axG",%progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj,comdat
	.fnend
	.size	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj, .-_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,"axG",%progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_, %function
_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_:
	.fnstart
.LFB5862:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r1
	mov	r4, r0
	.pad #24
	sub	sp, sp, #24
	ldr	r1, [r1, #4]
	ldr	r0, [r5]
	movw	r2, #26887
	movt	r2, 50959
	bl	_ZSt11_Hash_bytesPKvjj(PLT)
	ldr	r1, [r4, #4]
	mov	r9, r0
	bl	__aeabi_uidivmod(PLT)
	mov	r3, r9
	mov	r2, r5
	mov	r0, r4
	mov	r8, r1
	bl	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEjRS7_j(PLT)
	mov	r7, r0
	cbz	r0, .L458
	ldr	r7, [r0]
	add	r0, r7, #28
	cmp	r7, #0
	beq	.L478
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L458:
	mov	r10, r5
	movs	r0, #36
.LEHB16:
	bl	_Znwj(PLT)
.LEHE16:
	mov	r6, r0
	str	r7, [r0], #12
	ldr	r3, [r10], #8
	str	r0, [r6, #4]
	cmp	r10, r3
	beq	.L469
.L461:
	str	r3, [r6, #4]
	ldr	r3, [r5, #8]
	str	r3, [r6, #12]
.L463:
	ldr	r2, [r5, #4]
	movs	r3, #0
	str	r2, [r6, #8]
	add	r1, r4, #16
	strb	r3, [r5, #8]
	add	r0, sp, #16
	str	r3, [r5, #4]
	str	r3, [r6, #28]
	movs	r3, #1
	str	r10, [r5]
	str	r3, [sp]
	ldr	r2, [r4, #20]
	str	r2, [sp, #12]
	ldr	r3, [r4, #12]
	ldr	r2, [r4, #4]
.LEHB17:
	bl	_ZNKSt8__detail20_Prime_rehash_policy14_M_need_rehashEjjj(PLT)
.LEHE17:
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	cbnz	r3, .L479
.L464:
	ldr	r5, [r4]
	lsl	r7, r8, #2
	str	r9, [r6, #32]
	ldr	r3, [r5, r8, lsl #2]
	cbz	r3, .L465
	ldr	r3, [r3]
	str	r3, [r6]
	ldr	r3, [r5, r8, lsl #2]
	str	r6, [r3]
.L466:
	ldr	r3, [r4, #12]
	add	r0, r6, #28
	adds	r3, r3, #1
	str	r3, [r4, #12]
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L478:
	mov	r10, r5
	movs	r0, #36
.LEHB18:
	bl	_Znwj(PLT)
.LEHE18:
	mov	r6, r0
	str	r7, [r0], #12
	ldr	r3, [r10], #8
	str	r0, [r6, #4]
	cmp	r3, r10
	bne	.L461
.L469:
	ldr	r2, [r5, #4]
	mov	r1, r10
	adds	r2, r2, #1
	bl	memcpy(PLT)
	b	.L463
.L479:
	ldr	r1, [sp, #20]
	add	r2, sp, #12
	mov	r0, r4
.LEHB19:
	bl	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEjRKj(PLT)
.LEHE19:
	ldr	r1, [r4, #4]
	mov	r0, r9
	bl	__aeabi_uidivmod(PLT)
	mov	r8, r1
	b	.L464
.L465:
	ldr	r3, [r4, #8]
	str	r3, [r6]
	str	r6, [r4, #8]
	cbz	r3, .L467
	ldr	r0, [r3, #32]
	ldr	r1, [r4, #4]
	bl	__aeabi_uidivmod(PLT)
	str	r6, [r5, r1, lsl #2]
.L467:
	add	r3, r4, #8
	str	r3, [r5, r7]
	b	.L466
.L470:
	adds	r0, r6, #4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	movs	r1, #36
	mov	r0, r6
	bl	_ZdlPvj(PLT)
.LEHB20:
	bl	__cxa_end_cleanup(PLT)
.LEHE20:
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5862:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5862-.LLSDACSB5862
.LLSDACSB5862:
	.uleb128 .LEHB16-.LFB5862
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB5862
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L470-.LFB5862
	.uleb128 0
	.uleb128 .LEHB18-.LFB5862
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB19-.LFB5862
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L470-.LFB5862
	.uleb128 0
	.uleb128 .LEHB20-.LFB5862
	.uleb128 .LEHE20-.LEHB20
	.uleb128 0
	.uleb128 0
.LLSDACSE5862:
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,"axG",%progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,comdat
	.fnend
	.size	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_, .-_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
	.section	.rodata.str1.4
	.align	2
.LC10:
	.ascii	"hello \000"
	.align	2
.LC11:
	.ascii	"cs\000"
	.align	2
.LC12:
	.ascii	"str\000"
	.align	2
.LC2:
	.ascii	"cat\000"
	.align	2
.LC14:
	.ascii	"k\000"
	.align	2
.LC15:
	.ascii	"k7\000"
	.align	2
.LC16:
	.ascii	"x\000"
	.align	2
.LC17:
	.ascii	" word\000"
	.align	2
.LC18:
	.ascii	"10 0x1f abc 7,8\012line two\012\012end\000"
	.align	2
.LC19:
	.ascii	"zz\000"
	.align	2
.LC20:
	.ascii	"hello world\000"
	.align	2
.LC21:
	.ascii	"HELLO!!\000"
	.align	2
.LC22:
	.ascii	"--\000"
	.align	2
.LC23:
	.ascii	"basic_string::append\000"
	.align	2
.LC24:
	.ascii	"basic_string::erase\000"
	.align	2
.LC25:
	.ascii	"%s: __pos (which is %zu) > this->size() (which is %"
	.ascii	"zu)\000"
	.align	2
.LC26:
	.ascii	"wor\000"
	.align	2
.LC27:
	.ascii	"z\000"
	.align	2
.LC28:
	.ascii	"a\000"
	.align	2
.LC29:
	.ascii	"42\000"
	.align	2
.LC30:
	.ascii	"stoi\000"
	.align	2
.LC31:
	.ascii	"1.5\000"
	.align	2
.LC32:
	.ascii	"stod\000"
	.align	2
.LC33:
	.ascii	"%f\000"
	.align	2
.LC34:
	.ascii	"ab\000"
	.align	2
.LC35:
	.ascii	"cd\000"
	.align	2
.LC36:
	.ascii	"basic_string::at: __n (which is %zu) >= this->size("
	.ascii	") (which is %zu)\000"
	.align	2
.LC37:
	.ascii	"sum \000"
	.align	2
.LC38:
	.ascii	"abc\012\000"
	.align	2
.LC39:
	.ascii	"000102030405060708091011121314151617181920212223242"
	.ascii	"526272829303132333435363738394041424344454647484950"
	.ascii	"515253545556575859606162636465666768697071727374757"
	.ascii	"67778798081828384858687888990919293949596979899\000"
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
.LFB5095:
	@ args = 0, pretend = 0, frame = 1168
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, .L775+56
	vpush.64	{d8}
	.vsave {d8}
	.pad #1180
	subw	sp, sp, #1180
.LPIC9:
	add	r3, pc
	ldr	r1, .L775+60
	mov	r2, r3
	str	r3, [sp, #36]
.LPIC10:
	add	r1, pc
	ldr	r3, .L775+64
	ldr	r4, [r2, r3]
	str	r4, [sp, #20]
	mov	r0, r4
	mov	r5, r4
.LEHB21:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	movs	r1, #42
	bl	_ZNSolsEi(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	vldr.64	d0, .L775
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	movs	r1, #1
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movs	r1, #0
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	orr	r2, r2, #1
	str	r2, [r3, #12]
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r3, [r0]
	mov	r4, r0
	movs	r1, #10
	ldr	r3, [r3, #-12]
	add	r3, r3, r0
	ldr	r0, [r3, #124]
	bl	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0(PLT)
	mov	r1, r0
	mov	r0, r4
	movs	r4, #8
	bl	_ZNSo3putEc(PLT)
	bl	_ZNSo5flushEv(PLT)
	ldr	r3, [r5]
	movs	r1, #255
	mov	r0, r5
	ldr	r2, [r3, #-12]
	add	r2, r2, r5
	ldr	r3, [r2, #12]
	bic	r3, r3, #74
	orr	r3, r3, #8
	str	r3, [r2, #12]
	bl	_ZNSolsEi(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movs	r1, #255
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	orr	r2, r2, #512
	str	r2, [r3, #12]
	bl	_ZNSolsEi(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movs	r1, #32
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #74
	orr	r2, r2, #64
	str	r2, [r3, #12]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	movs	r1, #8
	bl	_ZNSolsEi(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movs	r1, #32
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #74
	orr	r2, r2, #2
	str	r2, [r3, #12]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movw	r1, #48879
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #74
	orr	r2, r2, #16384
	orr	r2, r2, #8
	str	r2, [r3, #12]
	bl	_ZNSolsEi(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movs	r1, #10
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #16896
	bic	r2, r2, #74
	orr	r2, r2, #2
	str	r2, [r3, #12]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r3, [r5]
	mov	r0, r5
	movs	r1, #42
	ldr	r3, [r3, #-12]
	add	r3, r3, r5
	str	r4, [r3, #8]
	bl	_ZNSolsEi(PLT)
	movs	r1, #124
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movs	r1, #42
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	str	r4, [r3, #8]
	bic	r2, r2, #176
	orr	r2, r2, #32
	str	r2, [r3, #12]
	bl	_ZNSolsEi(PLT)
	movs	r1, #124
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r3, [r0]
	mov	r5, r0
	ldr	r4, [r3, #-12]
	add	r4, r4, r0
	ldrb	r3, [r4, #117]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L752
	mov	r3, r4
.L481:
	movs	r2, #42
	strb	r2, [r4, #116]
	mov	r0, r5
	movs	r4, #8
	ldr	r2, [r3, #12]
	mvn	r1, #41
	str	r4, [r3, #8]
	bic	r2, r2, #176
	orr	r2, r2, #128
	str	r2, [r3, #12]
	bl	_ZNSolsEi(PLT)
	movs	r1, #124
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	mvn	r1, #41
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	str	r4, [r3, #8]
	bic	r2, r2, #176
	orr	r2, r2, #16
	str	r2, [r3, #12]
	bl	_ZNSolsEi(PLT)
	ldr	r3, [r0]
	mov	r6, r0
	ldr	r5, [r3, #-12]
	add	r5, r5, r0
	ldrb	r3, [r5, #117]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L753
.L482:
	movs	r4, #32
	movs	r1, #10
	strb	r4, [r5, #116]
	mov	r0, r6
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r6, [sp, #20]
	vldr.64	d0, .L775+8
	add	r5, sp, #760
	mov	r0, r6
	add	fp, sp, #968
	ldr	r3, [r6]
	ldr	r3, [r3, #-12]
	add	r3, r3, r6
	ldr	r2, [r3, #12]
	bic	r2, r2, #260
	orr	r2, r2, #4
	str	r2, [r3, #12]
	movs	r2, #3
	str	r2, [r3, #4]
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	mov	r1, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	vldr.64	d0, .L775+16
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #260
	orr	r2, r2, #256
	str	r2, [r3, #12]
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	mov	r1, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	vldr.64	d0, .L775+24
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #260
	str	r2, [r3, #12]
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	mov	r1, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	vldr.64	d0, .L775+32
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	mov	r1, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	vldr.64	d0, .L775+40
	bl	_ZNSo9_M_insertIeEERSoT_(PLT)
	mov	r1, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movs	r1, #5
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	orr	r2, r2, #2048
	str	r2, [r3, #12]
	bl	_ZNSolsEi(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	movs	r1, #10
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #2048
	str	r2, [r3, #12]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mov	r1, r5
	mov	r0, r6
	movs	r2, #3
	movs	r3, #4
	strd	r2, [sp, #760]
	bl	_ZlsRSoRK1P(PLT)
	mov	r1, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	movw	r1, #4660
	bl	_ZNSo9_M_insertIPKvEERSoT_(PLT)
	mov	r1, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L775+68
.LPIC11:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r1, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L775+72
	add	r2, sp, #556
	mov	r4, r0
.LPIC12:
	add	r1, pc
	mov	r0, fp
	str	r2, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE21:
	ldrd	r1, r2, [sp, #968]
	mov	r0, r4
.LEHB22:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mvn	r1, #2
	bl	_ZNSolsEs(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	movs	r1, #117
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	adr	r3, .L775+48
	ldrd	r2, [r3]
	bl	_ZNSo9_M_insertIxEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mov	r2, #-1
	mov	r3, #-1
	bl	_ZNSo9_M_insertIyEERSoT_(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE22:
	mov	r0, fp
	add	r7, sp, #976
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r3, .L775+76
	add	r2, sp, #156
	add	r1, sp, #776
.LPIC13:
	add	r3, pc
	str	r2, [sp, #32]
	str	r1, [sp, #40]
	movs	r1, #0
	strd	r1, r1, [sp, #160]
	str	r1, [sp, #176]
	add	r1, sp, #160
	str	r1, [sp, #8]
	strd	r1, r1, [sp, #168]
	ldm	r3, {r0, r1, r2, r3}
	str	r5, [sp, #12]
	stm	r5, {r0, r1, r2, r3}
	b	.L776
.L777:
	.align	3
.L775:
	.word	-266631570
	.word	1074340345
	.word	1431655765
	.word	1071994197
	.word	-927712936
	.word	1086856406
	.word	630506365
	.word	1420970413
	.word	-1610612736
	.word	1069128089
	.word	1431655765
	.word	1070945621
	.word	-2045911175
	.word	28744
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC9+4)
	.word	.LC10-(.LPIC10+4)
	.word	_ZSt4cout(GOT)
	.word	.LC11-(.LPIC11+4)
	.word	.LC12-(.LPIC12+4)
	.word	.LANCHOR0-(.LPIC13+4)
.L776:
.L526:
	ldr	r3, [sp, #12]
	str	r7, [sp, #968]
	ldr	r6, [r3], #4
	str	r3, [sp, #12]
	cmp	r6, #0
	beq	.L754
	mov	r0, r6
	bl	strlen(PLT)
	ldr	r3, [sp, #28]
	mov	r4, r0
	cmp	r0, #15
	str	r0, [r3]
	bhi	.L755
	cmp	r0, #1
	bne	.L486
	ldrb	r3, [r6]	@ zero_extendqisi2
	strb	r3, [sp, #976]
.L488:
	mov	r3, r7
.L487:
	str	r4, [sp, #972]
	mov	r2, #0
	strb	r2, [r3, r4]
	ldr	r3, [sp, #32]
	ldr	r4, [r3, #8]
	cmp	r4, #0
	beq	.L632
	ldrd	r10, r9, [sp, #968]
	ldr	r8, [sp, #8]
.L493:
	ldrd	r0, r6, [r4, #16]
	cmp	r6, r9
	mov	r2, r6
	it	cs
	movcs	r2, r9
	cbz	r2, .L490
	mov	r1, r10
	bl	memcmp(PLT)
	cbnz	r0, .L491
.L490:
	sub	r0, r6, r9
.L491:
	ldrd	r3, r2, [r4, #8]
	cmp	r0, #0
	itet	ge
	movge	r8, r4
	movlt	r4, r2
	movge	r4, r3
	cmp	r4, #0
	bne	.L493
	ldr	r3, [sp, #8]
	cmp	r8, r3
	beq	.L489
	ldrd	r1, r4, [r8, #16]
	cmp	r4, r9
	mov	r2, r4
	it	cs
	movcs	r2, r9
	cbz	r2, .L494
	mov	r0, r10
	bl	memcmp(PLT)
	cbnz	r0, .L495
.L494:
	sub	r0, r9, r4
.L495:
	cmp	r0, #0
	blt	.L489
.L496:
	ldr	r3, [r8, #40]
	cmp	r10, r7
	add	r3, r3, #1
	str	r3, [r8, #40]
	beq	.L525
	ldr	r1, [sp, #976]
	mov	r0, r10
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L525:
	ldr	r3, [sp, #12]
	ldr	r2, [sp, #40]
	cmp	r3, r2
	bne	.L526
	ldr	r3, [sp, #32]
	ldr	r4, [r3, #12]
	ldr	r3, [sp, #8]
	cmp	r4, r3
	beq	.L533
	add	r8, sp, #204
	mov	r9, #61
	b	.L527
.L756:
	movs	r2, #1
	mov	r1, r8
.LEHB23:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	mov	r6, r0
.L530:
	ldr	r1, [r4, #40]
	mov	r0, r6
	bl	_ZNSolsEi(PLT)
	add	r1, sp, #324
	movs	r2, #32
	mov	r3, r0
	strb	r2, [r1]
	ldr	r6, [r0]
	ldr	r6, [r6, #-12]
	add	r3, r3, r6
	ldr	r3, [r3, #8]
	cbz	r3, .L531
	movs	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	mov	r0, r4
	bl	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base(PLT)
	ldr	r3, [sp, #8]
	mov	r4, r0
	cmp	r0, r3
	beq	.L533
.L527:
	ldrd	r1, r2, [r4, #16]
	ldr	r0, [sp, #20]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	strb	r9, [r8]
	mov	r6, r0
	ldr	r3, [r0]
	ldr	r3, [r3, #-12]
	add	r3, r3, r0
	ldr	r3, [r3, #8]
	cmp	r3, #0
	bne	.L756
	movs	r1, #61
	bl	_ZNSo3putEc(PLT)
	b	.L530
.L531:
	mov	r1, r2
	bl	_ZNSo3putEc(PLT)
	mov	r0, r4
	bl	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base(PLT)
	ldr	r3, [sp, #8]
	mov	r4, r0
	cmp	r0, r3
	bne	.L527
.L533:
	ldr	r1, .L778+8
	mov	r2, r5
	mov	r0, fp
.LPIC15:
	add	r1, pc
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE23:
	ldr	r3, [sp, #32]
	ldr	r4, [r3, #8]
	cmp	r4, #0
	beq	.L638
	ldrd	r10, r8, [sp, #968]
	ldr	r9, [sp, #8]
.L538:
	ldr	r6, [r4, #20]
	cmp	r6, r8
	mov	r2, r6
	it	cs
	movcs	r2, r8
	cbz	r2, .L535
	ldr	r0, [r4, #16]
	mov	r1, r10
	bl	memcmp(PLT)
	cbnz	r0, .L536
.L535:
	sub	r0, r6, r8
.L536:
	ldrd	r3, r2, [r4, #8]
	cmp	r0, #0
	itet	ge
	movge	r9, r4
	movlt	r4, r2
	movge	r4, r3
	cmp	r4, #0
	bne	.L538
	ldr	r3, [sp, #8]
	cmp	r9, r3
	beq	.L534
	ldr	r4, [r9, #20]
	cmp	r4, r8
	mov	r2, r4
	it	cs
	movcs	r2, r8
	cbz	r2, .L539
	ldr	r1, [r9, #16]
	mov	r0, r10
	bl	memcmp(PLT)
	mov	r3, r0
	cbnz	r0, .L540
.L539:
	sub	r3, r8, r4
.L540:
	ldr	r2, [sp, #8]
	bics	r9, r9, r3, asr #32
	it	cs
	movcs	r9, r2
.L534:
	ldr	r4, [sp, #8]
	ldr	r0, [sp, #20]
	subs	r1, r9, r4
	it	ne
	movne	r1, #1
.LEHB24:
	bl	_ZNSo9_M_insertImEERSoT_(PLT)
	ldr	r6, [sp, #32]
	ldr	r1, [r6, #20]
	bl	_ZNSo9_M_insertImEERSoT_(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE24:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L778+12
	ldr	r2, [sp, #28]
	mov	r0, fp
.LPIC16:
	add	r1, pc
.LEHB25:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
	mov	r9, r6
	mov	r1, r6
	mov	r2, fp
	mov	r0, r5
	bl	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_(PLT)
	ldrd	r6, r8, [r5]
	ldr	r3, [r9, #12]
	cmp	r3, r6
	it	eq
	cmpeq	r8, r4
	beq	.L541
	cmp	r6, r8
	itt	ne
	ldrne	r9, [sp, #32]
	ldrne	r10, [sp, #8]
	beq	.L543
.L542:
	mov	r0, r6
	bl	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base(PLT)
	mov	r1, r10
	mov	r3, r0
	mov	r0, r6
	mov	r6, r3
	bl	_ZSt28_Rb_tree_rebalance_for_erasePSt18_Rb_tree_node_baseRS_(PLT)
	mov	r4, r0
	ldr	r0, [r0, #16]
	add	r3, r4, #24
	cmp	r0, r3
	beq	.L544
	ldr	r1, [r4, #24]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L544:
	movs	r1, #44
	mov	r0, r4
	bl	_ZdlPvj(PLT)
	ldr	r3, [r9, #20]
	cmp	r8, r6
	add	r3, r3, #-1
	str	r3, [r9, #20]
	bne	.L542
.L543:
	mov	r0, fp
	add	r4, sp, #104
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r3, .L778+16
	str	r5, [sp]
	movs	r2, #4
.LPIC17:
	add	r3, pc
	str	r2, [r4, #4]
	str	fp, [r4]
	add	r6, sp, #180
	str	r4, [sp, #68]
	ldm	r3, {r0, r1, r2, r3}
	stm	fp, {r0, r1, r2, r3}
	ldr	r3, [sp, #28]
	ldm	r4, {r1, r2}
	mov	r0, r6
	str	r6, [sp, #40]
	bl	_ZNSt3setIiSt4lessIiESaIiEEC1ESt16initializer_listIiERKS1_RKS2_(PLT)
.LEHE25:
	ldr	r4, [r6, #12]
	add	r6, sp, #184
	cmp	r4, r6
	beq	.L548
.L546:
	ldr	r1, [r4, #16]
	ldr	r0, [sp, #20]
.LEHB26:
	bl	_ZNSolsEi(PLT)
	mov	r0, r4
	bl	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base(PLT)
	mov	r4, r0
	cmp	r0, r6
	bne	.L546
.L548:
	ldr	r0, [sp, #20]
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE26:
	ldr	r3, .L778+20
	movs	r4, #0
	ldr	r10, .L778+24
	add	r2, sp, #324
.LPIC48:
	add	r3, pc
	mov	r9, #1
	str	r3, [sp, #16]
.LPIC18:
	add	r10, pc
	add	r3, sp, #348
	addw	r6, sp, #969
	str	r3, [sp, #324]
	add	r8, sp, #768
	mov	r3, #1065353216
	str	r2, [sp, #8]
	strd	r4, r4, [sp, #332]
	strd	r4, r4, [sp, #344]
	str	r9, [sp, #328]
	str	r3, [sp, #340]	@ float
	b	.L554
.L550:
	str	r0, [sp, #968]
	ldr	r2, [r3, #8]
	str	r2, [sp, #976]
.L551:
	ldr	r2, [r3, #4]
	str	r2, [sp, #972]
	movs	r2, #0
	str	r1, [r3]
	mov	r1, fp
	ldr	r0, [sp, #8]
	str	r2, [r3, #4]
	strb	r2, [r3, #8]
.LEHB27:
	bl	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_(PLT)
.LEHE27:
	str	r4, [r0]
	ldr	r0, [sp, #968]
	cmp	r0, r7
	beq	.L552
	ldr	r1, [sp, #976]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L552:
	ldr	r0, [r5]
	cmp	r0, r8
	beq	.L553
	ldr	r1, [r5, #8]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L553:
	adds	r4, r4, #1
	adds	r6, r6, #2
	cmp	r4, #100
	beq	.L757
.L554:
	movs	r2, #45
	cmp	r4, #9
	str	r8, [r5]
	ble	.L758
	movs	r1, #2
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r3, [r5]
	movs	r2, #201
	ldr	r1, [sp, #16]
	mov	r0, fp
	str	r3, [sp, #12]
	bl	memcpy(PLT)
	add	r2, fp, r4, lsl #1
	ldr	r3, [sp, #12]
	ldrb	r2, [r2, #1]	@ zero_extendqisi2
	strb	r2, [r3, #1]
	ldrb	r2, [r6, #-1]	@ zero_extendqisi2
.L629:
	strb	r2, [r3]
	movs	r2, #0
	mov	r3, r10
	mov	r1, r2
	mov	r0, r5
	str	r9, [sp]
.LEHB28:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj(PLT)
.LEHE28:
	mov	r1, r0
	str	r7, [sp, #968]
	ldr	r2, [r0, #4]
	mov	r3, r0
	ldr	r0, [r1], #8
	cmp	r0, r1
	bne	.L550
	adds	r2, r2, #1
	mov	r0, r7
	str	r3, [sp, #24]
	str	r1, [sp, #12]
	bl	memcpy(PLT)
	ldr	r1, [sp, #12]
	ldr	r3, [sp, #24]
	b	.L551
.L632:
	ldr	r8, [sp, #8]
.L489:
	movs	r0, #44
.LEHB29:
	bl	_Znwj(PLT)
.LEHE29:
	ldr	r3, [sp, #968]
	add	r2, r0, #24
	ldr	r10, [sp, #972]
	mov	r9, r0
	cmp	r3, r7
	str	r2, [sp, #44]
	str	r2, [r0, #16]
	beq	.L759
	str	r3, [r0, #16]
	ldr	r3, [sp, #976]
	str	r3, [r0, #24]
.L498:
	movs	r3, #0
	str	r3, [sp, #972]
	strb	r3, [sp, #976]
	movs	r3, #0
	str	r3, [r9, #40]
	add	r3, r9, #16
	str	r3, [sp, #16]
	ldr	r3, [sp, #8]
	str	r10, [r9, #20]
	cmp	r8, r3
	str	r7, [sp, #968]
	beq	.L760
	ldr	r4, [r8, #20]
	ldr	r3, [r9, #16]
	cmp	r4, r10
	mov	r2, r4
	ldr	r6, [r8, #16]
	it	cs
	movcs	r2, r10
	str	r3, [sp, #24]
	cmp	r2, #0
	beq	.L761
	ldr	r0, [sp, #24]
	mov	r1, r6
	str	r2, [sp, #48]
	bl	memcmp(PLT)
	cmp	r0, #0
	ldr	r2, [sp, #48]
	itt	eq
	subeq	r3, r10, r4
	cmpeq	r3, #0
	blt	.L506
	ldr	r1, [sp, #24]
	mov	r0, r6
	bl	memcmp(PLT)
	mov	r3, r0
	cbnz	r0, .L515
.L507:
	sub	r3, r4, r10
.L515:
	cmp	r3, #0
	blt	.L762
.L516:
	ldr	r0, [r9, #16]
	ldr	r3, [sp, #44]
	cmp	r3, r0
	beq	.L524
	ldr	r1, [r9, #24]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L524:
	mov	r0, r9
	movs	r1, #44
	bl	_ZdlPvj(PLT)
.L523:
	ldr	r10, [sp, #968]
	b	.L496
.L486:
	cmp	r0, #0
	beq	.L488
	mov	r0, r7
	b	.L485
.L755:
	movs	r2, #0
	mov	r1, r3
	mov	r0, fp
	mov	r8, r3
.LEHB30:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj(PLT)
.LEHE30:
	ldr	r3, [r8]
	str	r0, [sp, #968]
	str	r3, [sp, #976]
.L485:
	mov	r2, r4
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r3, [sp, #28]
	ldr	r4, [r3]
	ldr	r3, [sp, #968]
	b	.L487
.L758:
	movs	r1, #1
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	add	r2, r4, #48
	ldr	r3, [r5]
	uxtb	r2, r2
	b	.L629
.L757:
	ldr	r3, [sp, #8]
	ldr	r3, [r3, #8]
	cmp	r3, #0
	beq	.L642
	movs	r1, #0
.L556:
	ldr	r2, [r3, #28]
	ldr	r3, [r3]
	add	r1, r1, r2
	cmp	r3, #0
	bne	.L556
.L555:
	ldr	r0, [sp, #20]
.LEHB31:
	bl	_ZNSolsEi(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L778+28
	add	r9, sp, #352
	mov	r4, r0
	mov	r2, r9
.LPIC19:
	add	r1, pc
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE31:
	ldr	r6, [sp, #8]
	mov	r1, r5
	mov	r0, r6
.LEHB32:
	bl	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_(PLT)
	mov	r3, r0
	mov	r0, r4
	ldr	r1, [r3]
	bl	_ZNSolsEi(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L778+32
	mov	r4, r0
	ldr	r2, [sp, #28]
	mov	r0, fp
.LPIC20:
	add	r1, pc
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE32:
	mov	r1, fp
	mov	r0, r6
	bl	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_(PLT)
	subs	r1, r0, #0
	it	ne
	movne	r1, #1
	mov	r0, r4
.LEHB33:
	bl	_ZNSo9_M_insertImEERSoT_(PLT)
	movs	r1, #10
	add	r10, sp, #120
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE33:
	mov	r0, fp
	mov	r4, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r3, .L778+36
	movs	r2, #0
	str	r2, [r10, #8]
.LPIC21:
	add	r3, pc
	add	r6, sp, #980
	adds	r3, r3, #16
	strd	r10, r10, [r10]
	str	r6, [sp, #44]
	ldm	r3, {r0, r1, r2}
	stm	fp, {r0, r1, r2}
.L557:
	movs	r0, #12
.LEHB34:
	bl	_Znwj(PLT)
.LEHE34:
	ldr	r3, [r4], #4
	mov	r1, r10
	str	r3, [r0, #8]
	bl	_ZNSt8__detail15_List_node_base7_M_hookEPS0_(PLT)
	ldr	r3, [r10, #8]
	cmp	r4, r6
	add	r3, r3, #1
	str	r3, [r10, #8]
	bne	.L557
	mov	r0, r10
	bl	_ZNSt7__cxx114listIiSaIiEE4sortEv(PLT)
	mov	r0, r10
	bl	_ZNSt8__detail15_List_node_base10_M_reverseEv(PLT)
	ldr	r4, [r10]
	cmp	r4, r10
	beq	.L565
	add	r6, sp, #228
	mov	r8, #44
	b	.L561
.L763:
	movs	r2, #1
	mov	r1, r6
.LEHB35:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r4, [r4]
	cmp	r4, r10
	beq	.L565
.L561:
	ldr	r1, [r4, #8]
	ldr	r0, [sp, #20]
	bl	_ZNSolsEi(PLT)
	strb	r8, [r6]
	mov	r3, r0
	ldr	r2, [r0]
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r3, [r3, #8]
	cmp	r3, #0
	bne	.L763
	movs	r1, #44
	bl	_ZNSo3putEc(PLT)
	ldr	r4, [r4]
	cmp	r4, r10
	bne	.L561
.L565:
	ldr	r0, [sp, #20]
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE35:
	add	r8, sp, #1040
	mov	r0, r8
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L778+40
	ldr	r0, [sp, #36]
	movs	r1, #0
	ldr	r3, [r0, r3]
	str	r3, [sp, #24]
	mov	r2, r3
	ldr	r3, .L778+44
	strh	r1, [sp, #1156]	@ movhi
	adds	r2, r2, #8
	str	r1, [sp, #1152]
	str	r1, [sp, #1160]
	str	r1, [sp, #1164]
	str	r1, [sp, #1168]
	str	r1, [sp, #1172]
	str	r2, [sp, #1040]
	ldr	r4, [r0, r3]
	ldr	r6, [r4, #8]
	ldr	r3, [r4, #12]
	str	r3, [sp, #16]
	mov	r0, r3
	ldr	r3, [r6, #-12]
	str	r6, [sp, #968]
	add	r3, r3, #1176
	add	r3, sp, r3
	str	r0, [r3, #-208]
	str	r1, [sp, #972]
	ldr	r0, [r6, #-12]
	add	r0, r0, fp
.LEHB36:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE36:
	ldr	r3, [r4, #16]
	ldr	r1, [r4, #20]
	str	r3, [sp, #976]
	ldr	r0, [r3, #-12]
	mov	r2, r1
	str	r1, [sp, #56]
	movs	r1, #0
	str	r3, [sp, #52]
	str	r2, [r7, r0]
	add	r0, r0, r7
.LEHB37:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE37:
	ldr	r3, [r4, #4]
	add	r0, sp, #1008
	str	r3, [sp, #48]
	mov	r2, r3
	ldr	r3, [r4, #24]
	str	r3, [sp, #12]
	movs	r4, #0
	ldr	r3, .L778+48
	ldr	r2, [r2, #-12]
	ldr	r1, .L778+52
	add	r2, r2, #1176
	vldr.64	d7, .L778	@ int
	add	ip, sp, r2
	ldr	r2, [sp, #12]
	str	r2, [ip, #-208]
	ldr	r2, [sp, #36]
	ldr	r3, [r2, r3]
	add	r2, r3, #12
	str	r2, [sp, #968]
	add	r2, r3, #52
	str	r2, [sp, #1040]
	ldr	r2, [sp, #36]
	adds	r3, r3, #32
	str	r3, [sp, #976]
	ldr	r3, [r2, r1]
	str	r3, [sp, #64]
	strd	r4, r4, [sp, #984]
	adds	r3, r3, #8
	strd	r4, r4, [sp, #992]
	str	r3, [sp, #980]
	vstr.64	d7, [sp, #1000]	@ int
	bl	_ZNSt6localeC1Ev(PLT)
	ldr	r3, .L778+56
	mov	r0, r8
	ldr	r2, [sp, #36]
	ldr	r1, [sp, #44]
	ldr	r3, [r2, r3]
	str	r3, [sp, #60]
	str	r4, [sp, #1020]
	adds	r3, r3, #8
	strb	r4, [sp, #1024]
	str	r3, [sp, #980]
	movs	r3, #24
	str	r3, [sp, #1012]
	add	r3, sp, #1024
	str	r3, [sp, #1016]
.LEHB38:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE38:
	mov	r0, r7
	movs	r1, #1
.LEHB39:
	bl	_ZNSolsEi(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	vmov.f64	d0, #2.5e+0
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	ldr	r1, .L778+60
.LPIC22:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE39:
	add	r2, sp, #204
	add	r4, sp, #84
	movs	r3, #0
	mov	r1, r4
	mov	r0, fp
	mov	r6, r2
	str	r3, [r2, #4]
	strb	r3, [r2, #8]
	add	r3, sp, #212
	str	r3, [r2]
	str	r2, [sp, #44]
.LEHB40:
	bl	_ZNSirsERi(PLT)
	add	r1, sp, #96
	bl	_ZNSi10_M_extractIdEERSiRT_(PLT)
	mov	r1, r6
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	ldr	r7, [sp, #20]
	ldr	r1, [r4]
	mov	r0, r7
	bl	_ZNSolsEi(PLT)
	movs	r1, #47
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r3, [sp, #68]
	vldr.64	d0, [r3, #-8]
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	movs	r1, #47
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, [r6, #4]
	mov	r4, r6
	ldr	r1, [r6]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, [sp, #1060]
	ubfx	r1, r1, #1, #1
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L778+64
	mov	r2, r9
	mov	r0, r5
.LPIC23:
	add	r1, pc
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE40:
	ldr	r8, [sp, #28]
	movs	r2, #8
	mov	r1, r5
	mov	r0, r8
.LEHB41:
	bl	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode.isra.0(PLT)
.LEHE41:
	mov	r0, r5
	add	r6, sp, #88
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r1, r6
	mov	r0, r8
.LEHB42:
	bl	_ZNSirsERi(PLT)
	ldr	r1, [r6]
	mov	r0, r7
	bl	_ZNSolsEi(PLT)
	ldr	r3, [r8]
	mov	r1, r6
	mov	r0, r8
	ldr	r2, [r3, #-12]
	add	r2, r2, r8
	ldr	r3, [r2, #12]
	bic	r3, r3, #74
	orr	r3, r3, #8
	str	r3, [r2, #12]
	bl	_ZNSirsERi(PLT)
	movs	r1, #32
	mov	r0, r7
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, [r6]
	bl	_ZNSolsEi(PLT)
	mov	r3, r0
	mov	r1, r4
	mov	r0, r8
	ldr	r2, [r3]
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #74
	orr	r2, r2, #2
	str	r2, [r3, #12]
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	ldrd	r1, r2, [r4]
	mov	r0, r7
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r3, [r8]
	mov	r1, r6
	mov	r0, r8
	ldr	r2, [r3, #-12]
	add	r2, r2, r8
	ldr	r3, [r2, #12]
	bic	r3, r3, #74
	orr	r3, r3, #2
	str	r3, [r2, #12]
	bl	_ZNSirsERi(PLT)
	add	r4, sp, #83
	mov	r0, r8
	mov	r1, r4
	bl	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_RS3_(PLT)
	ldr	r1, [r6]
	mov	r0, r7
	bl	_ZNSolsEi(PLT)
	ldrb	r1, [r4]	@ zero_extendqisi2
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE42:
	ldr	r2, [r8]
	movs	r3, #0
	str	r3, [sp, #232]
	add	r1, sp, #228
	strb	r3, [sp, #236]
	str	r1, [sp, #12]
	ldr	r3, [r2, #-12]
	add	r3, r3, r8
	ldr	r4, [r3, #124]
	add	r3, sp, #236
	str	r3, [sp, #228]
	cmp	r4, #0
	beq	.L576
	add	r7, sp, #136
	mov	r8, #91
	b	.L571
.L765:
	ldrb	r2, [r4, #39]	@ zero_extendqisi2
.L578:
	ldr	r1, [sp, #12]
	ldr	r0, [sp, #28]
.LEHB43:
	bl	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_(PLT)
	ldr	r3, [r0]
	ldr	r3, [r3, #-12]
	add	r0, r0, r3
	ldr	r3, [r0, #20]
	tst	r3, #5
	bne	.L764
	ldr	r0, [sp, #20]
	strb	r8, [r7]
	ldr	r3, [r0]
	ldr	r3, [r3, #-12]
	add	r3, r3, r0
	ldr	r3, [r3, #8]
	cmp	r3, #0
	beq	.L572
	movs	r2, #1
	mov	r1, r7
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.L573:
	ldr	r3, [sp, #12]
	ldrd	r1, r2, [r3]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	add	r1, sp, #276
	movs	r2, #93
	mov	r3, r0
	strb	r2, [r1]
	ldr	r4, [r0]
	ldr	r4, [r4, #-12]
	add	r3, r3, r4
	ldr	r3, [r3, #8]
	cmp	r3, #0
	beq	.L574
	movs	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.L575:
	ldr	r2, [sp, #28]
	ldr	r3, [r2]
	ldr	r3, [r3, #-12]
	add	r3, r3, r2
	ldr	r4, [r3, #124]
	cmp	r4, #0
	beq	.L576
.L571:
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L765
	mov	r0, r4
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv(PLT)
	ldr	r3, .L778+68
	ldr	r2, [sp, #36]
	ldr	r2, [r2, r3]
	ldr	r3, [r4]
	ldr	r3, [r3, #24]
	cmp	r3, r2
	it	eq
	moveq	r2, #10
	beq	.L578
	mov	r0, r4
	movs	r1, #10
	blx	r3
	mov	r2, r0
	b	.L578
.L761:
	sub	r3, r10, r4
	cmp	r3, #0
	bge	.L507
.L506:
	ldr	r3, [sp, #32]
	ldr	r3, [r3, #12]
	cmp	r3, r8
	beq	.L644
	mov	r0, r8
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(PLT)
	mov	r6, r0
	ldrd	r0, r4, [r0, #16]
	cmp	r4, r10
	mov	r2, r4
	it	cs
	movcs	r2, r10
	cbz	r2, .L511
	ldr	r1, [sp, #24]
	bl	memcmp(PLT)
	mov	r3, r0
	cbnz	r0, .L512
.L511:
	sub	r3, r4, r10
.L512:
	cmp	r3, #0
	blt	.L766
.L520:
	add	r6, sp, #112
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #32]
	mov	r0, r6
	bl	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_(PLT)
	ldrd	r4, r8, [sp, #112]
.L504:
	cmp	r8, #0
	beq	.L767
.L514:
	subs	r0, r4, #0
	ldr	r3, [sp, #8]
	it	ne
	movne	r0, #1
	cmp	r8, r3
	it	eq
	orreq	r0, r0, #1
	cmp	r0, #0
	beq	.L517
.L510:
	mov	r2, r8
	ldr	r3, [sp, #8]
	mov	r1, r9
	mov	r8, r9
	bl	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_(PLT)
	ldr	r2, [sp, #32]
	ldr	r3, [r2, #20]
	adds	r3, r3, #1
	str	r3, [r2, #20]
	b	.L523
.L779:
	.align	3
.L778:
	.word	0
	.word	0
	.word	.LC2-(.LPIC15+4)
	.word	.LC2-(.LPIC16+4)
	.word	.LANCHOR1-(.LPIC17+4)
	.word	.LC39-(.LPIC48+4)
	.word	.LC14-(.LPIC18+4)
	.word	.LC15-(.LPIC19+4)
	.word	.LC16-(.LPIC20+4)
	.word	.LANCHOR1-(.LPIC21+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.word	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(GOT)
	.word	.LC17-(.LPIC22+4)
	.word	.LC18-(.LPIC23+4)
	.word	_ZNKSt5ctypeIcE8do_widenEc(GOT)
.L760:
	ldr	r2, [sp, #32]
	ldr	r3, [r2, #20]
	cmp	r3, #0
	beq	.L520
	ldr	r8, [r2, #16]
	ldr	r1, [r9, #16]
	ldrd	r0, r4, [r8, #16]
	cmp	r4, r10
	mov	r2, r4
	it	cs
	movcs	r2, r10
	cmp	r2, #0
	beq	.L768
	bl	memcmp(PLT)
	mov	r3, r0
	cbnz	r0, .L503
	sub	r3, r4, r10
.L503:
	cmp	r3, #0
	bge	.L520
	movs	r4, #0
	cmp	r8, #0
	bne	.L514
.L767:
	mov	r8, r4
	b	.L516
.L574:
	mov	r1, r2
	bl	_ZNSo3putEc(PLT)
	b	.L575
.L572:
	ldr	r4, [sp, #20]
	movs	r1, #91
	mov	r0, r4
	bl	_ZNSo3putEc(PLT)
	mov	r0, r4
	b	.L573
.L764:
	ldr	r4, [sp, #20]
	movs	r1, #10
	mov	r0, r4
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L780+24
	add	r7, sp, #300
	mov	r2, r7
	mov	r0, r9
.LPIC24:
	add	r1, pc
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE43:
	movs	r2, #8
	mov	r1, r9
	mov	r0, r5
.LEHB44:
	bl	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode.isra.0(PLT)
.LEHE44:
	mov	r0, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r1, r6
	mov	r0, r5
.LEHB45:
	bl	_ZNSirsERi(PLT)
	ldr	r3, [r5, #88]
	mov	r0, r4
	tst	r3, #5
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, [r6]
	bl	_ZNSolsEi(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L780+28
	add	r8, sp, #252
	mov	r2, r9
	mov	r0, r8
.LPIC25:
	add	r1, pc
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE45:
	movs	r3, #7
	str	r3, [sp]
	ldr	r3, .L780+32
	movs	r2, #5
	movs	r1, #0
	mov	r0, r8
.LPIC26:
	add	r3, pc
.LEHB46:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEjjPKcj(PLT)
	ldr	r2, .L780+36
	movs	r1, #3
	mov	r0, r8
.LPIC27:
	add	r2, pc
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6insertEjPKc(PLT)
	add	r3, sp, #360
	movs	r2, #120
	movs	r1, #20
	mov	r0, r9
	str	r3, [r9]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
.LEHE46:
	ldr	r2, [r8, #4]
	mvn	r3, #-1073741824
	subs	r3, r3, r2
	ldrd	r1, r2, [r9]
	cmp	r2, r3
	bhi	.L769
	mov	r0, r8
.LEHB47:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj(PLT)
.LEHE47:
	mov	r0, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r3, [r8, #4]
	cmp	r3, #4
	bls	.L770
	subs	r3, r3, #5
	movs	r1, #5
	cmp	r3, #2
	mov	r0, r8
	it	cs
	movcs	r3, #2
	mov	r2, r3
.LEHB48:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE8_M_eraseEjj(PLT)
	ldrd	r1, r2, [r8]
	ldr	r0, [sp, #20]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L780+40
	mov	r4, r0
	movs	r2, #0
	mov	r0, r8
.LPIC31:
	add	r1, pc
	bl	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcj(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSo9_M_insertImEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mov	r4, r0
	movs	r3, #6
	movs	r2, #3
	mov	r1, r8
	mov	r0, r9
	bl	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEjj(PLT)
.LEHE48:
	ldrd	r1, r2, [r9]
	mov	r0, r4
.LEHB49:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mov	r4, r0
	movs	r1, #120
	mov	r2, #-1
	mov	r0, r8
	bl	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE5rfindEcj(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSo9_M_insertImEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r2, .L780+44
	mov	r4, r0
	ldrd	r0, r1, [r8]
.LPIC32:
	add	r2, pc
	bl	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0(PLT)
	mov	r1, r0
	mov	r0, r4
	lsrs	r1, r1, #31
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r2, .L780+48
	mov	r4, r0
	ldrd	r0, r1, [r8]
.LPIC33:
	add	r2, pc
	bl	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE49:
	mov	r0, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L780+52
	add	r3, sp, #276
	add	r2, sp, #76
.LPIC34:
	add	r1, pc
	mov	r0, r3
	mov	r4, r3
	str	r3, [sp, #16]
.LEHB50:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE50:
	ldr	r3, .L780+56
	ldr	r2, [sp, #36]
	ldr	r1, .L780+60
	ldr	r2, [r2, r3]
	movs	r3, #10
	str	r3, [sp]
.LPIC35:
	add	r1, pc
	mov	r0, r2
	str	r2, [sp, #56]
	movs	r3, #0
	ldr	r2, [r4]
.LEHB51:
	bl	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_(PLT)
	ldr	r1, .L780+64
	vmov	s16, r0	@ int
	add	r2, sp, #80
	mov	r0, r7
.LPIC36:
	add	r1, pc
	vcvt.f64.s32	d8, s16
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE51:
	bl	__errno_location(PLT)
	mov	r4, r0
	ldr	r6, [r7]
	movs	r3, #0
	str	r6, [sp, #48]
	mov	r1, r9
	mov	r0, r6
	ldr	r6, [r4]
	str	r3, [r4]
	bl	strtod(PLT)
	ldr	r3, [r9]
	ldr	r2, [sp, #48]
	cmp	r2, r3
	beq	.L771
	ldr	r3, [r4]
	cmp	r3, #34
	beq	.L772
	cbnz	r3, .L584
	str	r6, [r4]
.L584:
	vadd.f64	d0, d8, d0
	ldr	r0, [sp, #20]
.LEHB52:
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r3, .L780+68
	vmov.f64	d7, #3.5e+0
	ldr	r6, [sp, #36]
	mov	r4, r0
	mov	r2, #328
	mov	r0, r9
	ldr	r3, [r6, r3]
	str	r3, [sp, #48]
	mov	r1, r3
	ldr	r3, .L780+72
	vstr.64	d7, [sp]
.LPIC39:
	add	r3, pc
	bl	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_St9__va_listEjSB_z(PLT)
.LEHE52:
	ldrd	r1, r2, [r9]
	mov	r0, r4
.LEHB53:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	add	r1, sp, #136
	movs	r2, #0
	movs	r3, #0
	movt	r3, 16368
	strd	r2, [r1]
	movs	r2, #0
	mov	r3, #1073741824
	strd	r2, [r1, #8]
	bl	_ZStlsIdcSt11char_traitsIcEERSt13basic_ostreamIT0_T1_ES6_RKSt7complexIT_E(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	add	r1, sp, #92
	movs	r3, #77
	str	r3, [r1]
	bl	_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE53:
	mov	r0, r9
	add	r4, sp, #416
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #16]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r4
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L780+76
	ldr	r2, [sp, #24]
	movs	r1, #0
	strh	r1, [r9, #180]	@ movhi
	adds	r2, r2, #8
	str	r1, [r9, #176]
	str	r2, [r9, #64]
	strd	r1, r1, [r9, #184]
	strd	r1, r1, [r9, #192]
	ldr	r3, [r6, r3]
	ldr	r2, [r3, #4]
	ldr	r3, [r3, #8]
	str	r2, [r9]
	ldr	r0, [r2, #-12]
	str	r2, [sp, #48]
	str	r3, [sp, #52]
	str	r3, [r9, r0]
	add	r0, r0, r9
.LEHB54:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE54:
	ldr	r3, .L780+80
	add	r0, sp, #384
	ldr	r2, [sp, #64]
	adds	r2, r2, #8
	ldr	r3, [r6, r3]
	movs	r6, #0
	str	r2, [r9, #4]
	strd	r6, r6, [r9, #8]
	add	r2, r3, #12
	strd	r6, r6, [r9, #16]
	adds	r3, r3, #32
	str	r2, [r9]
	movs	r2, #0
	str	r3, [r9, #64]
	movs	r3, #0
	strd	r2, [sp, #376]
	bl	_ZNSt6localeC1Ev(PLT)
	ldr	r3, [sp, #60]
	mov	r0, r4
	str	r6, [r9, #44]
	strb	r6, [r9, #48]
	add	r6, sp, #356
	adds	r3, r3, #8
	mov	r1, r6
	str	r3, [r9, #4]
	movs	r3, #16
	str	r3, [r9, #36]
	add	r3, sp, #400
	str	r3, [r9, #40]
.LEHB55:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE55:
	ldr	r3, [r9]
	movs	r2, #5
	ldr	r1, .L780+84
	mov	r0, r9
	ldr	r3, [r3, #-12]
.LPIC40:
	add	r1, pc
	add	r3, r3, r9
	str	r2, [r3, #8]
.LEHB56:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	ldr	r1, .L780+88
	movs	r4, #5
	ldr	r2, [r2, #-12]
.LPIC41:
	add	r1, pc
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	str	r4, [r3, #8]
	bic	r2, r2, #176
	orr	r2, r2, #32
	str	r2, [r3, #12]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	movs	r1, #46
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r4, [sp, #16]
	mov	r1, r6
	mov	r0, r4
	bl	_ZNKSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE3strEv(PLT)
.LEHE56:
	ldr	r2, [r4, #4]
	ldr	r1, [r4]
	ldr	r0, [sp, #20]
	str	r4, [sp, #16]
.LEHB57:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	mov	r4, r0
	mov	r1, r6
	mov	r0, r7
	bl	_ZNKSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE3strEv(PLT)
.LEHE57:
	ldr	r1, [r7, #4]
	mov	r0, r4
.LEHB58:
	bl	_ZNSo9_M_insertImEERSoT_(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE58:
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r4, [sp, #16]
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r1, .L780+92
	mov	r2, r4
	mov	r0, r7
.LPIC42:
	add	r1, pc
.LEHB59:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE59:
	ldr	r1, .L780+96
	movs	r3, #10
	str	r3, [sp]
	movs	r3, #0
	ldr	r0, [sp, #56]
.LPIC43:
	add	r1, pc
	ldr	r2, [r7]
.LEHB60:
	bl	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PjS9_(PLT)
.LEHE60:
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L619:
	ldr	r1, .L780+100
	mov	r0, r7
	ldr	r2, [sp, #16]
.LPIC44:
	add	r1, pc
.LEHB61:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_(PLT)
.LEHE61:
	ldr	r2, [r7, #4]
	cmp	r2, #4
	bls	.L773
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L594:
	ldr	r3, .L780+104
	movs	r4, #0
	ldr	r2, [sp, #36]
	ldr	r6, [r2, r3]
	b	.L595
.L596:
	ldr	r3, [r7]
	add	r4, r4, r3
.L595:
	mov	r1, r7
	mov	r0, r6
.LEHB62:
	bl	_ZNSirsERi(PLT)
	ldr	r3, [r0]
	ldr	r3, [r3, #-12]
	add	r0, r0, r3
	ldr	r3, [r0, #20]
	tst	r3, #5
	beq	.L596
	ldr	r1, .L780+108
	ldr	r7, [sp, #20]
.LPIC46:
	add	r1, pc
	mov	r0, r7
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r1, r4
	bl	_ZNSolsEi(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, [r6, #28]
	ubfx	r1, r1, #1, #1
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	vldr.64	d0, .L780
	mov	r0, r7
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	vldr.64	d7, .L780+8
	vmov.f64	d0, #1.0e+0
	vdiv.f64	d0, d0, d7
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	vldr.64	d0, .L780+16
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	bl	_ZNSo5flushEv(PLT)
	mov	r0, r7
	movs	r1, #10
	bl	_ZNSo3putEc(PLT)
	ldr	r1, .L780+112
	movs	r2, #4
.LPIC47:
	add	r1, pc
	bl	_ZNSo5writeEPKci(PLT)
.LEHE62:
	mov	r0, r9
	bl	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	ldr	r0, [sp, #12]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	mov	r0, r10
	bl	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv(PLT)
	ldr	r0, [sp, #8]
	bl	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED1Ev(PLT)
	ldr	r3, [sp, #40]
	ldr	r0, [r3, #8]
	bl	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0(PLT)
	ldr	r3, [sp, #32]
	ldr	r0, [r3, #8]
	bl	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0(PLT)
	movs	r0, #0
	addw	sp, sp, #1180
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L759:
	ldr	r0, [sp, #44]
	add	r2, r10, #1
	mov	r1, r7
	bl	memcpy(PLT)
	b	.L498
.L753:
	ldr	r0, [r5, #124]
	movs	r1, #32
.LEHB63:
	bl	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0(PLT)
	movs	r3, #1
	strb	r3, [r5, #117]
	b	.L482
.L752:
	ldr	r0, [r4, #124]
	movs	r1, #32
	bl	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0(PLT)
.LEHE63:
	movs	r3, #1
	strb	r3, [r4, #117]
	ldr	r3, [r5]
	ldr	r3, [r3, #-12]
	add	r3, r3, r5
	b	.L481
.L766:
	ldr	r4, [r6, #12]
	cmp	r4, #0
	beq	.L636
.L644:
	movs	r0, #1
	b	.L510
.L762:
	ldr	r3, [sp, #32]
	ldr	r3, [r3, #16]
	cmp	r3, r8
	beq	.L517
	mov	r0, r8
	bl	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base(PLT)
	mov	r4, r0
	ldrd	r1, r6, [r0, #16]
	cmp	r6, r10
	mov	r2, r6
	it	cs
	movcs	r2, r10
	cbz	r2, .L518
	ldr	r0, [sp, #24]
	bl	memcmp(PLT)
	mov	r3, r0
	cbnz	r0, .L519
.L518:
	sub	r3, r10, r6
.L519:
	cmp	r3, #0
	bge	.L520
	ldr	r3, [r8, #12]
	cbz	r3, .L517
	mov	r8, r4
	b	.L504
.L517:
	ldr	r4, [r8, #20]
	cmp	r4, r10
	mov	r2, r4
	it	cs
	movcs	r2, r10
	cbz	r2, .L521
	ldr	r1, [r8, #16]
	ldr	r0, [r9, #16]
	bl	memcmp(PLT)
	cbnz	r0, .L522
.L521:
	sub	r0, r10, r4
.L522:
	lsrs	r0, r0, #31
	b	.L510
.L768:
	sub	r3, r4, r10
	cmp	r3, #0
	bge	.L520
	ldr	r3, [sp, #8]
	cmp	r8, r3
	beq	.L644
	b	.L521
.L642:
	mov	r1, r3
	b	.L555
.L638:
	ldr	r9, [sp, #8]
	b	.L534
.L541:
	ldr	r4, [sp, #32]
	ldr	r0, [r4, #8]
	bl	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0(PLT)
	ldr	r3, [sp, #8]
	strd	r3, r3, [r4, #12]
	movs	r3, #0
	str	r3, [r4, #8]
	str	r3, [r4, #20]
	b	.L543
.L636:
	mov	r8, r6
	b	.L514
.L769:
	ldr	r0, .L780+116
.LPIC28:
	add	r0, pc
.LEHB64:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE64:
.L770:
	ldr	r1, .L780+120
	movs	r2, #5
	ldr	r0, .L780+124
.LPIC29:
	add	r1, pc
.LPIC30:
	add	r0, pc
.LEHB65:
	bl	_ZSt24__throw_out_of_range_fmtPKcz(PLT)
.LEHE65:
.L771:
	ldr	r0, .L780+128
.LPIC37:
	add	r0, pc
.LEHB66:
	bl	_ZSt24__throw_invalid_argumentPKc(PLT)
.L772:
	ldr	r0, .L780+132
.LPIC38:
	add	r0, pc
	bl	_ZSt20__throw_out_of_rangePKc(PLT)
.LEHE66:
.L754:
	ldr	r0, .L780+136
.LPIC14:
	add	r0, pc
.LEHB67:
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.LEHE67:
.L576:
.LEHB68:
	bl	_ZSt16__throw_bad_castv(PLT)
.LEHE68:
.L773:
	ldr	r0, .L780+140
	movs	r1, #4
.LPIC45:
	add	r0, pc
.LEHB69:
	bl	_ZSt24__throw_out_of_range_fmtPKcz(PLT)
.LEHE69:
.L682:
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L774
.L588:
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L612:
	ldr	r0, [sp, #16]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L592:
	mov	r0, r8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L625:
	mov	r0, r5
	bl	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
.L608:
	ldr	r0, [sp, #12]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L626:
	ldr	r0, [sp, #28]
	bl	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
.L606:
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L627:
	mov	r0, fp
	bl	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
.L570:
	mov	r0, r10
	bl	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv(PLT)
.L560:
	ldr	r0, [sp, #8]
	bl	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED1Ev(PLT)
.L628:
	ldr	r3, [sp, #40]
	ldr	r0, [r3, #8]
	bl	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0(PLT)
.L599:
	ldr	r3, [sp, #32]
	ldr	r0, [r3, #8]
	bl	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0(PLT)
.LEHB70:
	bl	__cxa_end_cleanup(PLT)
.LEHE70:
.L676:
	mov	r4, r0
	mov	r6, r1
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r4
	mov	r3, r6
.L622:
	cmp	r3, #2
	bne	.L615
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	ldr	r3, [r3, #8]
	blx	r3
	mov	r1, r0
	ldr	r0, [sp, #20]
.LEHB71:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE71:
	bl	__cxa_end_catch(PLT)
	b	.L594
.L774:
	str	r6, [r4]
	b	.L588
.L648:
.L750:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L599
.L645:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB72:
	bl	__cxa_end_cleanup(PLT)
.LEHE72:
.L646:
	b	.L750
.L647:
	b	.L599
.L671:
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L614:
	ldr	r0, [sp, #16]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L615:
	mov	r0, r9
	bl	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
	b	.L592
.L678:
	b	.L570
.L653:
.L604:
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L560
.L652:
	b	.L560
.L651:
.L751:
	mov	r0, fp
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L604
.L655:
	b	.L570
.L667:
	b	.L588
.L668:
	mov	r0, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L588
.L683:
.L591:
	ldr	r3, [sp, #24]
	mov	r0, r4
	adds	r3, r3, #8
	str	r3, [r9, #64]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	b	.L592
.L684:
	mov	r0, r6
	bl	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED1Ev(PLT)
	ldr	r3, [sp, #48]
	str	r3, [r9]
	ldr	r2, [sp, #52]
	ldr	r3, [r3, #-12]
	str	r2, [r9, r3]
	b	.L591
.L669:
	b	.L615
.L670:
	b	.L614
.L672:
	mov	r3, r1
.L617:
	cmp	r3, #1
	bne	.L615
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	ldr	r3, [r3, #8]
	blx	r3
	mov	r1, r0
	ldr	r0, [sp, #20]
.LEHB73:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE73:
	bl	__cxa_end_catch(PLT)
	b	.L619
.L656:
	b	.L627
.L658:
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L606
.L659:
	b	.L626
.L657:
	b	.L606
.L661:
	mov	r0, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L608
.L673:
	mov	r4, r0
	mov	r6, r1
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r4
	mov	r3, r6
	b	.L617
.L675:
	mov	r3, r1
	b	.L622
.L781:
	.align	3
.L780:
	.word	-1
	.word	2146435071
	.word	0
	.word	0
	.word	0
	.word	-2147483648
	.word	.LC19-(.LPIC24+4)
	.word	.LC20-(.LPIC25+4)
	.word	.LC21-(.LPIC26+4)
	.word	.LC22-(.LPIC27+4)
	.word	.LC26-(.LPIC31+4)
	.word	.LC27-(.LPIC32+4)
	.word	.LC28-(.LPIC33+4)
	.word	.LC29-(.LPIC34+4)
	.word	__isoc23_strtol(GOT)
	.word	.LC30-(.LPIC35+4)
	.word	.LC31-(.LPIC36+4)
	.word	vsnprintf(GOT)
	.word	.LC33-(.LPIC39+4)
	.word	_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(GOT)
	.word	_ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(GOT)
	.word	.LC34-(.LPIC40+4)
	.word	.LC35-(.LPIC41+4)
	.word	.LC16-(.LPIC42+4)
	.word	.LC30-(.LPIC43+4)
	.word	.LC28-(.LPIC44+4)
	.word	_ZSt3cin(GOT)
	.word	.LC37-(.LPIC46+4)
	.word	.LC38-(.LPIC47+4)
	.word	.LC23-(.LPIC28+4)
	.word	.LC24-(.LPIC29+4)
	.word	.LC25-(.LPIC30+4)
	.word	.LC32-(.LPIC37+4)
	.word	.LC32-(.LPIC38+4)
	.word	.LC8-(.LPIC14+4)
	.word	.LC36-(.LPIC45+4)
.L681:
.L747:
	ldr	r3, [r6, #-12]
	ldr	r2, [sp, #16]
	add	r3, r3, #1176
	str	r6, [sp, #968]
	add	r3, sp, r3
	str	r2, [r3, #-208]
	movs	r3, #0
	str	r3, [sp, #972]
.L568:
	ldr	r3, [sp, #24]
	mov	r0, r8
	adds	r3, r3, #8
	str	r3, [sp, #1040]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	b	.L570
.L680:
	ldr	r0, [sp, #44]
	bl	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEED1Ev(PLT)
	ldr	r3, [sp, #48]
	ldr	r2, [sp, #12]
	ldr	r3, [r3, #-12]
	add	r3, r3, #1176
	add	r3, sp, r3
	str	r2, [r3, #-208]
	ldr	r3, [sp, #52]
	str	r3, [sp, #976]
	ldr	r2, [sp, #56]
	ldr	r3, [r3, #-12]
	add	r3, r3, #1176
	add	r3, sp, r3
	str	r2, [r3, #-200]
	b	.L747
.L650:
	b	.L604
.L654:
	b	.L751
.L677:
.L748:
	bl	__cxa_end_catch(PLT)
	b	.L615
.L649:
	b	.L628
.L665:
.L749:
	mov	r0, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L592
.L666:
	b	.L612
.L663:
	b	.L592
.L664:
	b	.L749
.L660:
	b	.L608
.L679:
	b	.L568
.L662:
	b	.L625
.L674:
	b	.L748
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA5095:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT5095-.LLSDATTD5095
.LLSDATTD5095:
	.byte	0x1
	.uleb128 .LLSDACSE5095-.LLSDACSB5095
.LLSDACSB5095:
	.uleb128 .LEHB21-.LFB5095
	.uleb128 .LEHE21-.LEHB21
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB22-.LFB5095
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L645-.LFB5095
	.uleb128 0
	.uleb128 .LEHB23-.LFB5095
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L647-.LFB5095
	.uleb128 0
	.uleb128 .LEHB24-.LFB5095
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L648-.LFB5095
	.uleb128 0
	.uleb128 .LEHB25-.LFB5095
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L647-.LFB5095
	.uleb128 0
	.uleb128 .LEHB26-.LFB5095
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L649-.LFB5095
	.uleb128 0
	.uleb128 .LEHB27-.LFB5095
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L651-.LFB5095
	.uleb128 0
	.uleb128 .LEHB28-.LFB5095
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L650-.LFB5095
	.uleb128 0
	.uleb128 .LEHB29-.LFB5095
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L646-.LFB5095
	.uleb128 0
	.uleb128 .LEHB30-.LFB5095
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L647-.LFB5095
	.uleb128 0
	.uleb128 .LEHB31-.LFB5095
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L652-.LFB5095
	.uleb128 0
	.uleb128 .LEHB32-.LFB5095
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L653-.LFB5095
	.uleb128 0
	.uleb128 .LEHB33-.LFB5095
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L654-.LFB5095
	.uleb128 0
	.uleb128 .LEHB34-.LFB5095
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L678-.LFB5095
	.uleb128 0
	.uleb128 .LEHB35-.LFB5095
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L655-.LFB5095
	.uleb128 0
	.uleb128 .LEHB36-.LFB5095
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L679-.LFB5095
	.uleb128 0
	.uleb128 .LEHB37-.LFB5095
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L681-.LFB5095
	.uleb128 0
	.uleb128 .LEHB38-.LFB5095
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L680-.LFB5095
	.uleb128 0
	.uleb128 .LEHB39-.LFB5095
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L656-.LFB5095
	.uleb128 0
	.uleb128 .LEHB40-.LFB5095
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L657-.LFB5095
	.uleb128 0
	.uleb128 .LEHB41-.LFB5095
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L658-.LFB5095
	.uleb128 0
	.uleb128 .LEHB42-.LFB5095
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L659-.LFB5095
	.uleb128 0
	.uleb128 .LEHB43-.LFB5095
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L660-.LFB5095
	.uleb128 0
	.uleb128 .LEHB44-.LFB5095
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L661-.LFB5095
	.uleb128 0
	.uleb128 .LEHB45-.LFB5095
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L662-.LFB5095
	.uleb128 0
	.uleb128 .LEHB46-.LFB5095
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L663-.LFB5095
	.uleb128 0
	.uleb128 .LEHB47-.LFB5095
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L664-.LFB5095
	.uleb128 0
	.uleb128 .LEHB48-.LFB5095
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L663-.LFB5095
	.uleb128 0
	.uleb128 .LEHB49-.LFB5095
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L665-.LFB5095
	.uleb128 0
	.uleb128 .LEHB50-.LFB5095
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L663-.LFB5095
	.uleb128 0
	.uleb128 .LEHB51-.LFB5095
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L666-.LFB5095
	.uleb128 0
	.uleb128 .LEHB52-.LFB5095
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L667-.LFB5095
	.uleb128 0
	.uleb128 .LEHB53-.LFB5095
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L668-.LFB5095
	.uleb128 0
	.uleb128 .LEHB54-.LFB5095
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L683-.LFB5095
	.uleb128 0
	.uleb128 .LEHB55-.LFB5095
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L684-.LFB5095
	.uleb128 0
	.uleb128 .LEHB56-.LFB5095
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L669-.LFB5095
	.uleb128 0
	.uleb128 .LEHB57-.LFB5095
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L670-.LFB5095
	.uleb128 0
	.uleb128 .LEHB58-.LFB5095
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L671-.LFB5095
	.uleb128 0
	.uleb128 .LEHB59-.LFB5095
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L672-.LFB5095
	.uleb128 0x3
	.uleb128 .LEHB60-.LFB5095
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L673-.LFB5095
	.uleb128 0x3
	.uleb128 .LEHB61-.LFB5095
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L675-.LFB5095
	.uleb128 0x5
	.uleb128 .LEHB62-.LFB5095
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L669-.LFB5095
	.uleb128 0
	.uleb128 .LEHB63-.LFB5095
	.uleb128 .LEHE63-.LEHB63
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB64-.LFB5095
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L664-.LFB5095
	.uleb128 0
	.uleb128 .LEHB65-.LFB5095
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L663-.LFB5095
	.uleb128 0
	.uleb128 .LEHB66-.LFB5095
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L682-.LFB5095
	.uleb128 0
	.uleb128 .LEHB67-.LFB5095
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L647-.LFB5095
	.uleb128 0
	.uleb128 .LEHB68-.LFB5095
	.uleb128 .LEHE68-.LEHB68
	.uleb128 .L660-.LFB5095
	.uleb128 0
	.uleb128 .LEHB69-.LFB5095
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L676-.LFB5095
	.uleb128 0x5
	.uleb128 .LEHB70-.LFB5095
	.uleb128 .LEHE70-.LEHB70
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB71-.LFB5095
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L677-.LFB5095
	.uleb128 0
	.uleb128 .LEHB72-.LFB5095
	.uleb128 .LEHE72-.LEHB72
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB73-.LFB5095
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L674-.LFB5095
	.uleb128 0
.LLSDACSE5095:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.byte	0x2
	.byte	0x7b
	.align	2
	.word	_ZTISt12out_of_range(TARGET2)
	.word	_ZTISt16invalid_argument(TARGET2)
.LLSDATT5095:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"the\000"
	.align	2
.LC3:
	.ascii	"dog\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
.LC5:
	.word	5
	.word	1
	.word	3
	.word	1
.LC6:
	.word	3
	.word	1
	.word	2
	.data
	.align	2
	.set	.LANCHOR0,. + 0
.LC13:
	.word	.LC1
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
