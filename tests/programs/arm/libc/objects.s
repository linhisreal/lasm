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
	.file	"objects.cpp"
	.text
	.section	.text._ZNK6Square4areaEv,"axG",%progbits,_ZNK6Square4areaEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK6Square4areaEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK6Square4areaEv, %function
_ZNK6Square4areaEv:
	.fnstart
.LFB19:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	mul	r0, r0, r0
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNK6Square4areaEv, .-_ZNK6Square4areaEv
	.section	.text._ZN6SquareD2Ev,"axG",%progbits,_ZN6SquareD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN6SquareD2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN6SquareD2Ev, %function
_ZN6SquareD2Ev:
	.fnstart
.LFB22:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L4
.LPIC0:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bx	lr
.L5:
	.align	2
.L4:
	.word	.LANCHOR0-(.LPIC0+4)
	.cantunwind
	.fnend
	.size	_ZN6SquareD2Ev, .-_ZN6SquareD2Ev
	.weak	_ZN6SquareD1Ev
	.thumb_set _ZN6SquareD1Ev,_ZN6SquareD2Ev
	.section	.text._ZNK6Twice14areaEv,"axG",%progbits,_ZNK6Twice14areaEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK6Twice14areaEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK6Twice14areaEv, %function
_ZNK6Twice14areaEv:
	.fnstart
.LFB31:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNK6Twice14areaEv, .-_ZNK6Twice14areaEv
	.section	.text._ZNK6Twice24areaEv,"axG",%progbits,_ZNK6Twice24areaEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNK6Twice24areaEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNK6Twice24areaEv, %function
_ZNK6Twice24areaEv:
	.fnstart
.LFB32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #2
	bx	lr
	.cantunwind
	.fnend
	.size	_ZNK6Twice24areaEv, .-_ZNK6Twice24areaEv
	.section	.text._ZN6Hidden1fEv,"axG",%progbits,_ZN6Hidden1fEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN6Hidden1fEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN6Hidden1fEv, %function
_ZN6Hidden1fEv:
	.fnstart
.LFB34:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.cantunwind
	.fnend
	.size	_ZN6Hidden1fEv, .-_ZN6Hidden1fEv
	.section	.text._ZN6Twice1D2Ev,"axG",%progbits,_ZN6Twice1D5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN6Twice1D2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN6Twice1D2Ev, %function
_ZN6Twice1D2Ev:
	.fnstart
.LFB64:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L10
.LPIC2:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bx	lr
.L11:
	.align	2
.L10:
	.word	.LANCHOR0-(.LPIC2+4)
	.cantunwind
	.fnend
	.size	_ZN6Twice1D2Ev, .-_ZN6Twice1D2Ev
	.weak	_ZN6Twice1D1Ev
	.thumb_set _ZN6Twice1D1Ev,_ZN6Twice1D2Ev
	.section	.text._ZN3TwoD2Ev,"axG",%progbits,_ZN3TwoD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN3TwoD2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN3TwoD2Ev, %function
_ZN3TwoD2Ev:
	.fnstart
.LFB77:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L13
.LPIC4:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #2
	str	r3, [r2]
	bx	lr
.L14:
	.align	2
.L13:
	.word	.LANCHOR0-(.LPIC4+4)
	.cantunwind
	.fnend
	.size	_ZN3TwoD2Ev, .-_ZN3TwoD2Ev
	.weak	_ZN3TwoD1Ev
	.thumb_set _ZN3TwoD1Ev,_ZN3TwoD2Ev
	.section	.text._ZN6HiddenD2Ev,"axG",%progbits,_ZN6HiddenD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN6HiddenD2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN6HiddenD2Ev, %function
_ZN6HiddenD2Ev:
	.fnstart
.LFB84:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.cantunwind
	.fnend
	.size	_ZN6HiddenD2Ev, .-_ZN6HiddenD2Ev
	.weak	_ZN6HiddenD1Ev
	.thumb_set _ZN6HiddenD1Ev,_ZN6HiddenD2Ev
	.section	.text._ZN4BothD1Ev,"axG",%progbits,_ZN4BothD1Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN4BothD1Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN4BothD1Ev, %function
_ZN4BothD1Ev:
	.fnstart
.LFB96:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.cantunwind
	.fnend
	.size	_ZN4BothD1Ev, .-_ZN4BothD1Ev
	.text
	.align	1
	.p2align 2,,3
	.global	_Z4morev
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z4morev, %function
_Z4morev:
	.fnstart
