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
	.file	"constants.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6caughti, %function
_ZL6caughti:
	.fnstart
.LFB74:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L4
	movs	r1, #1
	push	{r3, lr}
.LPIC0:
	add	r0, pc
	bl	__longjmp_chk(PLT)
.L5:
	.align	2
.L4:
	.word	.LANCHOR0-(.LPIC0+4)
	.cantunwind
	.fnend
	.size	_ZL6caughti, .-_ZL6caughti
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"table\000"
	.align	2
.LC1:
	.ascii	"%s: written\012\000"
	.align	2
.LC2:
	.ascii	"%s: fault\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0, %function
_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0:
	.fnstart
.LFB91:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r3, r0
	ldr	r0, .L11
	.pad #8
	sub	sp, sp, #8
	movs	r1, #1
.LPIC1:
	add	r0, pc
	str	r3, [sp, #4]
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L8
	ldr	r3, [sp, #4]
	movs	r4, #9
	ldr	r2, .L11+4
	movs	r0, #2
	ldr	r1, .L11+8
	ldr	r3, [r3]
.LPIC2:
	add	r2, pc
.LPIC3:
	add	r1, pc
	str	r4, [r3, #8]
	bl	__printf_chk(PLT)
.L6:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L8:
	ldr	r2, .L11+12
	movs	r0, #2
	ldr	r1, .L11+16
.LPIC4:
	add	r2, pc
.LPIC5:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L6
.L12:
	.align	2
.L11:
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LC0-(.LPIC2+4)
	.word	.LC1-(.LPIC3+4)
	.word	.LC0-(.LPIC4+4)
	.word	.LC2-(.LPIC5+4)
	.fnend
	.size	_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"text\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0, %function
_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0:
	.fnstart
.LFB92:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.save {lr}
	mov	r3, r0
	ldr	r0, .L18
	.pad #12
	sub	sp, sp, #12
	movs	r1, #1
.LPIC6:
	add	r0, pc
	str	r3, [sp, #4]
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L15
	ldr	r3, [sp, #4]
	mov	ip, #87
	ldr	r2, .L18+4
	movs	r0, #2
	ldr	r1, .L18+8
	ldr	r3, [r3]
.LPIC7:
	add	r2, pc
.LPIC8:
	add	r1, pc
	strb	ip, [r3]
	bl	__printf_chk(PLT)
.L13:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L15:
	ldr	r2, .L18+12
	movs	r0, #2
	ldr	r1, .L18+16
.LPIC9:
	add	r2, pc
.LPIC10:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L13
.L19:
	.align	2
.L18:
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LC3-(.LPIC7+4)
	.word	.LC1-(.LPIC8+4)
	.word	.LC3-(.LPIC9+4)
	.word	.LC2-(.LPIC10+4)
	.fnend
	.size	_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC4:
	.ascii	"data\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0, %function
_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0:
	.fnstart
.LFB93:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #12
	sub	sp, sp, #12
	add	r3, sp, #8
	stmdb	r3, {r0, r1}
	movs	r1, #1
	ldr	r0, .L25
.LPIC11:
	add	r0, pc
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L22
	ldrd	r4, r3, [sp]
	movs	r0, #2
	ldr	r2, .L25+4
	ldr	r1, .L25+8
	ldr	r3, [r3]
.LPIC12:
	add	r2, pc
	ldr	r4, [r4]
.LPIC13:
	add	r1, pc
	ldr	r5, [r3, #8]
	ldr	r3, [r4, #8]
	add	r3, r3, r5
	str	r3, [r4, #8]
	bl	__printf_chk(PLT)
.L20:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L22:
	ldr	r2, .L25+12
	movs	r0, #2
	ldr	r1, .L25+16
.LPIC14:
	add	r2, pc
.LPIC15:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L20
.L26:
	.align	2
.L25:
	.word	.LANCHOR0-(.LPIC11+4)
	.word	.LC4-(.LPIC12+4)
	.word	.LC1-(.LPIC13+4)
	.word	.LC4-(.LPIC14+4)
	.word	.LC2-(.LPIC15+4)
	.fnend
	.size	_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0, %function
_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0:
	.fnstart
.LFB94:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r3, r0
	ldr	r0, .L32
	.pad #8
	sub	sp, sp, #8
	movs	r1, #1
.LPIC16:
	add	r0, pc
	str	r3, [sp, #4]
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L29
	ldr	r3, [sp, #4]
	movs	r4, #9
	ldr	r2, .L32+4
	movs	r0, #2
	ldr	r1, .L32+8
	ldr	r3, [r3]
.LPIC17:
	add	r2, pc
.LPIC18:
	add	r1, pc
	str	r4, [r3, #8]
	bl	__printf_chk(PLT)
.L27:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L29:
	ldr	r2, .L32+12
	movs	r0, #2
	ldr	r1, .L32+16
.LPIC19:
	add	r2, pc
.LPIC20:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L27
.L33:
	.align	2
.L32:
	.word	.LANCHOR0-(.LPIC16+4)
	.word	.LC0-(.LPIC17+4)
	.word	.LC1-(.LPIC18+4)
	.word	.LC0-(.LPIC19+4)
	.word	.LC2-(.LPIC20+4)
	.fnend
	.size	_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"other\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0, %function
_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0:
	.fnstart
.LFB95:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r3, r0
	ldr	r0, .L39
	.pad #8
	sub	sp, sp, #8
	movs	r1, #1
.LPIC21:
	add	r0, pc
	str	r3, [sp, #4]
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L36
	ldr	r3, [sp, #4]
	movs	r4, #9
	ldr	r2, .L39+4
	movs	r0, #2
	ldr	r1, .L39+8
	ldr	r3, [r3]
.LPIC22:
	add	r2, pc
.LPIC23:
	add	r1, pc
	str	r4, [r3, #4]
	bl	__printf_chk(PLT)
.L34:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L36:
	ldr	r2, .L39+12
	movs	r0, #2
	ldr	r1, .L39+16
.LPIC24:
	add	r2, pc
.LPIC25:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L34
.L40:
	.align	2
.L39:
	.word	.LANCHOR0-(.LPIC21+4)
	.word	.LC5-(.LPIC22+4)
	.word	.LC1-(.LPIC23+4)
	.word	.LC5-(.LPIC24+4)
	.word	.LC2-(.LPIC25+4)
	.fnend
	.size	_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0, %function
_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0:
	.fnstart
.LFB96:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r3, r0
	ldr	r0, .L46
	.pad #8
	sub	sp, sp, #8
	movs	r1, #1
.LPIC26:
	add	r0, pc
	str	r3, [sp, #4]
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L43
	ldr	r3, [sp, #4]
	movs	r4, #10
	ldr	r2, .L46+4
	movs	r0, #2
	ldr	r1, .L46+8
	ldr	r3, [r3]
.LPIC27:
	add	r2, pc
.LPIC28:
	add	r1, pc
	str	r4, [r3, #8]
	bl	__printf_chk(PLT)
.L41:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L43:
	ldr	r2, .L46+12
	movs	r0, #2
	ldr	r1, .L46+16
.LPIC29:
	add	r2, pc
.LPIC30:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L41
.L47:
	.align	2
.L46:
	.word	.LANCHOR0-(.LPIC26+4)
	.word	.LC0-(.LPIC27+4)
	.word	.LC1-(.LPIC28+4)
	.word	.LC0-(.LPIC29+4)
	.word	.LC2-(.LPIC30+4)
	.fnend
	.size	_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"memcpy\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0, %function
_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0:
	.fnstart
.LFB97:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.save {lr}
	.pad #12
	sub	sp, sp, #12
	add	r3, sp, #8
	stmdb	r3, {r0, r1}
	movs	r1, #1
	ldr	r0, .L53
.LPIC31:
	add	r0, pc
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L50
	ldrd	r3, r2, [sp]
	ldr	r3, [r3]
	ldr	r2, [r2]
	ldr	r1, [r2]	@ unaligned
	ldr	r0, [r2, #8]	@ unaligned
	ldr	ip, [r2, #4]	@ unaligned
	ldr	r2, [r2, #12]	@ unaligned
	str	r2, [r3, #12]	@ unaligned
	str	r1, [r3]	@ unaligned
	ldr	r2, .L53+4
	ldr	r1, .L53+8
	str	r0, [r3, #8]	@ unaligned
.LPIC32:
	add	r2, pc
.LPIC33:
	add	r1, pc
	movs	r0, #2
	str	ip, [r3, #4]	@ unaligned
	bl	__printf_chk(PLT)
.L48:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L50:
	ldr	r2, .L53+12
	movs	r0, #2
	ldr	r1, .L53+16
.LPIC34:
	add	r2, pc
.LPIC35:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L48
.L54:
	.align	2
.L53:
	.word	.LANCHOR0-(.LPIC31+4)
	.word	.LC6-(.LPIC32+4)
	.word	.LC1-(.LPIC33+4)
	.word	.LC6-(.LPIC34+4)
	.word	.LC2-(.LPIC35+4)
	.fnend
	.size	_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC7:
	.ascii	"words\000"
	.align	2
.LC8:
	.ascii	"%d %s %d\012\000"
	.align	2
.LC9:
	.ascii	"%d\012\000"
	.align	2
.LC10:
	.ascii	"%d %d\012\000"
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
.LFB76:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	movs	r0, #11
	ldr	r1, .L57
	.pad #44
	sub	sp, sp, #44
.LPIC36:
	add	r1, pc
	add	r4, sp, #8
	bl	signal(PLT)
	ldr	r1, .L57+4
	ldr	r2, .L57+8
	mov	r0, r4
	ldr	r3, .L57+12
.LPIC37:
	add	r1, pc
.LPIC38:
	add	r2, pc
	str	r1, [sp, #8]
.LPIC39:
	add	r3, pc
	str	r2, [sp, #12]
	str	r3, [sp, #16]
	bl	_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0(PLT)
	add	r0, sp, #16
	add	r5, sp, #12
	bl	_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0(PLT)
	add	r3, sp, #24
	str	r5, [sp, #28]
	str	r4, [sp, #24]
	ldm	r3, {r0, r1}
	bl	_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0(PLT)
	add	r3, sp, #40
	strd	r5, r4, [sp, #32]
	ldr	r5, .L57+16
	ldmdb	r3, {r0, r1}
	bl	_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0(PLT)
	ldr	r2, [sp, #8]
.LPIC41:
	add	r5, pc
	ldr	r3, [sp, #16]
	ldr	r0, [sp, #12]
	ldr	r1, .L57+20
	ldr	r2, [r2, #8]
	ldr	r0, [r0, #8]
.LPIC40:
	add	r1, pc
	str	r0, [sp]
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r0, [sp, #8]
	movs	r2, #3
	mov	r1, #4096
	bl	mprotect(PLT)
	mov	r1, r5
	mov	r2, r0
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r3, .L57+24
	mov	r0, r4
.LPIC42:
	add	r3, pc
	str	r3, [sp, #20]
	bl	_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0(PLT)
	add	r0, sp, #20
	bl	_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0(PLT)
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #20]
	movs	r0, #2
	ldr	r1, .L57+28
	ldr	r2, [r2, #8]
	ldr	r3, [r3, #4]
.LPIC43:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r0, [sp, #8]
	movs	r2, #1
	mov	r1, #4096
	bl	mprotect(PLT)
	mov	r1, r5
	mov	r2, r0
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r0, r4
	bl	_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0(PLT)
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L58:
	.align	2
.L57:
	.word	_ZL6caughti-(.LPIC36+4)
	.word	_ZL5table-(.LPIC37+4)
	.word	.LANCHOR1-(.LPIC38+4)
	.word	.LC7-(.LPIC39+4)
	.word	.LC9-(.LPIC41+4)
	.word	.LC8-(.LPIC40+4)
	.word	_ZL5other-(.LPIC42+4)
	.word	.LC10-(.LPIC43+4)
	.fnend
	.size	main, .-main
	.section	.rodata
	.align	12
	.type	_ZL5other, %object
	.size	_ZL5other, 4096
_ZL5other:
	.word	10
	.word	20
	.space	4088
	.type	_ZL5table, %object
	.size	_ZL5table, 4096
_ZL5table:
	.word	1
	.word	2
	.word	3
	.word	4
	.space	4080
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	_ZL4kept, %object
	.size	_ZL4kept, 16
_ZL4kept:
	.word	5
	.word	6
	.word	7
	.word	8
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZL4back, %object
	.size	_ZL4back, 392
_ZL4back:
	.space	392
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
