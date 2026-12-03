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
	.file	"older_streams.cpp"
	.text
	.syntax unified
	.globl _ZSt21ios_base_library_initv
	.thumb
	.syntax unified
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4dropPv, %function
_ZL4dropPv:
	.fnstart
.LFB2536:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L3
.LPIC0:
	add	r2, pc
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	b	free(PLT)
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.cantunwind
	.fnend
	.size	_ZL4dropPv, .-_ZL4dropPv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4makej, %function
_ZL4makej:
	.fnstart
.LFB2535:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L6
.LPIC2:
	add	r2, pc
	ldr	r3, [r2, #4]
	adds	r3, r3, #1
	str	r3, [r2, #4]
	b	malloc(PLT)
.L7:
	.align	2
.L6:
	.word	.LANCHOR0-(.LPIC2+4)
	.cantunwind
	.fnend
	.size	_ZL4makej, .-_ZL4makej
	.section	.text._ZN11open_bufferD2Ev,"axG",%progbits,_ZN11open_bufferD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN11open_bufferD2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN11open_bufferD2Ev, %function
_ZN11open_bufferD2Ev:
	.fnstart
.LFB2571:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L10
	ldr	r2, .L10+4
.LPIC4:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt12strstreambufD2Ev(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L11:
	.align	2
.L10:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC4+4)
	.word	_ZTV11open_buffer(GOT)
	.cantunwind
	.fnend
	.size	_ZN11open_bufferD2Ev, .-_ZN11open_bufferD2Ev
	.weak	_ZN11open_bufferD1Ev
	.thumb_set _ZN11open_bufferD1Ev,_ZN11open_bufferD2Ev
	.section	.text._ZN11open_bufferD0Ev,"axG",%progbits,_ZN11open_bufferD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN11open_bufferD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN11open_bufferD0Ev, %function
_ZN11open_bufferD0Ev:
	.fnstart
.LFB2573:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L14
	ldr	r2, .L14+4
.LPIC5:
	add	r3, pc
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r0]
	bl	_ZNSt12strstreambufD2Ev(PLT)
	mov	r0, r4
	movs	r1, #44
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC5+4)
	.word	_ZTV11open_buffer(GOT)
	.cantunwind
	.fnend
	.size	_ZN11open_bufferD0Ev, .-_ZN11open_bufferD0Ev
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%s %d %d\000"
	.align	2
.LC1:
	.ascii	" %s\000"
	.align	2
.LC2:
	.ascii	" %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E, %function
_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E:
	.fnstart