.LFB37:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L23
.LPIC6:
	add	r3, pc
	ldrd	r2, r0, [r3, #4]
	adds	r2, r2, #1
	str	r2, [r3, #4]
	cbz	r0, .L18
	bl	_ZdaPv(PLT)
.L18:
	ldr	r3, .L23+4
	movs	r0, #0
.LPIC9:
	add	r3, pc
	str	r0, [r3, #8]
	pop	{r3, lr}
	b	_ZSt15set_new_handlerPFvvE(PLT)
.L24:
	.align	2
.L23:
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LANCHOR0-(.LPIC9+4)
	.cantunwind
	.fnend
	.size	_Z4morev, .-_Z4morev
	.section	.rodata._ZN5NamedD2Ev.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"bye %s\012\000"
	.section	.text._ZN5NamedD2Ev,"axG",%progbits,_ZN5NamedD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN5NamedD2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN5NamedD2Ev, %function
_ZN5NamedD2Ev:
	.fnstart
.LFB13:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L27
	ldr	r2, .L27+4
.LPIC10:
	add	r3, pc
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	ldr	r0, .L27+8
	ldr	r3, [r3, r2]
	ldr	r1, [r4, #4]
.LPIC11:
	add	r0, pc
	adds	r3, r3, #8
	str	r3, [r4]
	bl	printf(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L28:
	.align	2
.L27:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC10+4)
	.word	_ZTV5Named(GOT)
	.word	.LC0-(.LPIC11+4)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA13:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13-.LLSDACSB13
.LLSDACSB13:
.LLSDACSE13:
	.section	.text._ZN5NamedD2Ev,"axG",%progbits,_ZN5NamedD5Ev,comdat
	.fnend
	.size	_ZN5NamedD2Ev, .-_ZN5NamedD2Ev
	.weak	_ZN5NamedD1Ev
	.thumb_set _ZN5NamedD1Ev,_ZN5NamedD2Ev
	.section	.text._ZN5LabelD2Ev,"axG",%progbits,_ZN5LabelD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN5LabelD2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN5LabelD2Ev, %function
_ZN5LabelD2Ev:
	.fnstart
.LFB99:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r4, r0
	ldr	r3, .L31
	ldr	r1, .L31+4
.LPIC12:
	add	r3, pc
	ldr	r2, .L31+8
	ldr	r0, .L31+12
	ldr	r5, [r3, r1]
.LPIC13:
	add	r0, pc
	ldr	r1, [r4, #12]
	adds	r5, r5, #8
	str	r5, [r4]
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r4, #8]
	bl	printf(PLT)
	ldr	r2, .L31+16
	mov	r0, r4
.LPIC14:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, pc}
.L32:
	.align	2
.L31:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC12+4)
	.word	_ZTV5Label(GOT)
	.word	_ZTV5Named(GOT)
	.word	.LC0-(.LPIC13+4)
	.word	.LANCHOR0-(.LPIC14+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA99:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE99-.LLSDACSB99
.LLSDACSB99:
.LLSDACSE99:
	.section	.text._ZN5LabelD2Ev,"axG",%progbits,_ZN5LabelD5Ev,comdat
	.fnend
	.size	_ZN5LabelD2Ev, .-_ZN5LabelD2Ev
	.weak	_ZN5LabelD1Ev
	.thumb_set _ZN5LabelD1Ev,_ZN5LabelD2Ev
	.section	.text._ZN5NamedD0Ev,"axG",%progbits,_ZN5NamedD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN5NamedD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN5NamedD0Ev, %function
_ZN5NamedD0Ev:
	.fnstart
.LFB15:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L35
	ldr	r2, .L35+4
.LPIC16:
	add	r3, pc
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	ldr	r0, .L35+8
	ldr	r3, [r3, r2]
	ldr	r1, [r4, #4]
.LPIC17:
	add	r0, pc
	adds	r3, r3, #8
	str	r3, [r4]
	bl	printf(PLT)
	mov	r0, r4
	movs	r1, #8
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L36:
	.align	2
.L35:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC16+4)
	.word	_ZTV5Named(GOT)
	.word	.LC0-(.LPIC17+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA15:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE15-.LLSDACSB15
.LLSDACSB15:
.LLSDACSE15:
	.section	.text._ZN5NamedD0Ev,"axG",%progbits,_ZN5NamedD5Ev,comdat
	.fnend
	.size	_ZN5NamedD0Ev, .-_ZN5NamedD0Ev
	.section	.text._ZN6HiddenD0Ev,"axG",%progbits,_ZN6HiddenD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN6HiddenD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN6HiddenD0Ev, %function
_ZN6HiddenD0Ev:
	.fnstart
.LFB86:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #12
	mov	r4, r0
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZN6HiddenD0Ev, .-_ZN6HiddenD0Ev
	.section	.text._ZN6Twice1D0Ev,"axG",%progbits,_ZN6Twice1D5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN6Twice1D0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN6Twice1D0Ev, %function
_ZN6Twice1D0Ev:
	.fnstart
.LFB66:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L41
	movs	r1, #4
	push	{r4, lr}
	mov	r4, r0
.LPIC18:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L42:
	.align	2
.L41:
	.word	.LANCHOR0-(.LPIC18+4)
	.cantunwind
	.fnend
	.size	_ZN6Twice1D0Ev, .-_ZN6Twice1D0Ev
	.section	.text._ZN3TwoD0Ev,"axG",%progbits,_ZN3TwoD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN3TwoD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN3TwoD0Ev, %function
_ZN3TwoD0Ev:
	.fnstart
.LFB79:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L45
	movs	r1, #8
	push	{r4, lr}
	mov	r4, r0
.LPIC20:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #2
	str	r3, [r2]
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L46:
	.align	2
.L45:
	.word	.LANCHOR0-(.LPIC20+4)
	.cantunwind
	.fnend
	.size	_ZN3TwoD0Ev, .-_ZN3TwoD0Ev
	.section	.text._ZN6SquareD0Ev,"axG",%progbits,_ZN6SquareD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN6SquareD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN6SquareD0Ev, %function
_ZN6SquareD0Ev:
	.fnstart
.LFB24:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L49
	movs	r1, #8
	push	{r4, lr}
	mov	r4, r0
.LPIC22:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L50:
	.align	2
.L49:
	.word	.LANCHOR0-(.LPIC22+4)
	.cantunwind
	.fnend
	.size	_ZN6SquareD0Ev, .-_ZN6SquareD0Ev
	.section	.text._ZN4BothD0Ev,"axG",%progbits,_ZN4BothD0Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN4BothD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN4BothD0Ev, %function
_ZN4BothD0Ev:
	.fnstart
.LFB97:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #24
	mov	r4, r0
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZN4BothD0Ev, .-_ZN4BothD0Ev
	.section	.text._ZN4BothD1Ev,"axG",%progbits,_ZN4BothD1Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZThn8_N4BothD1Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZThn8_N4BothD1Ev, %function
_ZThn8_N4BothD1Ev:
	.fnstart
.LFB102:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #8
	bx	lr
	.cantunwind
	.fnend
	.size	_ZThn8_N4BothD1Ev, .-_ZThn8_N4BothD1Ev
	.align	1
	.p2align 2,,3
	.weak	_ZTv0_n12_N4BothD1Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZTv0_n12_N4BothD1Ev, %function
_ZTv0_n12_N4BothD1Ev:
	.fnstart
.LFB103:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r3, [r3, #-12]
	add	r0, r0, r3
	bx	lr
	.cantunwind
	.fnend
	.size	_ZTv0_n12_N4BothD1Ev, .-_ZTv0_n12_N4BothD1Ev
	.section	.text._ZN3TwoD2Ev,"axG",%progbits,_ZN3TwoD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZThn4_N3TwoD1Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZThn4_N3TwoD1Ev, %function
_ZThn4_N3TwoD1Ev:
	.fnstart
.LFB104:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L56
	subs	r0, r0, #4
.LPIC24:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #2
	str	r3, [r2]
	bx	lr
.L57:
	.align	2
.L56:
	.word	.LANCHOR0-(.LPIC24+4)
	.cantunwind
	.fnend
	.size	_ZThn4_N3TwoD1Ev, .-_ZThn4_N3TwoD1Ev
	.section	.text._ZN4BothD0Ev,"axG",%progbits,_ZN4BothD0Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZThn8_N4BothD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZThn8_N4BothD0Ev, %function
_ZThn8_N4BothD0Ev:
	.fnstart
.LFB105:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	r4, r0, #8
	mov	r0, r4
	movs	r1, #24
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZThn8_N4BothD0Ev, .-_ZThn8_N4BothD0Ev
	.align	1
	.p2align 2,,3
	.weak	_ZTv0_n12_N4BothD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZTv0_n12_N4BothD0Ev, %function
_ZTv0_n12_N4BothD0Ev:
	.fnstart
.LFB106:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	movs	r1, #24
	push	{r4, lr}
	ldr	r4, [r3, #-12]
	add	r4, r4, r0
	mov	r0, r4
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZTv0_n12_N4BothD0Ev, .-_ZTv0_n12_N4BothD0Ev
	.section	.text._ZN3TwoD0Ev,"axG",%progbits,_ZN3TwoD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZThn4_N3TwoD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZThn4_N3TwoD0Ev, %function
_ZThn4_N3TwoD0Ev:
	.fnstart
.LFB108:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L64
	movs	r1, #8
	push	{r4, lr}
	subs	r4, r0, #4
.LPIC26:
	add	r2, pc
	mov	r0, r4
	ldr	r3, [r2]
	subs	r3, r3, #2
	str	r3, [r2]
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r4, pc}
.L65:
	.align	2
.L64:
	.word	.LANCHOR0-(.LPIC26+4)
	.cantunwind
	.fnend
	.size	_ZThn4_N3TwoD0Ev, .-_ZThn4_N3TwoD0Ev
	.section	.text._ZN5LabelD0Ev,"axG",%progbits,_ZN5LabelD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZN5LabelD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZN5LabelD0Ev, %function
_ZN5LabelD0Ev:
	.fnstart
.LFB101:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r4, r0
	ldr	r3, .L68
	ldr	r1, .L68+4
.LPIC28:
	add	r3, pc
	ldr	r2, .L68+8
	ldr	r0, .L68+12
	ldr	r5, [r3, r1]
.LPIC29:
	add	r0, pc
	ldr	r1, [r4, #12]
	adds	r5, r5, #8
	str	r5, [r4]
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r4, #8]
	bl	printf(PLT)
	ldr	r2, .L68+16
	mov	r0, r4
	movs	r1, #16
.LPIC30:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L69:
	.align	2
.L68:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC28+4)
	.word	_ZTV5Label(GOT)
	.word	_ZTV5Named(GOT)
	.word	.LC0-(.LPIC29+4)
	.word	.LANCHOR0-(.LPIC30+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA101:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE101-.LLSDACSB101
.LLSDACSB101:
.LLSDACSE101:
	.section	.text._ZN5LabelD0Ev,"axG",%progbits,_ZN5LabelD5Ev,comdat
	.fnend
	.size	_ZN5LabelD0Ev, .-_ZN5LabelD0Ev
	.align	1
	.p2align 2,,3
	.weak	_ZThn8_N5LabelD0Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZThn8_N5LabelD0Ev, %function
_ZThn8_N5LabelD0Ev:
	.fnstart
.LFB107:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L72
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r3, r0
	ldr	r5, .L72+4
.LPIC32:
	add	r2, pc
	ldr	r1, .L72+8
	ldr	r0, .L72+12
	sub	r4, r3, #8
	ldr	r5, [r2, r5]
.LPIC33:
	add	r0, pc
	adds	r5, r5, #8
	str	r5, [r3, #-8]
	ldr	r2, [r2, r1]
	ldr	r1, [r3, #4]
	adds	r2, r2, #8
	str	r2, [r3]
	bl	printf(PLT)
	ldr	r2, .L72+16
	mov	r0, r4
	movs	r1, #16
.LPIC34:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bl	_ZdlPvj(PLT)
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L73:
	.align	2
.L72:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC32+4)
	.word	_ZTV5Label(GOT)
	.word	_ZTV5Named(GOT)
	.word	.LC0-(.LPIC33+4)
	.word	.LANCHOR0-(.LPIC34+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA107:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE107-.LLSDACSB107
.LLSDACSB107:
.LLSDACSE107:
	.section	.text._ZN5LabelD0Ev,"axG",%progbits,_ZN5LabelD5Ev,comdat
	.fnend
	.size	_ZThn8_N5LabelD0Ev, .-_ZThn8_N5LabelD0Ev
	.section	.text._ZN5LabelD2Ev,"axG",%progbits,_ZN5LabelD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZThn8_N5LabelD1Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZThn8_N5LabelD1Ev, %function
_ZThn8_N5LabelD1Ev:
	.fnstart
.LFB109:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r4, r0
	ldr	r3, .L76
	ldr	r1, .L76+4
.LPIC36:
	add	r3, pc
	ldr	r2, .L76+8
	ldr	r0, .L76+12
	ldr	r5, [r3, r1]
.LPIC37:
	add	r0, pc
	ldr	r1, [r4, #4]
	adds	r5, r5, #8
	str	r5, [r4, #-8]
	ldr	r3, [r3, r2]
	adds	r3, r3, #8
	str	r3, [r4]
	bl	printf(PLT)
	ldr	r2, .L76+16
	sub	r0, r4, #8
.LPIC38:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, pc}
.L77:
	.align	2
.L76:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC36+4)
	.word	_ZTV5Label(GOT)
	.word	_ZTV5Named(GOT)
	.word	.LC0-(.LPIC37+4)
	.word	.LANCHOR0-(.LPIC38+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA109:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE109-.LLSDACSB109
.LLSDACSB109:
.LLSDACSE109:
	.section	.text._ZN5LabelD2Ev,"axG",%progbits,_ZN5LabelD5Ev,comdat
	.fnend
	.size	_ZThn8_N5LabelD1Ev, .-_ZThn8_N5LabelD1Ev
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"-\000"
	.align	2
.LC2:
	.ascii	"label\000"
	.align	2
.LC3:
	.ascii	"%d %d\012\000"
	.align	2
.LC4:
	.ascii	"%s %d %d %d\012\000"
	.align	2
.LC5:
	.ascii	"%d\012\000"
	.align	2
.LC6:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC7:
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
.LFB38:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r0, #8
	ldr	r5, .L133
	.pad #76
	sub	sp, sp, #76
	ldr	r4, .L133+4
.LPIC41:
	add	r5, pc
.LEHB0:
	bl	_Znwj(PLT)
	ldr	r2, .L133+8
.LPIC43:
	add	r4, pc
	mov	r3, r0
	movs	r6, #3
	ldr	r1, [r5]
	movs	r0, #16
	movs	r7, #0
	adds	r1, r1, #1
	str	r1, [r5]
	ldr	r2, [r4, r2]
	str	r6, [r3, #4]
	add	r6, sp, #60
	adds	r2, r2, #8
	str	r2, [r3]
	str	r3, [sp, #60]
	bl	_Znwj(PLT)
	ldr	r3, [r5]
	mov	r8, r0
	ldr	r2, .L133+12
	movs	r0, #4
	adds	r3, r3, #1
	str	r3, [r5]
	ldr	r3, .L133+16
.LPIC46:
	add	r2, pc
	str	r0, [r8, #4]
	str	r2, [r8, #12]
	ldr	r3, [r4, r3]
	str	r8, [sp, #64]
	add	r2, r3, #8
	adds	r3, r3, #28
	str	r2, [r8]
	str	r3, [r8, #8]
	bl	_Znwj(PLT)
	ldr	r3, [r5]
	adds	r3, r3, #1
	str	r3, [r5]
	ldr	r3, .L133+20
	mov	r5, r6
	ldr	r3, [r4, r3]
	str	r0, [sp, #68]
	adds	r3, r3, #8
	str	r3, [r0]
.L79:
	ldr	r0, [r5], #4
	ldr	r3, [r0]
	ldr	r3, [r3, #8]
	blx	r3
	add	r3, sp, #72
	add	r7, r7, r0
	cmp	r5, r3
	bne	.L79
	ldr	r3, .L133+24
	mov	r1, r7
	ldr	r0, .L133+28
	add	fp, sp, #72
.LPIC49:
	add	r3, pc
	mov	r9, r6
.LPIC50:
	add	r0, pc
	ldr	r2, [r3]
	bl	printf(PLT)
	ldr	r3, .L133+32
	strd	r8, r6, [sp, #24]
.LPIC51:
	add	r3, pc
	str	r3, [sp, #16]
.L83:
	ldr	r5, [r9], #4
	cmp	r5, #0
	beq	.L80
	ldr	r1, .L133+36
	mvn	r3, #1
	ldr	r2, .L133+40
	mov	r0, r5
	ldr	r1, [r4, r1]
	str	r1, [sp, #12]
	ldr	r8, [r4, r2]
	mov	r2, r1
	mov	r1, r8
	bl	__dynamic_cast(PLT)
	ldr	r3, .L133+44
	mov	r6, r0
	mov	r1, r8
	mov	r0, r5
	ldr	r3, [r4, r3]
	str	r3, [sp, #20]
	mov	r2, r3
	movs	r3, #0
	bl	__dynamic_cast(PLT)
	ldr	r3, .L133+48
	mov	r7, r0
	mov	r1, r8
	mov	r0, r5
	ldr	r3, [r4, r3]
	str	r3, [sp, #8]
	mov	r2, r3
	movs	r3, #0
	bl	__dynamic_cast(PLT)
	cmp	r6, #0
	beq	.L105
	ldr	r6, [r6, #4]
.L81:
	mov	r10, r7
	cbz	r7, .L82
	ldr	r10, [r7, #4]
.L82:
	ldr	r3, [r5]
	subs	r7, r7, r0
	clz	r7, r7
	ldr	r3, [r3, #-4]
	lsrs	r7, r7, #5
	ldr	r0, [r3, #4]
	ldr	r3, .L133+52
	ldr	r1, [r4, r3]
	cmp	r0, r1
	beq	.L130
	bl	strcmp(PLT)
	clz	r0, r0
	lsrs	r0, r0, #5
.L103:
	str	r0, [sp]
	mov	r3, r7
	ldr	r0, [sp, #16]
	mov	r2, r10
	mov	r1, r6
	bl	printf(PLT)
	cmp	r9, fp
	bne	.L83
	mov	r7, r8
	ldr	r8, [sp, #24]
	ldr	r2, [sp, #12]
	mvn	r3, #1
	mov	r1, r7
	mov	r0, r8
	bl	__dynamic_cast(PLT)
	ldr	r6, [sp, #28]
	mov	r5, r0
	cmp	r0, #0
	beq	.L131
	ldr	r1, [sp, #12]
	mvn	r3, #1
	mov	r2, r7
	bl	__dynamic_cast(PLT)
	sub	r1, r8, r0
	clz	r1, r1
	ldr	r0, .L133+56
	lsrs	r1, r1, #5
.LPIC53:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, [r5]
	ldr	r3, [r3, #-8]
	add	r5, r5, r3
.L85:
	sub	r1, r5, r8
	ldr	r0, .L133+60
	clz	r1, r1
.LPIC54:
	add	r0, pc
	lsrs	r1, r1, #5
	bl	printf(PLT)
.L87:
	ldr	r0, [r6], #4
	cbz	r0, .L86
	ldr	r3, [r0]
	ldr	r3, [r3, #4]
	blx	r3
.L86:
	cmp	r6, fp
	bne	.L87
	ldr	r3, .L133+64
	ldr	r0, .L133+68
.LPIC55:
	add	r3, pc
.LPIC56:
	add	r0, pc
	ldr	r1, [r3]
	bl	printf(PLT)
	movs	r0, #24
	bl	_Znwj(PLT)
	movs	r3, #7
	str	r3, [r0, #20]
	movs	r3, #1
	str	r3, [r0, #4]
	movs	r3, #2
	str	r3, [r0, #12]
	mov	r5, r0
	ldr	r3, .L133+72
	add	r8, r0, #16
	ldr	r1, .L133+76
	ldr	r2, .L133+80
	ldr	r3, [r4, r3]
	add	r0, r3, #12
	str	r0, [r5]
	add	r0, r3, #52
	adds	r3, r3, #32
	str	r0, [r5, #16]
	mov	r0, r8
	str	r3, [r5, #8]
	mov	r3, #-1
	ldr	r10, [r4, r1]
	ldr	r9, [r4, r2]
	mov	r2, r10
	mov	r1, r9
	bl	__dynamic_cast(PLT)
	mov	r6, r0
	cmp	r0, #0
	beq	.L107
	ldr	r3, .L133+84
	mov	r1, r10
	ldr	r10, [r4, r3]
	mvn	r3, #1
	mov	r2, r10
	bl	__dynamic_cast(PLT)
.L88:
	ldr	r3, .L133+88
	mov	r1, r10
	ldr	r10, [r0, #4]
	ldr	r6, [r6, #4]
	ldr	r3, [r4, r3]
	str	r3, [sp, #8]
	mov	r2, r3
	movs	r3, #8
	bl	__dynamic_cast(PLT)
	subs	r3, r5, r0
	clz	r3, r3
	ldr	r0, .L133+92
	mov	r1, r6
	mov	r2, r10
	lsrs	r3, r3, #5
.LPIC57:
	add	r0, pc
	bl	printf(PLT)
.LEHE0:
	ldr	r3, [r5, #16]
	mov	r0, r8
	add	r6, sp, #40
	ldr	r3, [r3, #4]
	blx	r3
	ldr	lr, .L133+96
	ldr	r2, .L133+100
	movs	r3, #0
.LPIC58:
	add	lr, pc
	ldr	ip, .L133+104
	mov	r1, r7
	mov	r0, r6
	ldr	r5, [lr]
	adds	r5, r5, #2
	str	r5, [lr]
	ldr	r2, [r4, r2]
	add	r5, r2, #8
	adds	r2, r2, #28
	str	r5, [sp, #40]
	str	r2, [sp, #44]
	ldr	r2, [r4, ip]
	str	r2, [sp, #8]
	bl	__dynamic_cast(PLT)
	ldr	r3, [r0]
	ldr	r3, [r3, #8]
.LEHB1:
	blx	r3
	ldr	r2, [sp, #20]
	mov	r5, r0
	mov	r1, r7
	mov	r0, r6
	movs	r3, #0
	bl	__dynamic_cast(PLT)
	clz	r2, r0
	ldr	r0, .L133+108
	mov	r1, r5
	lsrs	r2, r2, #5
.LPIC60:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L133+112
	movs	r0, #7
	ldr	r2, .L133+116
	mov	r1, r9
	ldr	r3, [r4, r3]
	str	r0, [sp, #52]
	movs	r0, #3
	adds	r3, r3, #8
	str	r0, [sp, #56]
	str	r3, [sp, #48]
	add	r0, sp, #48
	mvn	r3, #1
	ldr	r2, [r4, r2]
	str	r2, [sp, #8]
	bl	__dynamic_cast(PLT)
	clz	r1, r0
	ldr	r0, .L133+120
	lsrs	r1, r1, #5
.LPIC61:
	add	r0, pc
	bl	printf(PLT)
.LEHE1:
	mov	r10, #0
	mov	r8, r4
	mov	r6, r10
	mov	r5, r10
	movs	r0, #8
	mov	r9, #2
	mov	r7, r10
	mov	r4, r10
.L89:
.LEHB2:
	bl	_Znaj(PLT)
.LEHE2:
	mov	r10, r0
	mov	r3, r4
	subs	r2, r0, #4
	add	ip, r4, r6
	cbz	r5, .L94
.L93:
	ldr	r1, [r3], #4
	str	r1, [r2, #4]!
	cmp	ip, r3
	bne	.L93
.L94:
	cbz	r4, .L97
	mov	r0, r4
	bl	_ZdaPv(PLT)
.L97:
	adds	r5, r5, #1
	str	r7, [r10, r6]
	cmp	r5, #100
	add	r6, r6, #4
	beq	.L95
	mul	r7, r5, r5
	cmp	r9, r5
	bne	.L97
	lsl	r9, r9, #1
	mov	r4, r10
	lsl	r0, r9, #2
	b	.L89
.L130:
	movs	r0, #1
	b	.L103
.L95:
	ldr	r0, .L133+124
	mov	r2, r5
	ldr	r1, [r10, #396]
	mov	r7, r10
.LPIC62:
	add	r0, pc
	mov	r4, r8
.LEHB3:
	bl	printf(PLT)
	movs	r1, #64
	mov	r0, #384
	bl	_ZnajSt11align_val_t(PLT)
	mov	r5, r0
	ldr	r0, .L133+128
	and	r1, r5, #63
.LPIC63:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r5
	movs	r1, #64
	bl	_ZdaPvSt11align_val_t(PLT)
	ldr	r1, .L133+132
	ldr	r2, .L133+136
	ldr	r3, .L133+140
	ldr	r0, .L133+144
	ldr	r1, [r8, r1]
	ldr	r2, [r8, r2]
.LPIC64:
	add	r0, pc
	ldr	r3, [r8, r3]
	ldr	r5, [r1, #4]
	ldr	r2, [r2, #4]
	mov	r1, r5
	str	r3, [sp, #8]
	bl	printf(PLT)
	ldr	r3, .L133+148
	ldr	r3, [r8, r3]
	ldr	r1, [r3, #4]
	cmp	r5, r1
	it	eq
	moveq	r1, #1
	beq	.L98
	mov	r0, r5
	bl	strcmp(PLT)
	clz	r1, r0
	lsrs	r1, r1, #5
.L98:
	ldr	r0, .L133+152
.LPIC65:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L133+156
	movw	r2, #65435
	movt	r2, 32767
	str	r2, [sp, #32]
	ldr	r0, [sp, #32]
	ldr	r5, [r4, r3]
	mov	r1, r5
	bl	_ZnajRKSt9nothrow_t(PLT)
	str	r0, [sp, #36]
	ldr	r1, [sp, #36]
	ldr	r0, .L133+160
	clz	r1, r1
.LPIC66:
	add	r0, pc
	lsrs	r1, r1, #5
	bl	printf(PLT)
	movs	r0, #100
	bl	_Znaj(PLT)
	ldr	r4, .L133+164
	mov	r3, r0
	ldr	r0, .L133+168
.LPIC67:
	add	r4, pc
.LPIC68:
	add	r0, pc
	str	r3, [r4, #8]
	bl	_ZSt15set_new_handlerPFvvE(PLT)
	mov	r1, r5
	ldr	r0, [sp, #32]
	bl	_ZnajRKSt9nothrow_t(PLT)
	str	r0, [sp, #36]
	ldr	r1, [sp, #36]
	ldr	r0, .L133+172
	clz	r1, r1
	ldr	r2, [r4, #4]
.LPIC70:
	add	r0, pc
	lsrs	r1, r1, #5
	bl	printf(PLT)
.LEHE3:
	mov	r0, r7
	bl	_ZdaPv(PLT)
	ldr	r2, .L133+176
	movs	r0, #0
.LPIC71:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #2
	str	r3, [r2]
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L105:
	ldr	r6, .L133+180
.LPIC40:
	add	r6, pc
	b	.L81
.L131:
	ldr	r0, .L133+184
	mov	r1, r5
.LPIC52:
	add	r0, pc
.LEHB4:
	bl	printf(PLT)
	b	.L85
.L107:
	ldr	r3, .L133+84
	ldr	r10, [r4, r3]
	b	.L88
.L80:
	bl	__cxa_bad_typeid(PLT)
.L111:
.L102:
	ldr	r2, .L133+188
.LPIC73:
	add	r2, pc
	ldr	r3, [r2]
	subs	r3, r3, #2
	str	r3, [r2]
	bl	__cxa_end_cleanup(PLT)
.LEHE4:
.L112:
	cmp	r7, #0
	beq	.L102
.L132:
	mov	r0, r7
	bl	_ZdaPv(PLT)
	b	.L102
.L113:
	mov	r7, r4
	cmp	r7, #0
	bne	.L132
	b	.L102
.L134:
	.align	2
.L133:
	.word	.LANCHOR0-(.LPIC41+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC43+4)
	.word	_ZTV6Square(GOT)
	.word	.LC2-(.LPIC46+4)
	.word	_ZTV5Label(GOT)
	.word	_ZTV6Twice1(GOT)
	.word	.LANCHOR0-(.LPIC49+4)
	.word	.LC3-(.LPIC50+4)
	.word	.LC4-(.LPIC51+4)
	.word	_ZTI5Named(GOT)
	.word	_ZTI5Shape(GOT)
	.word	_ZTI6Square(GOT)
	.word	_ZTI5Label(GOT)
	.word	_ZTS5Label(GOT)
	.word	.LC5-(.LPIC53+4)
	.word	.LC5-(.LPIC54+4)
	.word	.LANCHOR0-(.LPIC55+4)
	.word	.LC5-(.LPIC56+4)
	.word	_ZTV4Both(GOT)
	.word	_ZTI4Left(GOT)
	.word	_ZTI4Root(GOT)
	.word	_ZTI5Right(GOT)
	.word	_ZTI4Both(GOT)
	.word	.LC6-(.LPIC57+4)
	.word	.LANCHOR0-(.LPIC58+4)
	.word	_ZTV3Two(GOT)
	.word	_ZTI6Twice2(GOT)
	.word	.LC3-(.LPIC60+4)
	.word	_ZTV6Hidden(GOT)
	.word	_ZTI6Hidden(GOT)
	.word	.LC5-(.LPIC61+4)
	.word	.LC3-(.LPIC62+4)
	.word	.LC5-(.LPIC63+4)
	.word	_ZTIi(GOT)
	.word	_ZTIPKc(GOT)
	.word	_ZTS4Both(GOT)
	.word	.LC7-(.LPIC64+4)
	.word	_ZTIj(GOT)
	.word	.LC5-(.LPIC65+4)
	.word	_ZSt7nothrow(GOT)
	.word	.LC5-(.LPIC66+4)
	.word	.LANCHOR0-(.LPIC67+4)
	.word	_Z4morev-(.LPIC68+4)
	.word	.LC3-(.LPIC70+4)
	.word	.LANCHOR0-(.LPIC71+4)
	.word	.LC1-(.LPIC40+4)
	.word	.LC5-(.LPIC52+4)
	.word	.LANCHOR0-(.LPIC73+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA38:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE38-.LLSDACSB38
.LLSDACSB38:
	.uleb128 .LEHB0-.LFB38
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB38
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L111-.LFB38
	.uleb128 0
	.uleb128 .LEHB2-.LFB38
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L113-.LFB38
	.uleb128 0
	.uleb128 .LEHB3-.LFB38
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L112-.LFB38
	.uleb128 0
	.uleb128 .LEHB4-.LFB38
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
.LLSDACSE38:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.weak	_ZTS5Shape
	.section	.rodata._ZTS5Shape,"aG",%progbits,_ZTS5Shape,comdat
	.align	2
	.type	_ZTS5Shape, %object
	.size	_ZTS5Shape, 7
_ZTS5Shape:
	.ascii	"5Shape\000"
	.weak	_ZTI5Shape
	.section	.data.rel.ro._ZTI5Shape,"awG",%progbits,_ZTI5Shape,comdat
	.align	2
	.type	_ZTI5Shape, %object
	.size	_ZTI5Shape, 8
_ZTI5Shape:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS5Shape
	.weak	_ZTS5Named
	.section	.rodata._ZTS5Named,"aG",%progbits,_ZTS5Named,comdat
	.align	2
	.type	_ZTS5Named, %object
	.size	_ZTS5Named, 7
_ZTS5Named:
	.ascii	"5Named\000"
	.weak	_ZTI5Named
	.section	.data.rel.ro._ZTI5Named,"awG",%progbits,_ZTI5Named,comdat
	.align	2
	.type	_ZTI5Named, %object
	.size	_ZTI5Named, 8
_ZTI5Named:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS5Named
	.weak	_ZTS6Square
	.section	.rodata._ZTS6Square,"aG",%progbits,_ZTS6Square,comdat
	.align	2
	.type	_ZTS6Square, %object
	.size	_ZTS6Square, 8
_ZTS6Square:
	.ascii	"6Square\000"
	.weak	_ZTI6Square
	.section	.data.rel.ro._ZTI6Square,"awG",%progbits,_ZTI6Square,comdat
	.align	2
	.type	_ZTI6Square, %object
	.size	_ZTI6Square, 12
_ZTI6Square:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS6Square
	.word	_ZTI5Shape
	.weak	_ZTS5Label
	.section	.rodata._ZTS5Label,"aG",%progbits,_ZTS5Label,comdat
	.align	2
	.type	_ZTS5Label, %object
	.size	_ZTS5Label, 7
_ZTS5Label:
	.ascii	"5Label\000"
	.weak	_ZTI5Label
	.section	.data.rel.ro._ZTI5Label,"awG",%progbits,_ZTI5Label,comdat
	.align	2
	.type	_ZTI5Label, %object
	.size	_ZTI5Label, 32
_ZTI5Label:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS5Label
	.word	0
	.word	2
	.word	_ZTI6Square
	.word	2
	.word	_ZTI5Named
	.word	2050
	.weak	_ZTS4Root
	.section	.rodata._ZTS4Root,"aG",%progbits,_ZTS4Root,comdat
	.align	2
	.type	_ZTS4Root, %object
	.size	_ZTS4Root, 6
_ZTS4Root:
	.ascii	"4Root\000"
	.weak	_ZTI4Root
	.section	.data.rel.ro._ZTI4Root,"awG",%progbits,_ZTI4Root,comdat
	.align	2
	.type	_ZTI4Root, %object
	.size	_ZTI4Root, 8
_ZTI4Root:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS4Root
	.weak	_ZTS4Left
	.section	.rodata._ZTS4Left,"aG",%progbits,_ZTS4Left,comdat
	.align	2
	.type	_ZTS4Left, %object
	.size	_ZTS4Left, 6
_ZTS4Left:
	.ascii	"4Left\000"
	.weak	_ZTI4Left
	.section	.data.rel.ro._ZTI4Left,"awG",%progbits,_ZTI4Left,comdat
	.align	2
	.type	_ZTI4Left, %object
	.size	_ZTI4Left, 24
_ZTI4Left:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS4Left
	.word	0
	.word	1
	.word	_ZTI4Root
	.word	-3069
	.weak	_ZTS5Right
	.section	.rodata._ZTS5Right,"aG",%progbits,_ZTS5Right,comdat
	.align	2
	.type	_ZTS5Right, %object
	.size	_ZTS5Right, 7
_ZTS5Right:
	.ascii	"5Right\000"
	.weak	_ZTI5Right
	.section	.data.rel.ro._ZTI5Right,"awG",%progbits,_ZTI5Right,comdat
	.align	2
	.type	_ZTI5Right, %object
	.size	_ZTI5Right, 24
_ZTI5Right:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS5Right
	.word	0
	.word	1
	.word	_ZTI4Root
	.word	-3069
	.weak	_ZTS4Both
	.section	.rodata._ZTS4Both,"aG",%progbits,_ZTS4Both,comdat
	.align	2
	.type	_ZTS4Both, %object
	.size	_ZTS4Both, 6
_ZTS4Both:
	.ascii	"4Both\000"
	.weak	_ZTI4Both
	.section	.data.rel.ro._ZTI4Both,"awG",%progbits,_ZTI4Both,comdat
	.align	2
	.type	_ZTI4Both, %object
	.size	_ZTI4Both, 32
_ZTI4Both:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS4Both
	.word	2
	.word	2
	.word	_ZTI4Left
	.word	2
	.word	_ZTI5Right
	.word	2050
	.weak	_ZTS6Twice1
	.section	.rodata._ZTS6Twice1,"aG",%progbits,_ZTS6Twice1,comdat
	.align	2
	.type	_ZTS6Twice1, %object
	.size	_ZTS6Twice1, 8
_ZTS6Twice1:
	.ascii	"6Twice1\000"
	.weak	_ZTI6Twice1
	.section	.data.rel.ro._ZTI6Twice1,"awG",%progbits,_ZTI6Twice1,comdat
	.align	2
	.type	_ZTI6Twice1, %object
	.size	_ZTI6Twice1, 12
_ZTI6Twice1:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS6Twice1
	.word	_ZTI5Shape
	.weak	_ZTS6Twice2
	.section	.rodata._ZTS6Twice2,"aG",%progbits,_ZTS6Twice2,comdat
	.align	2
	.type	_ZTS6Twice2, %object
	.size	_ZTS6Twice2, 8
_ZTS6Twice2:
	.ascii	"6Twice2\000"
	.weak	_ZTI6Twice2
	.section	.data.rel.ro._ZTI6Twice2,"awG",%progbits,_ZTI6Twice2,comdat
	.align	2
	.type	_ZTI6Twice2, %object
	.size	_ZTI6Twice2, 12
_ZTI6Twice2:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS6Twice2
	.word	_ZTI5Shape
	.weak	_ZTS3Two
	.section	.rodata._ZTS3Two,"aG",%progbits,_ZTS3Two,comdat
	.align	2
	.type	_ZTS3Two, %object
	.size	_ZTS3Two, 5
_ZTS3Two:
	.ascii	"3Two\000"
	.weak	_ZTI3Two
	.section	.data.rel.ro._ZTI3Two,"awG",%progbits,_ZTI3Two,comdat
	.align	2
	.type	_ZTI3Two, %object
	.size	_ZTI3Two, 32
_ZTI3Two:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS3Two
	.word	1
	.word	2
	.word	_ZTI6Twice1
	.word	2
	.word	_ZTI6Twice2
	.word	1026
	.weak	_ZTS6Hidden
	.section	.rodata._ZTS6Hidden,"aG",%progbits,_ZTS6Hidden,comdat
	.align	2
	.type	_ZTS6Hidden, %object
	.size	_ZTS6Hidden, 8
_ZTS6Hidden:
	.ascii	"6Hidden\000"
	.weak	_ZTI6Hidden
	.section	.data.rel.ro._ZTI6Hidden,"awG",%progbits,_ZTI6Hidden,comdat
	.align	2
	.type	_ZTI6Hidden, %object
	.size	_ZTI6Hidden, 24
_ZTI6Hidden:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS6Hidden
	.word	0
	.word	1
	.word	_ZTI4Root
	.word	0
	.weak	_ZTV5Named
	.section	.data.rel.ro.local._ZTV5Named,"awG",%progbits,_ZTV5Named,comdat
	.align	2
	.type	_ZTV5Named, %object
	.size	_ZTV5Named, 16
_ZTV5Named:
	.word	0
	.word	_ZTI5Named
	.word	_ZN5NamedD1Ev
	.word	_ZN5NamedD0Ev
	.weak	_ZTV6Square
	.section	.data.rel.ro.local._ZTV6Square,"awG",%progbits,_ZTV6Square,comdat
	.align	2
	.type	_ZTV6Square, %object
	.size	_ZTV6Square, 20
_ZTV6Square:
	.word	0
	.word	_ZTI6Square
	.word	_ZN6SquareD1Ev
	.word	_ZN6SquareD0Ev
	.word	_ZNK6Square4areaEv
	.weak	_ZTV5Label
	.section	.data.rel.ro.local._ZTV5Label,"awG",%progbits,_ZTV5Label,comdat
	.align	2
	.type	_ZTV5Label, %object
	.size	_ZTV5Label, 36
_ZTV5Label:
	.word	0
	.word	_ZTI5Label
	.word	_ZN5LabelD1Ev
	.word	_ZN5LabelD0Ev
	.word	_ZNK6Square4areaEv
	.word	-8
	.word	_ZTI5Label
	.word	_ZThn8_N5LabelD1Ev
	.word	_ZThn8_N5LabelD0Ev
	.hidden	_ZTC4Both8_5Right
	.weak	_ZTC4Both8_5Right
	.section	.data.rel.ro.local._ZTC4Both8_5Right,"awG",%progbits,_ZTV4Both,comdat
	.align	2
	.type	_ZTC4Both8_5Right, %object
	.size	_ZTC4Both8_5Right, 40
_ZTC4Both8_5Right:
	.word	8
	.word	0
	.word	_ZTI5Right
	.word	0
	.word	0
	.word	-8
	.word	-8
	.word	_ZTI5Right
	.word	0
	.word	0
	.hidden	_ZTC4Both0_4Left
	.weak	_ZTC4Both0_4Left
	.section	.data.rel.ro.local._ZTC4Both0_4Left,"awG",%progbits,_ZTV4Both,comdat
	.align	2
	.type	_ZTC4Both0_4Left, %object
	.size	_ZTC4Both0_4Left, 40
_ZTC4Both0_4Left:
	.word	16
	.word	0
	.word	_ZTI4Left
	.word	0
	.word	0
	.word	-16
	.word	-16
	.word	_ZTI4Left
	.word	0
	.word	0
	.weak	_ZTT4Both
	.section	.data.rel.ro.local._ZTT4Both,"awG",%progbits,_ZTV4Both,comdat
	.align	2
	.type	_ZTT4Both, %object
	.size	_ZTT4Both, 28
_ZTT4Both:
	.word	_ZTV4Both+12
	.word	_ZTC4Both0_4Left+12
	.word	_ZTC4Both0_4Left+32
	.word	_ZTC4Both8_5Right+12
	.word	_ZTC4Both8_5Right+32
	.word	_ZTV4Both+52
	.word	_ZTV4Both+32
	.weak	_ZTV4Both
	.section	.data.rel.ro.local._ZTV4Both,"awG",%progbits,_ZTV4Both,comdat
	.align	2
	.type	_ZTV4Both, %object
	.size	_ZTV4Both, 60
_ZTV4Both:
	.word	16
	.word	0
	.word	_ZTI4Both
	.word	_ZN4BothD1Ev
	.word	_ZN4BothD0Ev
	.word	8
	.word	-8
	.word	_ZTI4Both
	.word	_ZThn8_N4BothD1Ev
	.word	_ZThn8_N4BothD0Ev
	.word	-16
	.word	-16
	.word	_ZTI4Both
	.word	_ZTv0_n12_N4BothD1Ev
	.word	_ZTv0_n12_N4BothD0Ev
	.weak	_ZTV6Twice1
	.section	.data.rel.ro.local._ZTV6Twice1,"awG",%progbits,_ZTV6Twice1,comdat
	.align	2
	.type	_ZTV6Twice1, %object
	.size	_ZTV6Twice1, 20
_ZTV6Twice1:
	.word	0
	.word	_ZTI6Twice1
	.word	_ZN6Twice1D1Ev
	.word	_ZN6Twice1D0Ev
	.word	_ZNK6Twice14areaEv
	.weak	_ZTV3Two
	.section	.data.rel.ro.local._ZTV3Two,"awG",%progbits,_ZTV3Two,comdat
	.align	2
	.type	_ZTV3Two, %object
	.size	_ZTV3Two, 40
_ZTV3Two:
	.word	0
	.word	_ZTI3Two
	.word	_ZN3TwoD1Ev
	.word	_ZN3TwoD0Ev
	.word	_ZNK6Twice14areaEv
	.word	-4
	.word	_ZTI3Two
	.word	_ZThn4_N3TwoD1Ev
	.word	_ZThn4_N3TwoD0Ev
	.word	_ZNK6Twice24areaEv
	.weak	_ZTV6Hidden
	.section	.data.rel.ro.local._ZTV6Hidden,"awG",%progbits,_ZTV6Hidden,comdat
	.align	2
	.type	_ZTV6Hidden, %object
	.size	_ZTV6Hidden, 20
_ZTV6Hidden:
	.word	0
	.word	_ZTI6Hidden
	.word	_ZN6HiddenD1Ev
	.word	_ZN6HiddenD0Ev
	.word	_ZN6Hidden1fEv
	.global	spare
	.global	calls
	.global	alive
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	alive, %object
	.size	alive, 4
alive:
	.space	4
	.type	calls, %object
	.size	calls, 4
calls:
	.space	4
	.type	spare, %object
	.size	spare, 4
spare:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
