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
	.file	"processes.cpp"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%s: exit %d\012\000"
	.align	2
.LC1:
	.ascii	"%s: signal %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4tellPKci, %function
_ZL4tellPKci:
	.fnstart
.LFB1846:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r2, r0
	ldr	r4, .L6
	ands	r3, r1, #127
.LPIC2:
	add	r4, pc
	bne	.L2
	mov	ip, r1
	ldr	r1, .L6+4
	movs	r0, #2
.LPIC0:
	add	r1, pc
	ubfx	r3, ip, #8, #8
	bl	__printf_chk(PLT)
.L3:
	ldr	r3, .L6+8
	ldr	r3, [r4, r3]
	pop	{r4, lr}
	ldr	r0, [r3]
	b	fflush(PLT)
.L2:
	ldr	r1, .L6+12
	movs	r0, #2
.LPIC1:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L3
.L7:
	.align	2
.L6:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	.LC0-(.LPIC0+4)
	.word	stdout(GOT)
	.word	.LC1-(.LPIC1+4)
	.fnend
	.size	_ZL4tellPKci, .-_ZL4tellPKci
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"%ld %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6failedli, %function
_ZL6failedli:
	.fnstart
.LFB1847:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	bl	__errno_location(PLT)
	mov	r3, r0
	ldr	r1, .L10
	mov	r2, r5
	movs	r0, #2
	ldr	r3, [r3]
.LPIC3:
	add	r1, pc
	subs	r3, r3, r4
	clz	r3, r3
	pop	{r4, r5, r6, lr}
	lsrs	r3, r3, #5
	b	__printf_chk(PLT)
.L11:
	.align	2
.L10:
	.word	.LC2-(.LPIC3+4)
	.cantunwind
	.fnend
	.size	_ZL6failedli, .-_ZL6failedli
	.section	.rodata._ZNSt7__cxx119to_stringEj.str1.4,"aMS",%progbits,1
	.align	2
.LC3:
	.ascii	"000102030405060708091011121314151617181920212223242"
	.ascii	"526272829303132333435363738394041424344454647484950"
	.ascii	"515253545556575859606162636465666768697071727374757"
	.ascii	"67778798081828384858687888990919293949596979899\000"
	.section	.text._ZNSt7__cxx119to_stringEj,"axG",%progbits,_ZNSt7__cxx119to_stringEj,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt7__cxx119to_stringEj
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt7__cxx119to_stringEj, %function
_ZNSt7__cxx119to_stringEj:
	.fnstart
.LFB1192:
	@ args = 0, pretend = 0, frame = 208
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	cmp	r1, #9
	mov	r4, r1
	.pad #208
	sub	sp, sp, #208
	mov	r6, r0
	bls	.L13
	cmp	r1, #99
	bls	.L28
	cmp	r1, #1000
	bcc	.L29
	movw	r3, #9999
	cmp	r1, r3
	bls	.L39
	movw	r3, #34463
	movt	r3, 1
	cmp	r1, r3
	bls	.L40
	movw	r3, #16959
	movt	r3, 15
	cmp	r4, r3
	bls	.L41
	movw	r3, #38528
	movt	r3, 152
	cmp	r4, r3
	it	cc
	movcc	r1, #7
	bcc	.L22
	movw	r3, #57599
	movt	r3, 1525
	cmp	r4, r3
	bls	.L31
	movw	r3, #51711
	movt	r3, 15258
	movs	r1, #9
	cmp	r4, r3
	bls	.L22
.L23:
	adds	r1, r1, #1
.L14:
	add	r3, r6, #8
	movs	r2, #0
	mov	r0, r6
	str	r3, [r6]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r1, .L42
	add	r7, sp, #4
	movs	r2, #201
