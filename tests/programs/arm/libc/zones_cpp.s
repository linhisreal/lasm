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
	.file	"zones_cpp.cpp"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC8:
	.ascii	"%s: %lld to %lld, %d s, saving %d min, %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4showPKcRKNSt6chrono8sys_infoE, %function
_ZL4showPKcRKNSt6chrono8sys_infoE:
	.fnstart
.LFB5364:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r3, r1
	ldr	r1, .L4
	.pad #32
	sub	sp, sp, #32
	mov	r2, r0
	ldr	r4, [r3, #32]
.LPIC0:
	add	r1, pc
	movs	r0, #2
	str	r4, [sp, #24]
	ldr	r4, [r3, #24]
	str	r4, [sp, #20]
	ldr	r4, [r3, #16]
	str	r4, [sp, #16]
	vldr.64	d7, [r3, #8]	@ int
	vstr.64	d7, [sp, #8]	@ int
	vldr.64	d7, [r3]	@ int
	vstr.64	d7, [sp]	@ int
	bl	__printf_chk(PLT)
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L5:
	.align	2
.L4:
	.word	.LC8-(.LPIC0+4)
	.fnend
	.size	_ZL4showPKcRKNSt6chrono8sys_infoE, .-_ZL4showPKcRKNSt6chrono8sys_infoE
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
.LFB1845:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	mov	r3, r0
	ldr	r0, [r2], #8
	cmp	r0, r2
	beq	.L6
	ldr	r1, [r3, #8]
	adds	r1, r1, #1
	b	_ZdlPvj(PLT)
.L6:
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.section	.text._ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE,"axG",%progbits,_ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE, %function
_ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE:
	.fnstart
.LFB5850:
	@ args = 0, pretend = 0, frame = 120
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r2
	.pad #120
	sub	sp, sp, #120
	mov	r6, r3
	mov	r0, sp
	ldrd	r2, [r2]
	bl	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
	ldr	r2, [sp]
	cmp	r2, #1
	itt	eq
	ldrdeq	r2, [sp, #16]
	strdeq	r2, [r4]
	beq	.L10
	cmp	r2, #2
	it	eq
	cmpeq	r6, #1
	ldrd	r3, r1, [r5]
	ite	eq
	ldrdeq	r2, r0, [sp, #80]
	ldrdne	r2, r0, [sp, #24]
	subs	r3, r3, r2
	str	r3, [r4]
	sbc	r1, r1, r0
	str	r1, [r4, #4]
.L10:
	ldr	r0, [sp, #96]
	add	r3, sp, #104
	cmp	r0, r3
	beq	.L12
	ldr	r1, [sp, #104]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L12:
	ldr	r0, [sp, #40]
	add	r3, sp, #48
	cmp	r0, r3
	beq	.L8
	ldr	r1, [sp, #48]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L8:
	mov	r0, r4
	add	sp, sp, #120
	@ sp needed
	pop	{r4, r5, r6, pc}
	.fnend
	.size	_ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE, .-_ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE
	.section	.rodata.str1.4
	.align	2
.LC9:
	.ascii	"skipped\000"
	.align	2
.LC10:
	.ascii	"unique\000"
	.align	2
.LC11:
	.ascii	"ambiguous\000"
	.align	2
.LC12:
	.ascii	"%s %lld is %s\012\000"
	.align	2
.LC13:
	.ascii	" first\000"
	.align	2
.LC14:
	.ascii	" second\000"
	.align	2
.LC15:
	.ascii	" earliest %lld, latest %lld\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE, %function
_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE:
	.fnstart
.LFB5365:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r8, r9, lr}
	.save {r4, r5, r6, r8, r9, lr}
	mov	r6, r0
	.pad #152
	sub	sp, sp, #152
	add	r5, sp, #32
	strd	r2, [sp, #24]
	bl	strlen(PLT)
	strd	r0, r6, [sp, #32]
	ldm	r5, {r0, r1}
.LEHB0:
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE(PLT)
	ldrd	r8, [sp, #24]
	mov	r4, r0
	mov	r1, r4
	mov	r0, r5
	mov	r3, r9
	mov	r2, r8
	bl	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
.LEHE0:
	ldr	r3, [sp, #32]
	cbz	r3, .L21
	cmp	r3, #2
	beq	.L27
	ldr	r3, .L28
.LPIC1:
	add	r3, pc
	b	.L16
.L21:
	ldr	r3, .L28+4
.LPIC2:
	add	r3, pc
.L16:
	ldr	r1, .L28+8
	mov	r2, r6
	movs	r0, #2
	str	r3, [sp, #8]
.LPIC4:
	add	r1, pc
	strd	r8, [sp]
.LEHB1:
	bl	__printf_chk(PLT)
	ldr	r0, .L28+12
	add	r1, sp, #40
.LPIC5:
	add	r0, pc
	bl	_ZL4showPKcRKNSt6chrono8sys_infoE(PLT)
	ldr	r3, [sp, #32]
	cbz	r3, .L19
	ldr	r0, .L28+16
	add	r1, sp, #96
.LPIC6:
	add	r0, pc
	bl	_ZL4showPKcRKNSt6chrono8sys_infoE(PLT)
.L19:
	add	r5, sp, #16
	add	r6, sp, #24
	movs	r3, #0
	mov	r2, r6
	mov	r1, r4
	mov	r0, r5
	bl	_ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE(PLT)
	mov	r2, r6
	mov	r1, r4
	mov	r0, r5
	movs	r3, #1
	ldrd	r8, [sp, #16]
	bl	_ZNKSt6chrono9time_zone6to_sysINS_8durationIxSt5ratioILx1ELx1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE(PLT)
	ldr	r1, .L28+20
	mov	r2, r8
	ldrd	r4, [sp, #16]
.LPIC7:
	add	r1, pc
	mov	r3, r9
	movs	r0, #2
	strd	r4, [sp]
	bl	__printf_chk(PLT)
.LEHE1:
	add	r0, sp, #128
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r0, sp, #72
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	sp, sp, #152
	@ sp needed
	pop	{r4, r5, r6, r8, r9, pc}
.L27:
	ldr	r3, .L28+24
.LPIC3:
	add	r3, pc
	b	.L16
.L23:
	add	r0, sp, #128
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	add	r0, sp, #72
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB2:
	bl	__cxa_end_cleanup(PLT)
.LEHE2:
.L29:
	.align	2
.L28:
	.word	.LC9-(.LPIC1+4)
	.word	.LC10-(.LPIC2+4)
	.word	.LC12-(.LPIC4+4)
	.word	.LC13-(.LPIC5+4)
	.word	.LC14-(.LPIC6+4)
	.word	.LC15-(.LPIC7+4)
	.word	.LC11-(.LPIC3+4)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA5365:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5365-.LLSDACSB5365
.LLSDACSB5365:
	.uleb128 .LEHB0-.LFB5365
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB5365
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L23-.LFB5365
	.uleb128 0
	.uleb128 .LEHB2-.LFB5365
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE5365:
	.text
	.fnend
	.size	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE, .-_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
	.section	.rodata.str1.4
	.align	2
.LC16:
	.ascii	"many zones\000"
	.align	2
.LC17:
	.ascii	"few zones\000"
	.align	2
.LC18:
	.ascii	"one list\000"
	.align	2
.LC19:
	.ascii	"two lists\000"
	.align	2
.LC21:
	.ascii	"basic_string: construction from null is not valid\000"
	.align	2
.LC22:
	.ascii	"basic_string::_M_create\000"
	.align	2
.LC23:
	.ascii	"Africa/Accra\000"
	.align	2
.LC24:
	.ascii	"Accra 1914\000"
	.align	2
.LC25:
	.ascii	"America/Adak\000"
	.align	2
.LC26:
	.ascii	"Adak 1983\000"
	.align	2
.LC27:
	.ascii	"America/Argentina/Buenos_Aires\000"
	.align	2
.LC28:
	.ascii	"Buenos Aires 1999\000"
	.align	2
.LC1:
	.ascii	"Europe/London\000"
	.align	2
.LC29:
	.ascii	"London 1850\000"
	.align	2
.LC0:
	.ascii	"America/New_York\000"
	.align	2
.LC30:
	.ascii	"Europe/Paris\000"
	.align	2
.LC31:
	.ascii	"Mars/Olympus\000"
	.align	2
.LC32:
	.ascii	"%d leap seconds, the last on %lld\012\000"
	.align	2
.LC33:
	.ascii	"%s, %s\012\000"
	.align	2
.LC34:
	.ascii	"Asia/Tokyo\000"
	.align	2
.LC35:
	.ascii	"Tokyo %lld\012\000"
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
.LFB5373:
	@ args = 0, pretend = 0, frame = 120
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	ip, .L79+64
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, #0
.LPIC12:
	add	ip, pc
	.pad #156
	sub	sp, sp, #156
	ldr	r10, .L79+68
	add	r7, sp, #68
	add	r4, sp, #96
	ldmia	ip!, {r0, r1, r2, r3}
	mov	r8, r7
	mov	r5, r7
	stmia	r7!, {r0, r1, r2, r3}
.LPIC15:
	add	r10, pc
	add	r6, sp, #52
	ldm	ip, {r0, r1, r2}
	stm	r7, {r0, r1, r2}
.L41:
	ldr	r7, [r5], #4
	mov	r0, r7
	bl	strlen(PLT)
	strd	r0, r7, [sp, #96]
	ldm	r4, {r0, r1}
.LEHB3:
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE(PLT)
.LEHE3:
	ldrd	r1, r7, [r0]
	mov	fp, r0
	str	r6, [sp, #44]
	clz	r3, r1
	cmp	r7, #0
	lsr	r3, r3, #5
	it	eq
	moveq	r3, #0
	cmp	r3, #0
	bne	.L73
	cmp	r7, #15
	bhi	.L74
	cmp	r7, #1
	bne	.L36
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [sp, #52]
.L38:
	mov	r3, r6
.L37:
	str	r7, [sp, #48]
	mov	r1, fp
	strb	r9, [r3, r7]
	mov	r0, r4
	adr	r3, .L79
	ldrd	r2, [r3]
	ldr	r7, [sp, #44]
.LEHB4:
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
.LEHE4:
	vldr.64	d7, [sp, #104]	@ int
	mov	r2, r7
	ldr	r0, [sp, #128]
	ldr	r1, [sp, #120]
	vstr.64	d7, [sp, #8]	@ int
	vldr.64	d7, [sp, #96]	@ int
	ldr	r3, [sp, #112]
	strd	r1, r0, [sp, #20]
	mov	r1, r10
	movs	r0, #2
	str	r3, [sp, #16]
	vstr.64	d7, [sp]	@ int
.LEHB5:
	bl	__printf_chk(PLT)
.LEHE5:
	ldr	r0, [sp, #128]
	add	r7, sp, #136
	cmp	r0, r7
	beq	.L39
	ldr	r1, [sp, #136]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L39:
	ldr	r0, [sp, #44]
	cmp	r0, r6
	beq	.L40
	ldr	r1, [sp, #52]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L40:
	cmp	r5, r4
	bne	.L41
	ldr	r3, .L79+72
	movs	r2, #12
.LPIC16:
	add	r3, pc
	strd	r2, r3, [sp, #68]
	ldm	r8, {r0, r1}
.LEHB6:
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE(PLT)
	adr	r3, .L79+8
	ldrd	r2, [r3]
	mov	r1, r0
	mov	r0, r4
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
.LEHE6:
	ldr	r0, .L79+76
	mov	r1, r4
.LPIC17:
	add	r0, pc
.LEHB7:
	bl	_ZL4showPKcRKNSt6chrono8sys_infoE(PLT)
.LEHE7:
	add	r5, sp, #128
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	movs	r3, #12
	str	r3, [sp, #68]
	ldr	r3, .L79+80
.LPIC18:
	add	r3, pc
	str	r3, [sp, #72]
	ldm	r8, {r0, r1}
.LEHB8:
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE(PLT)
	adr	r3, .L79+16
	ldrd	r2, [r3]
	mov	r1, r0
	mov	r0, r4
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
.LEHE8:
	ldr	r0, .L79+84
	mov	r1, r4
.LPIC19:
	add	r0, pc
.LEHB9:
	bl	_ZL4showPKcRKNSt6chrono8sys_infoE(PLT)
.LEHE9:
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	movs	r3, #30
	str	r3, [sp, #68]
	ldr	r3, .L79+88
.LPIC20:
	add	r3, pc
	str	r3, [sp, #72]
	ldm	r8, {r0, r1}
.LEHB10:
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE(PLT)
	adr	r3, .L79+24
	ldrd	r2, [r3]
	mov	r1, r0
	mov	r0, r4
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
.LEHE10:
	ldr	r0, .L79+92
	mov	r1, r4
.LPIC21:
	add	r0, pc
.LEHB11:
	bl	_ZL4showPKcRKNSt6chrono8sys_infoE(PLT)
.LEHE11:
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	movs	r3, #13
	str	r3, [sp, #68]
	ldr	r3, .L79+96
.LPIC22:
	add	r3, pc
	str	r3, [sp, #72]
	ldm	r8, {r0, r1}
.LEHB12:
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE(PLT)
	adr	r3, .L79+32
	ldrd	r2, [r3]
	mov	r1, r0
	mov	r0, r4
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
.LEHE12:
	ldr	r0, .L79+100
	mov	r1, r4
.LPIC23:
	add	r0, pc
.LEHB13:
	bl	_ZL4showPKcRKNSt6chrono8sys_infoE(PLT)
.LEHE13:
	mov	r0, r5
	ldr	r5, .L79+104
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LPIC24:
	add	r5, pc
	adr	r3, .L79+40
	ldrd	r2, [r3]
	mov	r0, r5
.LEHB14:
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
	mov	r0, r5
	adr	r3, .L79+48
	ldrd	r2, [r3]
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
	ldr	r0, .L79+108
	adr	r3, .L79+56
	ldrd	r2, [r3]
.LPIC26:
	add	r0, pc
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
.LEHE14:
	ldr	r3, .L79+112
	movs	r2, #12
.LPIC27:
	add	r3, pc
	strd	r2, r3, [sp, #96]
	ldm	r4, {r0, r1}
.LEHB15:
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE(PLT)
.LEHE15:
.L53:
.LEHB16:
	bl	_ZNSt6chrono8get_tzdbEv(PLT)
	mov	r5, r0
	ldrd	r2, r1, [r0, #48]
	movs	r0, #2
	subs	r2, r1, r2
	ldrd	r6, r3, [r1, #-8]
	asrs	r2, r2, #3
	ldr	r1, .L79+116
	asr	ip, r3, #31
.LPIC28:
	add	r1, pc
	eor	r6, ip, r6
	eor	r3, ip, r3
	subs	r6, r6, ip
	str	r6, [sp]
	sbc	r3, r3, ip
	str	r3, [sp, #4]
	bl	__printf_chk(PLT)
	ldrd	r2, r3, [r5, #24]
	subs	r3, r3, r2
	movw	r2, #8400
	cmp	r3, r2
	bhi	.L75
	ldr	r6, .L79+120
.LPIC9:
	add	r6, pc
.L42:
	bl	_ZNSt6chrono13get_tzdb_listEv(PLT)
	bl	_ZNKSt6chrono9tzdb_list5frontEv(PLT)
	cmp	r5, r0
	beq	.L76
	ldr	r3, .L79+124
.LPIC11:
	add	r3, pc
.L43:
	ldr	r1, .L79+128
	mov	r2, r6
	movs	r0, #2
.LPIC29:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r3, .L79+132
	movs	r2, #10
.LPIC30:
	add	r3, pc
	strd	r2, r3, [sp, #96]
	ldm	r4, {r0, r1}
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE(PLT)
	adr	r3, .L79
	ldrd	r2, [r3]
	mov	r1, r0
	mov	r0, r4
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE(PLT)
	ldr	r0, [sp, #128]
	ldrd	r2, r3, [sp, #112]
	movw	r1, #36544
	movt	r1, 26246
	adds	r4, r2, r1
	adc	r5, r3, #0
	cmp	r0, r7
	beq	.L44
	ldr	r1, [sp, #136]
	adds	r1, r1, #1
	bl	_ZdlPvj(PLT)
.L44:
	ldr	r1, .L79+136
	mov	r2, r4
	mov	r3, r5
	movs	r0, #2
.LPIC31:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r0, #0
	add	sp, sp, #156
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L36:
	cmp	r7, #0
	beq	.L38
	mov	r0, r6
	b	.L35
.L74:
	cmp	r7, #0
	blt	.L77
	adds	r0, r7, #1
	bmi	.L78
	str	r1, [sp, #36]
	bl	_Znwj(PLT)
	ldr	r1, [sp, #36]
	str	r7, [sp, #52]
	str	r0, [sp, #44]
.L35:
	mov	r2, r7
	bl	memcpy(PLT)
	ldr	r3, [sp, #44]
	b	.L37
.L75:
	ldr	r6, .L79+140
.LPIC8:
	add	r6, pc
	b	.L42
.L76:
	ldr	r3, .L79+144
.LPIC10:
	add	r3, pc
	b	.L43
.L78:
	bl	_ZSt17__throw_bad_allocv(PLT)
.L73:
	ldr	r0, .L79+148
.LPIC13:
	add	r0, pc
	bl	_ZSt19__throw_logic_errorPKc(PLT)
.L77:
	ldr	r0, .L79+152
.LPIC14:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L57:
.L46:
	add	r0, sp, #44
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE16:
.L63:
	cmp	r1, #1
	bne	.L72
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	ldr	r3, [r3, #8]
	blx	r3
.LEHB17:
	bl	puts(PLT)
.LEHE17:
	bl	__cxa_end_catch(PLT)
	b	.L53
.L62:
.L71:
	mov	r0, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
.LEHB18:
	bl	__cxa_end_cleanup(PLT)
.L64:
	bl	__cxa_end_catch(PLT)
.L72:
	bl	__cxa_end_cleanup(PLT)
.L61:
	b	.L71
.L59:
	add	r0, sp, #128
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE18:
.L58:
	add	r0, sp, #128
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(PLT)
	b	.L46
.L60:
	b	.L71
.L80:
	.align	3
.L79:
	.word	1720094400
	.word	0
	.word	-1767225600
	.word	-1
	.word	436363200
	.word	0
	.word	938919600
	.word	0
	.word	508141696
	.word	-1
	.word	1710037800
	.word	0
	.word	1730597400
	.word	0
	.word	1717200000
	.word	0
	.word	.LANCHOR0-(.LPIC12+4)
	.word	.LC8-(.LPIC15+4)
	.word	.LC23-(.LPIC16+4)
	.word	.LC24-(.LPIC17+4)
	.word	.LC25-(.LPIC18+4)
	.word	.LC26-(.LPIC19+4)
	.word	.LC27-(.LPIC20+4)
	.word	.LC28-(.LPIC21+4)
	.word	.LC1-(.LPIC22+4)
	.word	.LC29-(.LPIC23+4)
	.word	.LC0-(.LPIC24+4)
	.word	.LC30-(.LPIC26+4)
	.word	.LC31-(.LPIC27+4)
	.word	.LC32-(.LPIC28+4)
	.word	.LC17-(.LPIC9+4)
	.word	.LC19-(.LPIC11+4)
	.word	.LC33-(.LPIC29+4)
	.word	.LC34-(.LPIC30+4)
	.word	.LC35-(.LPIC31+4)
	.word	.LC16-(.LPIC8+4)
	.word	.LC18-(.LPIC10+4)
	.word	.LC21-(.LPIC13+4)
	.word	.LC22-(.LPIC14+4)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA5373:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT5373-.LLSDATTD5373
.LLSDATTD5373:
	.byte	0x1
	.uleb128 .LLSDACSE5373-.LLSDACSB5373
.LLSDACSB5373:
	.uleb128 .LEHB3-.LFB5373
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB5373
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L57-.LFB5373
	.uleb128 0
	.uleb128 .LEHB5-.LFB5373
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L58-.LFB5373
	.uleb128 0
	.uleb128 .LEHB6-.LFB5373
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB7-.LFB5373
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L59-.LFB5373
	.uleb128 0
	.uleb128 .LEHB8-.LFB5373
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB9-.LFB5373
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L60-.LFB5373
	.uleb128 0
	.uleb128 .LEHB10-.LFB5373
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB5373
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L61-.LFB5373
	.uleb128 0
	.uleb128 .LEHB12-.LFB5373
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB13-.LFB5373
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L62-.LFB5373
	.uleb128 0
	.uleb128 .LEHB14-.LFB5373
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB5373
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L63-.LFB5373
	.uleb128 0x1
	.uleb128 .LEHB16-.LFB5373
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB5373
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L64-.LFB5373
	.uleb128 0
	.uleb128 .LEHB18-.LFB5373
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
.LLSDACSE5373:
	.byte	0x1
	.byte	0
	.align	2
	.word	_ZTISt13runtime_error(TARGET2)
.LLSDATT5373:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"Asia/Kolkata\000"
	.align	2
.LC3:
	.ascii	"Australia/Lord_Howe\000"
	.align	2
.LC4:
	.ascii	"Etc/UTC\000"
	.align	2
.LC5:
	.ascii	"Asia/Ho_Chi_Minh\000"
	.align	2
.LC6:
	.ascii	"US/Pacific\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
.LC20:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