.LFB2537:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	movs	r3, #0
	mov	r5, r0
	vpush.64	{d8}
	.vsave {d8}
	.pad #104
	sub	sp, sp, #104
	add	r4, sp, #40
	add	r2, sp, #104
	mov	r6, r1
	add	r0, sp, #16
	mov	r1, r4
	vmov.f32	s16, s0
	blx	r5
	ldr	r8, [sp, #16]
	mov	r1, r4
	add	r0, sp, #24
	mov	r2, r8
	movs	r3, #0
	str	r3, [sp, #12]	@ float
	movs	r3, #3
	str	r3, [sp]
	add	r3, sp, #12
	blx	r6
	movs	r7, #0
	strb	r7, [r8]
	mov	r2, r4
	vldr.32	s15, [sp, #12]
	add	r6, sp, #32
	ldr	r3, [sp, #28]
	movs	r0, #2
	ldr	r1, .L18
	vcmp.f32	s15, s16
	clz	r3, r3
.LPIC6:
	add	r1, pc
	lsrs	r3, r3, #5
	str	r3, [sp]
	vmrs	APSR_nzcv, FPSCR
	ite	eq
	moveq	r3, #1
	movne	r3, r7
	bl	__printf_chk(PLT)
	vmov.f32	s0, s16
	add	r2, sp, #104
	mov	r1, r4
	mov	r0, r6
	movs	r3, #1
	blx	r5
	ldr	r3, [sp, #32]
	ldr	r1, .L18+4
	mov	r2, r4
	movs	r0, #2
	strb	r7, [r3]
.LPIC7:
	add	r1, pc
	bl	__printf_chk(PLT)
	vmov.f32	s0, s16
	mov	r0, r6
	add	r2, sp, #104
	mov	r1, r4
	movs	r3, #4
	blx	r5
	ldr	r3, [sp, #32]
	ldr	r1, .L18+8
	mov	r2, r4
	movs	r0, #2
.LPIC8:
	add	r1, pc
	strb	r7, [r3]
	bl	__printf_chk(PLT)
	add	sp, sp, #104
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	.align	2
.L18:
	.word	.LC0-(.LPIC6+4)
	.word	.LC1-(.LPIC7+4)
	.word	.LC2-(.LPIC8+4)
	.fnend
	.size	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E, .-_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"%s: %d %d %a\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_, %function
_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_:
	.fnstart
.LFB2540:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	.pad #32
	sub	sp, sp, #32
	mov	r6, r2
	movs	r3, #0
	movt	r3, 16936
	str	r3, [sp, #20]	@ float
	bl	strlen(PLT)
	add	r3, sp, #20
	adds	r2, r4, r0
	mov	r1, r4
	add	r0, sp, #24
	str	r6, [sp]
	blx	r5
	vldr.32	s14, [sp, #20]
	ldrd	r3, r5, [sp, #24]
	mov	r2, r4
	vcvt.f64.f32	d7, s14
	ldr	r1, .L22
	subs	r3, r3, r4
	str	r5, [sp]
.LPIC9:
	add	r1, pc
	movs	r0, #2
	vstr.64	d7, [sp, #8]
	bl	__printf_chk(PLT)
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L23:
	.align	2
.L22:
	.word	.LC3-(.LPIC9+4)
	.fnend
	.size	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_, .-_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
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
.LFB1559:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	mov	r3, r0
	ldr	r0, [r2], #8
	cmp	r0, r2
	beq	.L24
	ldr	r1, [r3, #8]
	adds	r1, r1, #1
	b	_ZdlPvj(PLT)
.L24:
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcjRKS3_.str1.4,"aMS",%progbits,1
	.align	2
.LC4:
	.ascii	"basic_string: construction from null is not valid\000"
	.align	2
.LC5:
	.ascii	"basic_string::_M_create\000"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcjRKS3_,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC5EPKcjRKS3_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcjRKS3_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcjRKS3_, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcjRKS3_:
	.fnstart
.LFB2795:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r6, r1
	clz	r1, r1
	cmp	r2, #0
	add	r3, r0, #8
	lsr	r1, r1, #5
	str	r3, [r0]
	it	eq
	moveq	r1, #0
	cbnz	r1, .L39
	mov	r5, r0
	mov	r4, r2
	cmp	r2, #15
	bhi	.L40
	cmp	r2, #1
	bne	.L32
	ldrb	r2, [r6]	@ zero_extendqisi2
	strb	r2, [r0, #8]
.L33:
	movs	r2, #0
	str	r4, [r5, #4]
	strb	r2, [r3, r4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L32:
	cmp	r2, #0
	beq	.L33
	mov	r0, r3
	mov	r2, r4
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r3, [r5]
.L43:
	movs	r2, #0
	str	r4, [r5, #4]
	strb	r2, [r3, r4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L40:
	cmp	r2, #0
	blt	.L41
	adds	r0, r2, #1
	bmi	.L42
	bl	_Znwj(PLT)
	mov	r3, r0
	str	r0, [r5]
	mov	r2, r4
	mov	r0, r3
	mov	r1, r6
	str	r4, [r5, #8]
	bl	memcpy(PLT)
	ldr	r3, [r5]
	b	.L43
.L42:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L39:
	ldr	r0, .L44
.LPIC10:
	add	r0, pc
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L41:
	ldr	r0, .L44+4
.LPIC11:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L45:
	.align	2
.L44:
	.word	.LC4-(.LPIC10+4)
	.word	.LC5-(.LPIC11+4)
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcjRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcjRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EPKcjRKS3_
	.thumb_set _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EPKcjRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcjRKS3_
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"numbers \000"
	.align	2
.LC7:
	.ascii	" and enough text to grow the buffer twice\000"
	.align	2
.LC8:
	.ascii	" | \000"
	.align	2
.LC9:
	.ascii	"\012\000"
	.align	2
.LC10:
	.ascii	"0123456789abcdef\000"
	.align	2
.LC11:
	.ascii	"cd\000"
	.align	2
.LC12:
	.ascii	"12 0x1f word rest\000"
	.align	2
.LC13:
	.ascii	" \000"
	.align	2
.LC14:
	.ascii	"abcdef\000"
	.align	2
.LC15:
	.ascii	"one two \000"
	.align	2
.LC16:
	.ascii	"TWO\000"
	.align	2
.LC17:
	.ascii	"read\000"
	.align	2
.LC18:
	.ascii	"65519.99\000"
	.align	2
.LC19:
	.ascii	"65520\000"
	.align	2
.LC20:
	.ascii	"1.00048828125\000"
	.align	2
.LC21:
	.ascii	"1.000488281250000000000000000000000001\000"
	.align	2
.LC22:
	.ascii	"1.001p3\000"
	.align	2
.LC23:
	.ascii	"1.0020000000000000001p3\000"
	.align	2
.LC24:
	.ascii	"1e-9\000"
	.align	2
.LC25:
	.ascii	"3.4e38\000"
	.align	2
.LC26:
	.ascii	"1.00390625\000"
	.align	2
.LC27:
	.ascii	"1.0039062500000000000000000000000001\000"
	.align	2
.LC28:
	.ascii	"-inf\000"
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
.LFB2541:
	@ args = 0, pretend = 0, frame = 1432
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r9, .L78+28
	.pad #1444
	subw	sp, sp, #1444
	add	r3, sp, #320
.LPIC14:
	add	r9, pc
	mov	r0, r3
	mov	r5, r3
	str	r3, [sp, #20]
.LEHB0:
	bl	_ZNSt10ostrstreamC1Ev(PLT)
.LEHE0:
	ldr	r1, .L78+32
	mov	r0, r5
.LPIC12:
	add	r1, pc
.LEHB1:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	movs	r1, #42
	bl	_ZNSolsEi(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	vmov.f64	d0, #2.5e+0
	bl	_ZNSo9_M_insertIdEERSoT_(PLT)
	ldr	r1, .L78+36
.LPIC13:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	movs	r1, #0
	bl	_ZNSo3putEc(PLT)
	mov	r0, r5
	bl	_ZNSt10ostrstream3strEv(PLT)
	ldr	r3, .L78+40
	mov	r1, r0
	ldr	r8, [r9, r3]
	mov	r0, r8
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, .L78+44
.LPIC15:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r4, r0
	mov	r0, r5
	bl	_ZNKSt10ostrstream6pcountEv(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L78+48
.LPIC16:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r0, r5
	movs	r1, #0
	add	r6, sp, #504
	add	r5, sp, #52
	bl	_ZNSt10ostrstream6freezeEb(PLT)
	movs	r3, #16
	movs	r2, #12
	mov	r1, r5
	mov	r0, r6
	str	r6, [sp, #36]
	bl	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode(PLT)
.LEHE1:
	ldr	r1, .L78+52
	mov	r0, r6
.LPIC17:
	add	r1, pc
.LEHB2:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, [r6, #68]
	mov	r0, r8
	clz	r1, r1
	lsrs	r1, r1, #5
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, [r6, #68]
	and	r1, r1, #1
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	mov	r4, r0
	mov	r0, r6
	bl	_ZNKSt10ostrstream6pcountEv(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	mov	r4, r0
	add	r7, sp, #1248
	mov	r0, r6
	bl	_ZNKSt10ostrstream6pcountEv(PLT)
	addw	r3, sp, #1060
	mov	r2, r0
	mov	r1, r5
	mov	r0, r7
	mov	r10, r3
	str	r3, [sp, #28]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EPKcjRKS3_(PLT)
.LEHE2:
	ldr	r2, [sp, #1252]
	mov	r0, r4
	ldr	r1, [sp, #1248]
.LEHB3:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r1, .L78+56
.LPIC18:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE3:
	mov	r0, r7
	add	r4, sp, #64
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r2, sp, #688
	mov	r0, r2
	str	r2, [sp, #24]
	movs	r3, #1
	movs	r2, #14
	mov	r1, r4
	movs	r6, #0
	movw	r5, #25185
	mov	fp, r0
	strd	r6, r6, [sp, #68]
	str	r6, [sp, #76]
	str	r5, [r4]
.LEHB4:
	bl	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode(PLT)
.LEHE4:
	ldr	r1, .L78+60
	mov	r0, fp
.LPIC19:
	add	r1, pc
.LEHB5:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r1, r6
	bl	_ZNSo3putEc(PLT)
	mov	r1, r4
	mov	r0, r8
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r4, r0
	mov	r0, fp
	bl	_ZNKSt10ostrstream6pcountEv(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L78+64
.LPIC20:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, .L78+68
	add	fp, sp, #872
	mov	r0, fp
.LPIC21:
	add	r1, pc
	bl	_ZNSt10istrstreamC1EPKc(PLT)
.LEHE5:
	add	r6, sp, #80
	add	r5, sp, #44
	mov	r1, r5
	mov	r0, fp
	movs	r3, #0
	str	r3, [r6, #4]
	strb	r3, [r6, #8]
	add	r3, sp, #88
	str	r3, [r6]
.LEHB6:
	bl	_ZNSirsERi(PLT)
	ldr	r2, [r0]
	mov	r3, r0
	add	r4, sp, #48
	mov	r1, r4
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r2, [r3, #12]
	bic	r2, r2, #74
	orr	r2, r2, #8
	str	r2, [r3, #12]
	bl	_ZNSirsERi(PLT)
	mov	r1, r6
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	ldr	r1, [r5]
	mov	r0, r8
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L78+72
.LPIC22:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, [r4]
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L78+76
.LPIC23:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldrd	r1, r2, [r6]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	mov	r4, r0
	mov	r1, fp
	mov	r0, r7
	bl	_ZNSi5tellgEv(PLT)
	ldrd	r2, [r7]
	mov	r0, r4
	bl	_ZNSo9_M_insertIxEERSoT_(PLT)
	add	r4, sp, #1256
	movs	r3, #0
	movs	r2, #3
	str	r3, [sp, #1256]
	str	r3, [sp, #1260]
	movs	r3, #0
	strd	r2, [r7]
	ldm	r4, {r0, r1}
	stm	sp, {r0, r1}
	mov	r0, fp
	ldm	r7, {r2, r3}
	bl	_ZNSi5seekgESt4fposI11__mbstate_tE(PLT)
	mov	r1, r6
	mov	r0, fp
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	movs	r3, #2
	mov	r0, fp
	str	r3, [sp]
	mvn	r2, #3
	mov	r3, #-1
	bl	_ZNSi5seekgExSt12_Ios_Seekdir(PLT)
.LEHE6:
	add	r2, sp, #104
	mov	r0, fp
	mov	r1, r2
	movs	r3, #0
	str	r2, [sp, #12]
	str	r3, [sp, #108]
	strb	r3, [sp, #112]
	add	r3, sp, #112
	str	r3, [sp, #104]
.LEHB7:
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	ldrd	r1, r2, [r6]
	mov	r0, r8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r1, [sp, #12]
	ldr	r2, [r1, #4]
	ldr	r1, [r1]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r1, [fp, #72]
	ubfx	r1, r1, #1, #1
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	ldr	r1, .L78+80
.LPIC24:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r1, .L78+84
	movs	r2, #3
	mov	r0, r10
.LPIC25:
	add	r1, pc
	bl	_ZNSt10istrstreamC1EPKci(PLT)
.LEHE7:
	mov	r1, r6
	mov	r0, r10
.LEHB8:
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	ldrd	r1, r2, [r6]
	mov	r0, r8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r1, .L78+88
.LPIC26:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r0, r7
	bl	_ZNSt9strstreamC1Ev(PLT)
.LEHE8:
	ldr	r1, .L78+92
	mov	r0, r4
.LPIC27:
	add	r1, pc
.LEHB9:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	movs	r1, #3
	bl	_ZNSolsEi(PLT)
	mov	r1, r6
	mov	r0, r7
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	ldrd	r1, r2, [r6]
	mov	r0, r8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	mov	r10, r0
	mov	r0, r7
	bl	_ZNKSt9strstream6pcountEv(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	_ZNSolsEi(PLT)
	mov	r1, r6
	mov	r0, r7
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	mov	r1, r5
	bl	_ZNSirsERi(PLT)
	ldrd	r1, r2, [r6]
	mov	r0, r8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	ldr	r1, [r5]
	bl	_ZNSolsEi(PLT)
	ldr	r1, [sp, #1324]
	ubfx	r1, r1, #1, #1
	bl	_ZNSo9_M_insertIbEERSoT_(PLT)
	movs	r1, #0
	add	r0, sp, #1304
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate(PLT)
	add	r5, sp, #176
	add	r10, sp, #184
	movs	r3, #0
	movs	r2, #4
	strd	r3, r3, [r5, #8]
	movs	r3, #0
	strd	r2, [r5]
	ldm	r10, {r0, r1}
	stm	sp, {r0, r1}
	mov	r0, r4
	ldm	r5, {r2, r3}
	bl	_ZNSo5seekpESt4fposI11__mbstate_tE(PLT)
	ldr	r1, .L78+96
	mov	r0, r4
.LPIC28:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	movs	r3, #0
	strd	r3, r3, [r5, #8]
	movs	r2, #0
	movs	r3, #0
	ldm	r10, {r0, r1}
	stm	sp, {r0, r1}
	strd	r2, [r5]
	mov	r0, r7
	ldm	r5, {r2, r3}
	bl	_ZNSi5seekgESt4fposI11__mbstate_tE(PLT)
	mov	r1, r6
	mov	r0, r7
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	mov	r1, r6
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(PLT)
	ldrd	r1, r2, [r6]
	mov	r0, r8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	add	r10, sp, #128
	str	r0, [sp, #16]
	mov	r1, r7
	mov	r0, r10
	bl	_ZNSi5tellgEv(PLT)
	ldr	r0, [sp, #16]
	ldrd	r2, [r10]
	bl	_ZNSo9_M_insertIxEERSoT_(PLT)
	str	r0, [sp, #16]
	mov	r1, r4
	mov	r0, r5
	bl	_ZNSo5tellpEv(PLT)
	ldr	r0, [sp, #16]
	ldrd	r2, [r5]
	bl	_ZNSo9_M_insertIxEERSoT_(PLT)
	ldr	r1, .L78+100
.LPIC29:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r0, r4
	movs	r1, #0
	bl	_ZNSo3putEc(PLT)
	ldr	r2, .L78+104
	mov	r0, r10
	ldr	r1, .L78+108
.LPIC30:
	add	r2, pc
.LPIC31:
	add	r1, pc
	bl	_ZNSt12strstreambufC1EPFPvjEPFvS0_E(PLT)
.LEHE9:
	add	r3, sp, #180
	str	r3, [sp, #16]
	mov	r0, r3
	mov	r4, r3
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r2, .L78+112
	movs	r3, #0
	str	r3, [r5, #116]
	strh	r3, [r5, #120]	@ movhi
	mov	r1, r10
	strd	r3, r3, [r5, #124]
	mov	r0, r4
	strd	r3, r3, [r5, #132]
	ldr	r2, [r9, r2]
	str	r2, [sp, #32]
	add	r3, r2, #12
	str	r3, [r5]
	add	r3, r2, #32
	str	r3, [r5, #4]
.LEHB10:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE10:
	movs	r4, #0
.L47:
	mov	r1, r4
	mov	r0, r5
.LEHB11:
	bl	_ZNSolsEi(PLT)
	adds	r4, r4, #1
	cmp	r4, #30
	bne	.L47
	mov	r0, r10
	bl	_ZNKSt12strstreambuf6pcountEv(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L78+116
.LPIC32:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r3, .L78+120
.LPIC33:
	add	r3, pc
	ldr	r1, [r3, #4]
	bl	_ZNSolsEi(PLT)
	ldr	r3, .L78+124
.LPIC34:
	add	r3, pc
	ldr	r1, [r3]
	bl	_ZNSolsEi(PLT)
.LEHE11:
	ldr	r3, [sp, #32]
	ldr	r0, [sp, #16]
	adds	r3, r3, #12
	str	r3, [r5]
	ldr	r3, .L78+128
	ldr	r3, [r9, r3]
	adds	r3, r3, #8
	str	r3, [r5, #4]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	mov	r0, r10
	bl	_ZNSt12strstreambufD1Ev(PLT)
	ldr	r1, .L78+132
	mov	r0, r8
.LPIC35:
	add	r1, pc
.LEHB12:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r3, .L78+136
.LPIC36:
	add	r3, pc
	ldr	r1, [r3, #4]
	bl	_ZNSolsEi(PLT)
	ldr	r3, .L78+140
.LPIC37:
	add	r3, pc
	ldr	r1, [r3]
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L78+144
.LPIC38:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE12:
	ldr	r1, .L78+148
	movs	r2, #0
	mov	r0, r5
.LPIC39:
	add	r1, pc
	bl	_ZNSt12strstreambufC2EPKci(PLT)
	ldr	r3, .L78+152
	mov	r0, r5
	ldr	r10, [r9, r3]
	add	r3, r10, #8
	str	r3, [r5]
.LEHB13:
	bl	_ZNSt15basic_streambufIcSt11char_traitsIcEE6sbumpcEv(PLT)
	mov	r1, r0
	mov	r0, r8
	uxtb	r1, r1
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mov	r4, r0
	mov	r0, r5
	bl	_ZNSt15basic_streambufIcSt11char_traitsIcEE6sbumpcEv(PLT)
	mov	r1, r0
	mov	r0, r4
	uxtb	r1, r1
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mov	r4, r0
	movs	r1, #120
	mov	r0, r5
	bl	_ZNSt15basic_streambufIcSt11char_traitsIcEE9sputbackcEc(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	mov	r4, r0
	movs	r1, #101
	mov	r0, r5
	bl	_ZNSt15basic_streambufIcSt11char_traitsIcEE9sputbackcEc(PLT)
	mov	r1, r0
	mov	r0, r4
	uxtb	r1, r1
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	mov	r4, r0
	movs	r1, #122
	mov	r0, r5
	bl	_ZNSt15basic_streambufIcSt11char_traitsIcEE5sputcEc(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	mov	r4, r0
	mov	r0, r5
	bl	_ZNSt15basic_streambufIcSt11char_traitsIcEE8in_availEv(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSolsEi(PLT)
	ldr	r1, .L78+156
.LPIC40:
	add	r1, pc
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	ldr	r3, .L78+160
	vldr.32	s0, .L78
	ldr	r4, [r9, r3]
	ldr	r3, .L78+164
	mov	r1, r4
	ldr	r8, [r9, r3]
	mov	r0, r8
	bl	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E(PLT)
	mov	r1, r4
	mov	r0, r8
	vldr.32	s0, .L78+4
	bl	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E(PLT)
	mov	r1, r4
	mov	r0, r8
	vldr.32	s0, .L78+8
	bl	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E(PLT)
	mov	r1, r4
	mov	r0, r8
	vldr.32	s0, .L78+12
	bl	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E(PLT)
	ldr	r3, .L78+168
	vldr.32	s0, .L78+16
	ldr	r8, [r9, r3]
	ldr	r3, .L78+172
	mov	r1, r8
	ldr	r9, [r9, r3]
	mov	r0, r9
	bl	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E(PLT)
	mov	r1, r8
	mov	r0, r9
	vldr.32	s0, .L78+20
	bl	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E(PLT)
	mov	r1, r8
	mov	r0, r9
	vldr.32	s0, .L78+24
	bl	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E(PLT)
	ldr	r0, .L78+176
	movs	r2, #3
	mov	r1, r4
.LPIC41:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+180
	movs	r2, #3
	mov	r1, r4
.LPIC42:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+184
	movs	r2, #3
	mov	r1, r4
.LPIC43:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+188
	movs	r2, #3
	mov	r1, r4
.LPIC44:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+192
	movs	r2, #4
	mov	r1, r4
.LPIC45:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+196
	movs	r2, #4
	mov	r1, r4
.LPIC46:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+200
	mov	r1, r4
	movs	r2, #3
.LPIC47:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+204
	movs	r2, #3
	mov	r1, r8
.LPIC48:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+208
	movs	r2, #3
	mov	r1, r8
.LPIC49:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+212
	movs	r2, #3
	mov	r1, r8
.LPIC50:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
	ldr	r0, .L78+216
	mov	r1, r8
	movs	r2, #3
.LPIC51:
	add	r0, pc
	bl	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_(PLT)
.LEHE13:
	add	r3, r10, #8
	mov	r0, r5
	str	r3, [r5]
	bl	_ZNSt12strstreambufD2Ev(PLT)
	mov	r0, r7
	bl	_ZNSt9strstreamD1Ev(PLT)
	ldr	r0, [sp, #28]
	bl	_ZNSt10istrstreamD1Ev(PLT)
	ldr	r0, [sp, #12]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt10istrstreamD1Ev(PLT)
	ldr	r0, [sp, #24]
	bl	_ZNSt10ostrstreamD1Ev(PLT)
	ldr	r0, [sp, #36]
	bl	_ZNSt10ostrstreamD1Ev(PLT)
	ldr	r0, [sp, #20]
	bl	_ZNSt10ostrstreamD1Ev(PLT)
	movs	r0, #0
	addw	sp, sp, #1444
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L61:
	b	.L59
.L70:
	add	r3, r10, #8
	mov	r0, r5
	str	r3, [r5]
	bl	_ZNSt12strstreambufD2Ev(PLT)
.L53:
	mov	r0, r7
	bl	_ZNSt9strstreamD1Ev(PLT)
.L55:
	ldr	r0, [sp, #28]
	bl	_ZNSt10istrstreamD1Ev(PLT)
.L56:
	ldr	r0, [sp, #12]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L57:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, fp
	bl	_ZNSt10istrstreamD1Ev(PLT)
.L58:
	ldr	r0, [sp, #24]
	bl	_ZNSt10ostrstreamD1Ev(PLT)
.L51:
	ldr	r0, [sp, #36]
	bl	_ZNSt10ostrstreamD1Ev(PLT)
.L59:
	ldr	r0, [sp, #20]
	bl	_ZNSt10ostrstreamD1Ev(PLT)
.LEHB14:
	bl	__cxa_end_cleanup(PLT)
.LEHE14:
.L69:
	ldr	r3, [sp, #32]
	adds	r3, r3, #12
	str	r3, [r5]
.L77:
	ldr	r3, .L78+128
	ldr	r0, [sp, #16]
	ldr	r3, [r9, r3]
	adds	r3, r3, #8
	str	r3, [r5, #4]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	mov	r0, r10
	bl	_ZNSt12strstreambufD1Ev(PLT)
	b	.L53
.L71:
	b	.L77
.L65:
	b	.L57
.L64:
	b	.L58
.L63:
	mov	r0, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L51
.L62:
	b	.L51
.L67:
	b	.L55
.L66:
	b	.L56
.L68:
	b	.L53
.L79:
	.align	2
.L78:
	.word	1036828672
	.word	1199562752
	.word	864026624
	.word	-1068957696
	.word	1036845056
	.word	-241762304
	.word	65536
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC14+4)
	.word	.LC6-(.LPIC12+4)
	.word	.LC7-(.LPIC13+4)
	.word	_ZSt4cout(GOT)
	.word	.LC8-(.LPIC15+4)
	.word	.LC9-(.LPIC16+4)
	.word	.LC10-(.LPIC17+4)
	.word	.LC9-(.LPIC18+4)
	.word	.LC11-(.LPIC19+4)
	.word	.LC9-(.LPIC20+4)
	.word	.LC12-(.LPIC21+4)
	.word	.LC13-(.LPIC22+4)
	.word	.LC13-(.LPIC23+4)
	.word	.LC9-(.LPIC24+4)
	.word	.LC14-(.LPIC25+4)
	.word	.LC9-(.LPIC26+4)
	.word	.LC15-(.LPIC27+4)
	.word	.LC16-(.LPIC28+4)
	.word	.LC9-(.LPIC29+4)
	.word	_ZL4dropPv-(.LPIC30+4)
	.word	_ZL4makej-(.LPIC31+4)
	.word	_ZTVSo(GOT)
	.word	.LC13-(.LPIC32+4)
	.word	.LANCHOR0-(.LPIC33+4)
	.word	.LANCHOR0-(.LPIC34+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	.LC13-(.LPIC35+4)
	.word	.LANCHOR0-(.LPIC36+4)
	.word	.LANCHOR0-(.LPIC37+4)
	.word	.LC9-(.LPIC38+4)
	.word	.LC17-(.LPIC39+4)
	.word	_ZTV11open_buffer(GOT)
	.word	.LC9-(.LPIC40+4)
	.word	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format(GOT)
	.word	_ZSt20__to_chars_float16_tPcS_fSt12chars_format(GOT)
	.word	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format(GOT)
	.word	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format(GOT)
	.word	.LC18-(.LPIC41+4)
	.word	.LC19-(.LPIC42+4)
	.word	.LC20-(.LPIC43+4)
	.word	.LC21-(.LPIC44+4)
	.word	.LC22-(.LPIC45+4)
	.word	.LC23-(.LPIC46+4)
	.word	.LC24-(.LPIC47+4)
	.word	.LC25-(.LPIC48+4)
	.word	.LC26-(.LPIC49+4)
	.word	.LC27-(.LPIC50+4)
	.word	.LC28-(.LPIC51+4)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA2541:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2541-.LLSDACSB2541
.LLSDACSB2541:
	.uleb128 .LEHB0-.LFB2541
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB2541
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L61-.LFB2541
	.uleb128 0
	.uleb128 .LEHB2-.LFB2541
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L62-.LFB2541
	.uleb128 0
	.uleb128 .LEHB3-.LFB2541
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L63-.LFB2541
	.uleb128 0
	.uleb128 .LEHB4-.LFB2541
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L62-.LFB2541
	.uleb128 0
	.uleb128 .LEHB5-.LFB2541
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L64-.LFB2541
	.uleb128 0
	.uleb128 .LEHB6-.LFB2541
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L65-.LFB2541
	.uleb128 0
	.uleb128 .LEHB7-.LFB2541
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L66-.LFB2541
	.uleb128 0
	.uleb128 .LEHB8-.LFB2541
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L67-.LFB2541
	.uleb128 0
	.uleb128 .LEHB9-.LFB2541
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L68-.LFB2541
	.uleb128 0
	.uleb128 .LEHB10-.LFB2541
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L71-.LFB2541
	.uleb128 0
	.uleb128 .LEHB11-.LFB2541
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L69-.LFB2541
	.uleb128 0
	.uleb128 .LEHB12-.LFB2541
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L68-.LFB2541
	.uleb128 0
	.uleb128 .LEHB13-.LFB2541
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L70-.LFB2541
	.uleb128 0
	.uleb128 .LEHB14-.LFB2541
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
.LLSDACSE2541:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.weak	_ZTS11open_buffer
	.section	.rodata._ZTS11open_buffer,"aG",%progbits,_ZTS11open_buffer,comdat
	.align	2
	.type	_ZTS11open_buffer, %object
	.size	_ZTS11open_buffer, 14
_ZTS11open_buffer:
	.ascii	"11open_buffer\000"
	.weak	_ZTI11open_buffer
	.section	.data.rel.ro._ZTI11open_buffer,"awG",%progbits,_ZTI11open_buffer,comdat
	.align	2
	.type	_ZTI11open_buffer, %object
	.size	_ZTI11open_buffer, 12
_ZTI11open_buffer:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS11open_buffer
	.word	_ZTISt12strstreambuf
	.weak	_ZTV11open_buffer
	.section	.data.rel.ro._ZTV11open_buffer,"awG",%progbits,_ZTV11open_buffer,comdat
	.align	2
	.type	_ZTV11open_buffer, %object
	.size	_ZTV11open_buffer, 64
_ZTV11open_buffer:
	.word	0
	.word	_ZTI11open_buffer
	.word	_ZN11open_bufferD1Ev
	.word	_ZN11open_bufferD0Ev
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE5imbueERKSt6locale
	.word	_ZNSt12strstreambuf6setbufEPci
	.word	_ZNSt12strstreambuf7seekoffExSt12_Ios_SeekdirSt13_Ios_Openmode
	.word	_ZNSt12strstreambuf7seekposESt4fposI11__mbstate_tESt13_Ios_Openmode
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE4syncEv
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE9showmanycEv
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsgetnEPci
	.word	_ZNSt12strstreambuf9underflowEv
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE5uflowEv
	.word	_ZNSt12strstreambuf9pbackfailEi
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsputnEPKci
	.word	_ZNSt12strstreambuf8overflowEi
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZL7dropped, %object
	.size	_ZL7dropped, 4
_ZL7dropped:
	.space	4
	.type	_ZL4made, %object
	.size	_ZL4made, 4
_ZL4made:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