.LPIC4:
	add	r1, pc
	mov	r0, r7
	ldr	r8, [r6]
	ldr	r5, [r6, #4]
	bl	memcpy(PLT)
	cmp	r4, #99
	bhi	.L19
.L20:
	add	r3, sp, #208
	mov	r0, r6
	add	r4, r3, r4, lsl #1
	ldrb	r3, [r4, #-203]	@ zero_extendqisi2
	ldrb	r4, [r4, #-204]	@ zero_extendqisi2
	strb	r3, [r8, #1]
	strb	r4, [r8]
	add	sp, sp, #208
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L31:
	movs	r1, #8
.L22:
	add	r3, r6, #8
	movs	r2, #0
	mov	r0, r6
	str	r3, [r6]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r1, .L42+4
	add	r7, sp, #4
	movs	r2, #201
.LPIC5:
	add	r1, pc
	mov	r0, r7
	ldr	r8, [r6]
	ldr	r5, [r6, #4]
	bl	memcpy(PLT)
.L19:
	subs	r2, r5, #2
	mov	lr, #100
	movw	r5, #34079
	movt	r5, 20971
	add	r2, r2, r8
	movw	ip, #9999
.L25:
	umull	r1, r3, r5, r4
	mov	r1, r4
	cmp	r1, ip
	lsr	r3, r3, #5
	mls	r0, lr, r3, r4
	mov	r4, r3
	ldrh	r3, [r7, r0, lsl #1]
	strh	r3, [r2], #-2	@ unaligned
	bhi	.L25
	cmp	r1, #1000
	bcs	.L20
.L26:
	adds	r4, r4, #48
	mov	r0, r6
	uxtb	r4, r4
	strb	r4, [r8]
	add	sp, sp, #208
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L13:
	add	r3, r0, #8
	movs	r2, #0
	movs	r1, #1
	str	r3, [r0]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc(PLT)
	ldr	r8, [r6]
	b	.L26
.L28:
	movs	r1, #2
	b	.L14
.L39:
	movs	r1, #4
	b	.L22
.L29:
	movs	r1, #3
	b	.L22
.L40:
	movs	r1, #5
	b	.L22
.L41:
	movs	r1, #5
	b	.L23
.L43:
	.align	2
.L42:
	.word	.LC3-(.LPIC4+4)
	.word	.LC3-(.LPIC5+4)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA1192:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1192-.LLSDACSB1192
.LLSDACSB1192:
.LLSDACSE1192:
	.section	.text._ZNSt7__cxx119to_stringEj,"axG",%progbits,_ZNSt7__cxx119to_stringEj,comdat
	.fnend
	.size	_ZNSt7__cxx119to_stringEj, .-_ZNSt7__cxx119to_stringEj
	.section	.text._ZNSt6vectorIhSaIhEED2Ev,"axG",%progbits,_ZNSt6vectorIhSaIhEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6vectorIhSaIhEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorIhSaIhEED2Ev, %function
_ZNSt6vectorIhSaIhEED2Ev:
	.fnstart
.LFB2143:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	cbz	r0, .L45
	ldr	r1, [r4, #8]
	subs	r1, r1, r0
	bl	_ZdlPvj(PLT)
.L45:
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZNSt6vectorIhSaIhEED2Ev, .-_ZNSt6vectorIhSaIhEED2Ev
	.weak	_ZNSt6vectorIhSaIhEED1Ev
	.thumb_set _ZNSt6vectorIhSaIhEED1Ev,_ZNSt6vectorIhSaIhEED2Ev
	.section	.text._ZNSt6vectorIiSaIiEED2Ev,"axG",%progbits,_ZNSt6vectorIiSaIiEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6vectorIiSaIiEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorIiSaIiEED2Ev, %function
_ZNSt6vectorIiSaIiEED2Ev:
	.fnstart
.LFB2166:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	cbz	r0, .L51
	ldr	r1, [r4, #8]
	subs	r1, r1, r0
	bl	_ZdlPvj(PLT)
.L51:
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZNSt6vectorIiSaIiEED2Ev, .-_ZNSt6vectorIiSaIiEED2Ev
	.weak	_ZNSt6vectorIiSaIiEED1Ev
	.thumb_set _ZNSt6vectorIiSaIiEED1Ev,_ZNSt6vectorIiSaIiEED2Ev
	.section	.rodata._ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_.str1.4,"aMS",%progbits,1
	.align	2
.LC4:
	.ascii	"vector::_M_realloc_insert\000"
	.section	.text._ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_,"axG",%progbits,_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, %function
_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_:
	.fnstart
.LFB2398:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r2
	mvn	r2, #-536870912
	ldrd	r7, r6, [r0]
	.pad #12
	sub	sp, sp, #12
	subs	r3, r6, r7
	asrs	r3, r3, #2
	cmp	r3, r2
	beq	.L78
	mov	r5, r0
	mov	r8, r1
	sub	fp, r1, r7
	cmp	r7, r6
	beq	.L79
	lsls	r4, r3, #1
	cmp	r3, r4
	bhi	.L71
	mov	r9, r4
	cmp	r4, #0
	bne	.L80
.L62:
	ldr	r3, [r10]
	add	r10, fp, #4
	add	r10, r10, r9
	str	r3, [r9, fp]
	sub	r3, r6, r8
	cmp	fp, #0
	add	r6, r10, r3
	bgt	.L81
	cmp	r3, #0
	bgt	.L67
.L66:
	cbnz	r7, .L65
	strd	r9, r6, [r5]
	str	r4, [r5, #8]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L71:
	movw	r4, #65532
	movt	r4, 32767
.L61:
	mov	r0, r4
	bl	_Znwj(PLT)
	mov	r9, r0
	add	r4, r4, r0
	b	.L62
.L67:
	mov	r2, r3
	mov	r1, r8
	mov	r0, r10
	bl	memcpy(PLT)
	b	.L66
.L81:
	mov	r2, fp
	mov	r1, r7
	mov	r0, r9
	str	r3, [sp, #4]
	bl	memmove(PLT)
	ldr	r3, [sp, #4]
	cmp	r3, #0
	bgt	.L82
.L65:
	ldr	r1, [r5, #8]
	mov	r0, r7
	subs	r1, r1, r7
	bl	_ZdlPvj(PLT)
.L83:
	strd	r9, r6, [r5]
	str	r4, [r5, #8]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L79:
	adds	r3, r3, #1
	bcs	.L71
	cmp	r3, r2
	it	cs
	movcs	r3, r2
	lsls	r4, r3, #2
	b	.L61
.L82:
	mov	r1, r8
	mov	r2, r3
	mov	r0, r10
	bl	memcpy(PLT)
	ldr	r1, [r5, #8]
	mov	r0, r7
	subs	r1, r1, r7
	bl	_ZdlPvj(PLT)
	b	.L83
.L80:
	cmp	r2, r4
	it	cs
	movcs	r2, r4
	lsls	r4, r2, #2
	b	.L61
.L78:
	ldr	r0, .L84
.LPIC6:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L85:
	.align	2
.L84:
	.word	.LC4-(.LPIC6+4)
	.fnend
	.size	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, .-_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"child has %d, a parent %d\012\000"
	.align	2
.LC6:
	.ascii	"%d\012\000"
	.align	2
.LC7:
	.ascii	"changed\000"
	.align	2
.LC8:
	.ascii	"parent has %d\012\000"
	.align	2
.LC9:
	.ascii	" bytes, \000"
	.align	2
.LC10:
	.ascii	"basic_string::append\000"
	.align	2
.LC11:
	.ascii	"wrote %zd\012\000"
	.align	2
.LC12:
	.ascii	"%zd %s\012\000"
	.align	2
.LC13:
	.ascii	"then %zd\012\000"
	.align	2
.LC14:
	.ascii	"sum\000"
	.align	2
.LC15:
	.ascii	"line %d\012\000"
	.align	2
.LC16:
	.ascii	"%d: %s\000"
	.align	2
.LC17:
	.ascii	"abort\000"
	.align	2
.LC18:
	.ascii	"fault\000"
	.align	2
.LC19:
	.ascii	"loop\000"
	.align	2
.LC20:
	.ascii	"x\000"
	.align	2
.LC21:
	.ascii	"not here\000"
	.align	2
.LC22:
	.ascii	"broken\000"
	.align	2
.LC23:
	.ascii	"/tmp/lasm-processes\000"
	.align	2
.LC24:
	.ascii	"before\000"
	.align	2
.LC25:
	.ascii	"mapped\000"
	.align	2
.LC26:
	.ascii	"after\000"
	.align	2
.LC27:
	.ascii	"%s %s %d\012\000"
	.align	2
.LC28:
	.ascii	"child \000"
	.align	2
.LC29:
	.ascii	"parent\000"
	.align	2
.LC30:
	.ascii	"%s %s %s\012\000"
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
.LFB1849:
	@ args = 0, pretend = 0, frame = 1168
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r10, .L162+8
	.pad #1188
	subw	sp, sp, #1188
	bl	getpid(PLT)
	ldr	r3, .L162+12
.LPIC7:
	add	r10, pc
	mov	r4, r0
	ldr	r7, [r10, r3]
	ldr	r0, [r7]
.LEHB0:
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L144
	add	r4, sp, #28
	mov	r5, r0
	movs	r2, #0
	mov	r1, r4
	bl	waitpid(PLT)
	subs	r2, r0, r5
	ldr	r1, .L162+16
	clz	r2, r2
	movs	r0, #2
	add	r6, sp, #32
	lsrs	r2, r2, #5
.LPIC11:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r0, .L162+20
	ldr	r1, [r4]
	add	r8, sp, #40
.LPIC12:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	ldr	r3, .L162+24
	ldr	r1, .L162+28
	movs	r0, #2
.LPIC13:
	add	r3, pc
.LPIC14:
	add	r1, pc
	ldr	r2, [r3]
	bl	__printf_chk(PLT)
	mov	r0, r4
	bl	wait(PLT)
	movs	r1, #10
	bl	_ZL6failedli(PLT)
	mov	r0, r6
	bl	pipe(PLT)
	mov	r0, r8
	bl	pipe(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	fp, r0
	cmp	r0, #0
	beq	.L145
	ldr	r0, [r6]
	add	r9, sp, #96
	bl	close(PLT)
	ldr	r0, [r8, #4]
	bl	close(PLT)
	mov	r0, #3392
	movt	r0, 3
	bl	_Znwj(PLT)
.LEHE0:
	mov	r5, r0
	add	r3, r5, #199680
	movs	r1, #0
	add	r3, r3, #320
	str	r0, [r9]
	str	r3, [r9, #8]
	movw	r2, #3391
	movt	r2, 3
	strb	r1, [r0], #1
	str	r3, [sp, #20]
	bl	memset(PLT)
	movs	r1, #0
	ldr	r3, [sp, #20]
	mov	r2, r1
	mov	r0, #3392
	movt	r0, 3
	subs	r1, r5, #1
	str	r3, [r9, #4]
.L109:
	rsb	r3, r2, r2, lsl #3
	add	r3, r3, r2, lsr #8
	adds	r2, r2, #1
	cmp	r2, r0
	strb	r3, [r1, #1]!
	bne	.L109
	ldr	r0, [r6, #4]
	mov	r1, r5
.LEHB1:
	bl	write(PLT)
	ldr	r1, .L162+32
	mov	r2, r0
	movs	r0, #2
.LPIC17:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r0, [r6, #4]
	bl	close(PLT)
	add	r5, sp, #120
	ldr	r0, [r8]
	movs	r2, #64
	mov	r1, r5
	bl	read(PLT)
	ldr	r1, .L162+36
	mov	r2, r0
	mov	r3, r5
	movs	r0, #2
.LPIC18:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r0, [r8]
	movs	r2, #64
	mov	r1, r5
	bl	read(PLT)
	ldr	r1, .L162+40
	mov	r2, r0
	movs	r0, #2
.LPIC19:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r0, [r8]
	bl	close(PLT)
	mov	r0, fp
	movs	r2, #0
	mov	r1, r4
	bl	waitpid(PLT)
	ldr	r0, .L162+44
	ldr	r1, [r4]
.LPIC20:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	mov	r0, r6
	bl	pipe(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r8, r0
	cmp	r0, #0
	beq	.L146
	ldr	r0, [r7]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	fp, r0
	cmp	r0, #0
	beq	.L147
	ldr	r0, [r6]
	bl	close(PLT)
	ldr	r0, [r6, #4]
	bl	close(PLT)
	movs	r2, #0
	mov	r0, r8
	mov	r1, r2
	bl	waitpid(PLT)
	movs	r2, #0
	mov	r0, fp
	mov	r1, r2
	bl	waitpid(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L148
	movs	r2, #0
	mov	r1, r4
	bl	waitpid(PLT)
	ldr	r0, .L162+48
	ldr	r1, [r4]
.LPIC23:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r3, r0
	cmp	r0, #0
	beq	.L149
	movs	r2, #0
	mov	r1, r4
	bl	waitpid(PLT)
	ldr	r0, .L162+52
	ldr	r1, [r4]
.LPIC24:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r8, r0
	cmp	r0, #0
	beq	.L119
	movs	r2, #1
	mov	r1, r4
	bl	waitpid(PLT)
	ldr	r1, .L162+56
	mov	r2, r0
	movs	r0, #2
.LPIC25:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r1, #0
	mov	r0, r8
	bl	kill(PLT)
	ldr	r1, .L162+60
	mov	r2, r0
	movs	r0, #2
.LPIC26:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r1, #9
	mov	r0, r8
	bl	kill(PLT)
	ldr	r1, .L162+64
	mov	r2, r0
	movs	r0, #2
.LPIC27:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r2, #0
	mov	r1, r4
	mov	r0, r8
	bl	waitpid(PLT)
	ldr	r0, .L162+68
	ldr	r1, [r4]
.LPIC28:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	movs	r1, #9
	mov	r0, r8
	bl	kill(PLT)
	movs	r1, #3
	bl	_ZL6failedli(PLT)
	mov	r0, r6
	bl	pipe(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r8, r0
	ldr	r0, [r6]
	cmp	r8, #0
	beq	.L150
	bl	close(PLT)
	mov	r0, r8
	movs	r2, #0
	mov	r1, r4
	bl	waitpid(PLT)
	ldr	r0, .L162+72
	ldr	r1, [r4]
.LPIC31:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	movs	r1, #1
	movs	r0, #13
	bl	signal(PLT)
	ldr	r1, .L162+76
	ldr	r0, [r6, #4]
	movs	r2, #1
.LPIC32:
	add	r1, pc
	bl	write(PLT)
	movs	r1, #32
	bl	_ZL6failedli(PLT)
	ldr	r0, [r6, #4]
	bl	close(PLT)
	mov	r1, #2048
	mov	r0, r6
	bl	pipe2(PLT)
	ldr	r0, [r6]
	movs	r2, #1
	mov	r1, r5
	bl	read(PLT)
	movs	r1, #11
	bl	_ZL6failedli(PLT)
	ldr	r0, .L162+80
	mov	r2, #384
	movw	r1, #578
.LPIC33:
	add	r0, pc
	bl	open64(PLT)
	mov	r8, r0
	ldr	r0, .L162+84
.LPIC34:
	add	r0, pc
	bl	strdup(PLT)
	vldr.64	d7, .L162	@ int
	mov	r3, #-1
	movs	r2, #3
	str	r3, [sp]
	mov	r10, r0
	movs	r3, #34
	mov	r1, #4096
	movs	r0, #0
	vstr.64	d7, [sp, #8]	@ int
	bl	mmap64(PLT)
	ldr	r3, .L162+88
	mov	r6, r0
.LPIC35:
	add	r3, pc
	ldr	r0, [r3]
	ldrh	r2, [r3, #4]	@ unaligned
	str	r0, [r6]	@ unaligned
	ldrb	r3, [r3, #6]	@ zero_extendqisi2
	ldr	r0, [r7]
	strh	r2, [r6, #4]	@ unaligned
	strb	r3, [r6, #6]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L151
	movs	r2, #0
	mov	r1, r2
	bl	waitpid(PLT)
	ldr	r1, .L162+92
	movs	r2, #6
	mov	r0, r8
.LPIC39:
	add	r1, pc
	bl	write(PLT)
	movs	r2, #64
	movs	r1, #0
	mov	r0, r5
	bl	memset(PLT)
	mov	r0, r8
	bl	close(PLT)
	ldr	r0, .L162+96
	movs	r1, #0
.LPIC40:
	add	r0, pc
	bl	open64(PLT)
	movs	r2, #64
	mov	r1, r5
	bl	read(PLT)
	ldr	r1, .L162+100
	mov	r3, r6
	mov	r2, r10
	movs	r0, #2
.LPIC41:
	add	r1, pc
	str	r5, [sp]
	bl	__printf_chk(PLT)
.LEHE1:
	ldr	r0, .L162+104
	add	r5, sp, #184
	movs	r6, #0
	add	r8, sp, #72
.LPIC42:
	add	r0, pc
	bl	unlink(PLT)
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #184]
	str	r6, [r5, #8]
	b	.L125
.L154:
	str	r0, [r1], #4
	str	r1, [r5, #4]
.L124:
	adds	r6, r6, #1
	cmp	r6, #5
	beq	.L152
.L125:
	ldr	r0, [r7]
.LEHB2:
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L153
	ldrd	r1, r3, [r5, #4]
	str	r0, [r8]
	cmp	r1, r3
	bne	.L154
	mov	r2, r8
	mov	r0, r5
	bl	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_(PLT)
.LEHE2:
	b	.L124
.L145:
	mov	r4, fp
	add	r5, sp, #184
	ldr	r0, [r6, #4]
.LEHB3:
	bl	close(PLT)
	ldr	r0, [r8]
	bl	close(PLT)
.L92:
	ldr	r0, [r6]
	mov	r2, #1000
	mov	r1, r5
	bl	read(PLT)
.LEHE3:
	cmp	r0, #0
	ble	.L155
	mov	r3, r5
	add	ip, r5, r0
.L93:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	rsb	r4, r4, r4, lsl #5
	add	r4, r4, r2
	cmp	ip, r3
	bne	.L93
	add	fp, fp, r0
	b	.L92
.L155:
	add	r9, sp, #96
	mov	r1, fp
	mov	r0, r9
	bl	_ZNSt7__cxx119to_stringEj(PLT)
	ldr	r1, .L162+108
	mov	r0, r9
.LPIC15:
	add	r1, pc
.LEHB4:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6appendEPKc(PLT)
.LEHE4:
	add	r5, sp, #120
	mov	r10, r0
	add	fp, sp, #128
	ldr	r2, [r0, #4]
	mov	r6, r0
	str	fp, [r5]
	ldr	r3, [r10], #8
	cmp	r3, r10
	beq	.L156
	str	r3, [r5]
	ldr	r3, [r0, #8]
	str	r3, [r5, #8]
.L96:
	ldr	r3, [r6, #4]
	mov	r1, r4
	add	r4, sp, #72
	str	r3, [r5, #4]
	mov	r0, r4
	movs	r3, #0
	str	r10, [r6]
	str	r3, [r6, #4]
	strb	r3, [r6, #8]
	bl	_ZNSt7__cxx119to_stringEj(PLT)
	ldr	r3, [r5]
	ldr	r0, [r5, #4]
	cmp	r3, fp
	ldr	r2, [r4, #4]
	it	eq
	moveq	ip, #15
	ldr	r1, [r4]
	add	r6, r0, r2
	it	ne
	ldrne	ip, [r5, #8]
	cmp	r6, ip
	bls	.L98
	add	ip, sp, #80
	cmp	r1, ip
	ite	eq
	moveq	ip, #15
	ldrne	ip, [r4, #8]
	cmp	r6, ip
	bls	.L157
.L98:
	mvn	r3, #-1073741824
	subs	r3, r3, r0
	cmp	r2, r3
	bhi	.L158
	mov	r0, r5
.LEHB5:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj(PLT)
.LEHE5:
	add	r6, sp, #48
	mov	r1, r0
	mov	r10, r0
	add	r0, sp, #56
	str	r0, [r6]
	ldr	r2, [r10, #4]
	ldr	r3, [r1], #8
	cmp	r3, r1
	beq	.L159
	str	r3, [r6]
	ldr	r3, [r10, #8]
	str	r3, [r6, #8]
.L105:
	movs	r3, #0
	str	r2, [r6, #4]
	str	r1, [r10]
	str	r3, [r10, #4]
	strb	r3, [r10, #8]
.L102:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [r8, #4]
	ldrd	r1, r2, [r6]
	adds	r2, r2, #1
.LEHB6:
	bl	write(PLT)
.LEHE6:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	ldr	r0, [r7]
.LEHB7:
	bl	fflush(PLT)
	movs	r0, #0
	bl	_exit(PLT)
.LEHE7:
.L146:
	ldr	r0, [r6, #4]
	movs	r1, #1
	bl	dup2(PLT)
	ldr	r0, [r6]
.LEHB8:
	bl	close(PLT)
	ldr	r0, [r6, #4]
	bl	close(PLT)
	ldr	r4, .L162+112
.LPIC21:
	add	r4, pc
.L111:
	mov	r2, r8
	mov	r1, r4
	movs	r0, #2
	bl	__printf_chk(PLT)
	add	r8, r8, #1
	cmp	r8, #5
	bne	.L111
	ldr	r0, [r7]
	bl	fflush(PLT)
	movs	r0, #0
	bl	_exit(PLT)
.L149:
	ldr	r0, [r7]
	movs	r2, #1
	str	r2, [r3, #16]
	bl	fflush(PLT)
	movs	r0, #0
	bl	_exit(PLT)
.LEHE8:
.L157:
	movs	r2, #0
	str	r0, [sp]
	mov	r1, r2
	mov	r0, r4
.LEHB9:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj(PLT)
.LEHE9:
	add	r6, sp, #48
	mov	fp, r0
	mov	r10, r0
	add	r0, sp, #56
	str	r0, [r6]
	ldr	r2, [r10, #4]
	ldr	r3, [fp], #8
	cmp	r3, fp
	beq	.L160
	str	r3, [r6]
	ldr	r3, [r10, #8]
	str	r3, [r6, #8]
.L101:
	movs	r3, #0
	str	r2, [r6, #4]
	str	fp, [r10]
	str	r3, [r10, #4]
	strb	r3, [r10, #8]
	b	.L102
.L147:
	mov	r1, r0
	ldr	r0, [r6]
	bl	dup2(PLT)
	ldr	r0, [r6]
.LEHB10:
	bl	close(PLT)
	ldr	r0, [r6, #4]
	bl	close(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L161
	add	r4, sp, #72
	movs	r2, #0
	mov	r1, r4
	bl	waitpid(PLT)
	ldr	r3, .L162+116
	add	r5, sp, #184
	ldr	r8, .L162+120
.LPIC22:
	add	r8, pc
	ldr	r6, [r10, r3]
	b	.L114
.L115:
	ldrb	r2, [r4, #1]	@ zero_extendqisi2
	mov	r3, r5
	mov	r1, r8
	movs	r0, #2
	bl	__printf_chk(PLT)
.L114:
	ldr	r2, [r6]
	movs	r1, #64
	mov	r0, r5
	bl	fgets(PLT)
	cmp	r0, #0
	bne	.L115
	ldr	r0, [r7]
	bl	fflush(PLT)
	movs	r0, #0
	bl	_exit(PLT)
.LEHE10:
.L152:
	movs	r6, #0
	b	.L126
.L127:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	add	r6, r6, r3
.L126:
	mov	r0, r4
.LEHB11:
	bl	wait(PLT)
	cmp	r0, #0
	bgt	.L127
	ldr	r1, .L162+124
	mov	r2, r6
	movs	r0, #2
.LPIC43:
	add	r1, pc
	bl	__printf_chk(PLT)
.LEHE11:
	mov	r0, r5
	bl	_ZNSt6vectorIiSaIiEED1Ev(PLT)
	mov	r0, r9
	bl	_ZNSt6vectorIhSaIhEED1Ev(PLT)
	movs	r0, #0
	addw	sp, sp, #1188
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L163:
	.align	3
.L162:
	.word	0
	.word	0
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC7+4)
	.word	stdout(GOT)
	.word	.LC6-(.LPIC11+4)
	.word	.LC7-(.LPIC12+4)
	.word	.LANCHOR0-(.LPIC13+4)
	.word	.LC8-(.LPIC14+4)
	.word	.LC11-(.LPIC17+4)
	.word	.LC12-(.LPIC18+4)
	.word	.LC13-(.LPIC19+4)
	.word	.LC14-(.LPIC20+4)
	.word	.LC17-(.LPIC23+4)
	.word	.LC18-(.LPIC24+4)
	.word	.LC6-(.LPIC25+4)
	.word	.LC6-(.LPIC26+4)
	.word	.LC6-(.LPIC27+4)
	.word	.LC19-(.LPIC28+4)
	.word	.LC22-(.LPIC31+4)
	.word	.LC20-(.LPIC32+4)
	.word	.LC23-(.LPIC33+4)
	.word	.LC24-(.LPIC34+4)
	.word	.LC25-(.LPIC35+4)
	.word	.LC29-(.LPIC39+4)
	.word	.LC23-(.LPIC40+4)
	.word	.LC30-(.LPIC41+4)
	.word	.LC23-(.LPIC42+4)
	.word	.LC9-(.LPIC15+4)
	.word	.LC15-(.LPIC21+4)
	.word	stdin(GOT)
	.word	.LC16-(.LPIC22+4)
	.word	.LC6-(.LPIC43+4)
.L150:
.LEHB12:
	bl	close(PLT)
	ldr	r1, .L164
	movs	r2, #1
	ldr	r0, [r6, #4]
.LPIC29:
	add	r1, pc
	bl	write(PLT)
	ldr	r0, .L164+4
.LPIC30:
	add	r0, pc
	bl	puts(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	movs	r0, #0
	bl	_exit(PLT)
.L156:
	adds	r2, r2, #1
	mov	r1, r10
	mov	r0, fp
	bl	memcpy(PLT)
	b	.L96
.L119:
	b	.L119
.L159:
	adds	r2, r2, #1
	str	r1, [sp, #20]
	bl	memcpy(PLT)
	ldr	r2, [r10, #4]
	ldr	r1, [sp, #20]
	b	.L105
.L151:
	ldr	r3, .L164+8
.LPIC36:
	add	r3, pc
	ldm	r3, {r0, r1}
	str	r0, [r10]
	strh	r1, [r10, #4]	@ movhi
	movw	r0, #34464
	movt	r0, 1
	bl	malloc(PLT)
	ldr	r1, .L164+12
	subs	r0, r0, #0
	mov	r2, r10
	it	ne
	movne	r0, #1
.LPIC37:
	add	r1, pc
	str	r0, [sp]
	mov	r3, r6
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r1, .L164+16
	movs	r2, #6
	mov	r0, r8
.LPIC38:
	add	r1, pc
	bl	write(PLT)
	mov	r1, #4096
	mov	r0, r6
	bl	munmap(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	movs	r0, #0
	bl	_exit(PLT)
.LEHE12:
.L160:
	adds	r2, r2, #1
	mov	r1, fp
	bl	memcpy(PLT)
	ldr	r2, [r10, #4]
	b	.L101
.L153:
	movs	r0, #10
	mul	r0, r6, r0
.LEHB13:
	bl	_exit(PLT)
.LEHE13:
.L161:
	movs	r0, #7
	bl	exit(PLT)
.L158:
	ldr	r0, .L164+20
.LPIC16:
	add	r0, pc
.LEHB14:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE14:
.L144:
	ldr	r3, .L164+24
.LPIC8:
	add	r3, pc
	ldr	r5, [r3]
	adds	r5, r5, #1
	str	r5, [r3]
	bl	getppid(PLT)
	cmp	r4, r0
	beq	.L88
.L90:
	movs	r3, #0
.L89:
	ldr	r1, .L164+28
	mov	r2, r5
	movs	r0, #2
.LPIC10:
	add	r1, pc
.LEHB15:
	bl	__printf_chk(PLT)
	ldr	r0, [r7]
	bl	fflush(PLT)
	movs	r0, #3
	bl	_exit(PLT)
.L88:
	bl	getpid(PLT)
	cmp	r4, r0
	beq	.L90
	movs	r3, #1
	b	.L89
.L133:
	mov	r0, r5
	bl	_ZNSt6vectorIiSaIiEED1Ev(PLT)
.L129:
	mov	r0, r9
	bl	_ZNSt6vectorIhSaIhEED1Ev(PLT)
	bl	__cxa_end_cleanup(PLT)
.L135:
	b	.L107
.L132:
	b	.L129
.L136:
	mov	r0, r4
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.L107:
	mov	r0, r9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.L134:
	mov	r0, r6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE15:
.L148:
	bl	abort(PLT)
.L165:
	.align	2
.L164:
	.word	.LC20-(.LPIC29+4)
	.word	.LC21-(.LPIC30+4)
	.word	.LC26-(.LPIC36+4)
	.word	.LC27-(.LPIC37+4)
	.word	.LC28-(.LPIC38+4)
	.word	.LC10-(.LPIC16+4)
	.word	.LANCHOR0-(.LPIC8+4)
	.word	.LC5-(.LPIC10+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA1849:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1849-.LLSDACSB1849
.LLSDACSB1849:
	.uleb128 .LEHB0-.LFB1849
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB1849
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L132-.LFB1849
	.uleb128 0
	.uleb128 .LEHB2-.LFB1849
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L133-.LFB1849
	.uleb128 0
	.uleb128 .LEHB3-.LFB1849
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB1849
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L135-.LFB1849
	.uleb128 0
	.uleb128 .LEHB5-.LFB1849
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L136-.LFB1849
	.uleb128 0
	.uleb128 .LEHB6-.LFB1849
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L134-.LFB1849
	.uleb128 0
	.uleb128 .LEHB7-.LFB1849
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB8-.LFB1849
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L132-.LFB1849
	.uleb128 0
	.uleb128 .LEHB9-.LFB1849
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L136-.LFB1849
	.uleb128 0
	.uleb128 .LEHB10-.LFB1849
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L132-.LFB1849
	.uleb128 0
	.uleb128 .LEHB11-.LFB1849
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L133-.LFB1849
	.uleb128 0
	.uleb128 .LEHB12-.LFB1849
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L132-.LFB1849
	.uleb128 0
	.uleb128 .LEHB13-.LFB1849
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L133-.LFB1849
	.uleb128 0
	.uleb128 .LEHB14-.LFB1849
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L136-.LFB1849
	.uleb128 0
	.uleb128 .LEHB15-.LFB1849
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
.LLSDACSE1849:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZL6shared, %object
	.size	_ZL6shared, 4
_ZL6shared:
	.word	5
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
