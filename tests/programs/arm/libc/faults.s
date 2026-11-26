# exit: 7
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
	.file	"faults.cpp"
	.text
	.section	.text.unlikely,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZZ4mainENUliE0_4_FUNEi, %function
_ZZ4mainENUliE0_4_FUNEi:
	.fnstart
.LFB110:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	abort(PLT)
	.cantunwind
	.fnend
	.size	_ZZ4mainENUliE0_4_FUNEi, .-_ZZ4mainENUliE0_4_FUNEi
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"bye\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4lasti, %function
_ZL4lasti:
	.fnstart
.LFB99:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L6
	push	{r4, lr}
	.save {r4, lr}
.LPIC0:
	add	r0, pc
	ldr	r4, .L6+4
	bl	puts(PLT)
	ldr	r3, .L6+8
.LPIC1:
	add	r4, pc
	ldr	r3, [r4, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	movs	r0, #7
	bl	_Exit(PLT)
.L7:
	.align	2
.L6:
	.word	.LC0-(.LPIC0+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC1+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL4lasti, .-_ZL4lasti
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"other\000"
	.align	2
.LC2:
	.ascii	"-\000"
	.align	2
.LC3:
	.ascii	"16\000"
	.align	2
.LC4:
	.ascii	"signal %d code %d %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4telliP9siginfo_tPv, %function
_ZL4telliP9siginfo_tPv:
	.fnstart
.LFB97:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	cmp	r0, #11
	ldr	r3, [r1, #8]
	.pad #8
	sub	sp, sp, #8
	mov	r4, r0
	beq	.L13
	ldr	r0, .L15
.LPIC3:
	add	r0, pc
.L9:
	ldr	r1, .L15+4
	mov	r2, r4
	str	r0, [sp]
	movs	r0, #2
.LPIC5:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r3, .L15+8
	mov	r1, r4
.LPIC6:
	add	r3, pc
	mov	r0, r3
	ldr	r3, [r3]
	adds	r3, r3, #1
	str	r3, [r0], #8
	bl	__longjmp_chk(PLT)
.L13:
	ldr	r2, [r1, #12]
	cmp	r2, #16
	beq	.L14
	ldr	r0, .L15+12
.LPIC2:
	add	r0, pc
	b	.L9
.L14:
	ldr	r0, .L15+16
.LPIC4:
	add	r0, pc
	b	.L9
.L16:
	.align	2
.L15:
	.word	.LC2-(.LPIC3+4)
	.word	.LC4-(.LPIC5+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LC1-(.LPIC2+4)
	.word	.LC3-(.LPIC4+4)
	.fnend
	.size	_ZL4telliP9siginfo_tPv, .-_ZL4telliP9siginfo_tPv
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"own %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_, %function
_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_:
	.fnstart
.LFB107:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, .L19
	mov	r2, r0
	push	{r3, lr}
	.save {r3, lr}
	movs	r0, #2
.LPIC9:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r0, .L19+4
	movs	r1, #2
.LPIC10:
	add	r0, pc
	adds	r0, r0, #8
	bl	__longjmp_chk(PLT)
.L20:
	.align	2
.L19:
	.word	.LC5-(.LPIC9+4)
	.word	.LANCHOR0-(.LPIC10+4)
	.fnend
	.size	_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_, .-_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZZ4mainENUliE_4_FUNEi, %function
_ZZ4mainENUliE_4_FUNEi:
	.fnstart
.LFB104:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r1, #1
	ldr	r3, .L23
.LPIC11:
	add	r3, pc
	mov	r0, r3
	ldr	r3, [r3]
	add	r3, r3, r1
	str	r3, [r0], #8
	bl	__longjmp_chk(PLT)
.L24:
	.align	2
.L23:
	.word	.LANCHOR0-(.LPIC11+4)
	.cantunwind
	.fnend
	.size	_ZZ4mainENUliE_4_FUNEi, .-_ZZ4mainENUliE_4_FUNEi
	.align	1
	.p2align 2,,3
	.global	_Z4loadPV1N
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z4loadPV1N, %function
_Z4loadPV1N:
	.fnstart
.LFB100:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	bx	lr
	.cantunwind
	.fnend
	.size	_Z4loadPV1N, .-_Z4loadPV1N
	.align	1
	.p2align 2,,3
	.global	_Z4deepP1Ni
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z4deepP1Ni, %function
_Z4deepP1Ni:
	.fnstart
.LFB101:
	@ args = 0, pretend = 0, frame = 304
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r0
	sub	sp, sp, #304
	mov	r2, #300
	add	r3, sp, #4
	mov	r1, r4
	mov	r0, r3
	movs	r5, #0
	bl	memset(PLT)
	mov	r3, r0
	cbz	r4, .L27
.L30:
	uxtab	r5, r5, r4
	subs	r4, r4, #1
	mov	r0, r3
	mov	r2, #300
	mov	r1, r4
	bl	memset(PLT)
	mov	r3, r0
	cmp	r4, #0
	bne	.L30
.L27:
	mov	r0, r6
	bl	_Z4loadPV1N(PLT)
	add	r0, r0, r5
	add	sp, sp, #304
	@ sp needed
	pop	{r4, r5, r6, pc}
	.cantunwind
	.fnend
	.size	_Z4deepP1Ni, .-_Z4deepP1Ni
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"%d\012\000"
	.align	2
.LC7:
	.ascii	"back %d\012\000"
	.align	2
.LC8:
	.ascii	"deep\000"
	.align	2
.LC9:
	.ascii	"jump\000"
	.align	2
.LC10:
	.ascii	"no\000"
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
.LFB102:
	@ args = 0, pretend = 0, frame = 160
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	movs	r2, #136
	movs	r1, #0
	.pad #164
	sub	sp, sp, #164
	movs	r5, #4
	add	r0, sp, #24
	add	r4, sp, #20
	bl	memset(PLT)
	ldr	r3, .L49
	movs	r2, #0
	mov	r1, r4
	movs	r0, #11
.LPIC14:
	add	r3, pc
	str	r5, [sp, #152]
	str	r3, [sp, #20]
	bl	sigaction(PLT)
	movs	r2, #0
	mov	r1, r4
	mov	r0, r5
	bl	sigaction(PLT)
	movs	r2, #0
	mov	r1, r4
	movs	r0, #5
	bl	sigaction(PLT)
	mov	r1, r4
	movs	r2, #0
	movs	r0, #8
	bl	sigaction(PLT)
	ldr	r0, .L49+4
	movs	r1, #1
.LPIC15:
	add	r0, pc
	adds	r0, r0, #8
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L33
	ldr	r1, .L49+8
	bl	_Z4loadPV1N(PLT)
	mov	r2, r0
	movs	r0, #2
.LPIC16:
	add	r1, pc
	bl	__printf_chk(PLT)
.L34:
	ldr	r0, .L49+12
	movs	r1, #1
.LPIC18:
	add	r0, pc
	adds	r0, r0, #8
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	beq	.L48
	ldr	r0, .L49+16
.LPIC20:
	add	r0, pc
	bl	puts(PLT)
.L36:
	ldr	r0, .L49+20
	movs	r1, #1
.LPIC21:
	add	r0, pc
	adds	r0, r0, #8
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L37
	movs	r3, #16
	blx	r3
.L38:
	ldr	r3, .L49+24
	movs	r2, #0
	str	r2, [sp]
.LPIC23:
	add	r3, pc
	adds	r3, r3, #8
	str	r3, [sp, #4]
	b	.L40
.L42:
	bl	__sigsetjmp(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L39
.L41:
	ldr	r3, [sp]
	adds	r3, r3, #1
	str	r3, [sp]
.L40:
	ldrd	r3, r0, [sp]
	movs	r1, #1
	cmp	r3, #300
	blt	.L42
	ldr	r4, .L49+28
	movs	r0, #2
	ldr	r1, .L49+32
	movs	r5, #0
.LPIC25:
	add	r4, pc
.LPIC26:
	add	r1, pc
	ldr	r2, [r4], #8
	bl	__printf_chk(PLT)
	mov	r0, #65536
	bl	malloc(PLT)
	mov	r1, r5
	mov	r3, r0
	add	r0, sp, #8
	mov	r2, #65536
	str	r3, [sp, #8]
	strd	r5, r2, [sp, #12]
	bl	sigaltstack(PLT)
	ldr	r3, .L49+36
	mov	r2, r5
	add	r1, sp, #20
	movs	r0, #11
.LPIC27:
	add	r3, pc
	movs	r5, #4
	movt	r5, 2048
	str	r3, [sp, #20]
	str	r5, [sp, #152]
	bl	sigaction(PLT)
	movs	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L45
	bl	_Z4loadPV1N(PLT)
.L45:
	ldr	r1, .L49+40
	movs	r0, #6
.LPIC29:
	add	r1, pc
	bl	signal(PLT)
	ldr	r1, .L49+44
	movs	r0, #11
.LPIC30:
	add	r1, pc
	bl	signal(PLT)
	movs	r0, #0
	bl	_Z4loadPV1N(PLT)
	ldr	r0, .L49+48
.LPIC31:
	add	r0, pc
	bl	puts(PLT)
	movs	r0, #0
	add	sp, sp, #164
	@ sp needed
	pop	{r4, r5, pc}
.L48:
	movs	r1, #9
	bl	_Z4deepP1Ni(PLT)
	ldr	r1, .L49+52
	mov	r2, r0
	movs	r0, #2
.LPIC19:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L36
.L33:
	ldr	r1, .L49+56
	movs	r2, #5
	movs	r0, #2
.LPIC17:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L34
.L37:
	ldr	r0, .L49+60
.LPIC22:
	add	r0, pc
	bl	puts(PLT)
	b	.L38
.L39:
	ldr	r1, .L49+64
	movs	r0, #11
.LPIC24:
	add	r1, pc
	bl	signal(PLT)
	mov	r0, r4
	bl	_Z4loadPV1N(PLT)
	b	.L41
.L50:
	.align	2
.L49:
	.word	_ZL4telliP9siginfo_tPv-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC15+4)
	.word	.LC6-(.LPIC16+4)
	.word	.LANCHOR0-(.LPIC18+4)
	.word	.LC8-(.LPIC20+4)
	.word	.LANCHOR0-(.LPIC21+4)
	.word	.LANCHOR0-(.LPIC23+4)
	.word	.LANCHOR0-(.LPIC25+4)
	.word	.LC6-(.LPIC26+4)
	.word	_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_-(.LPIC27+4)
	.word	_ZL4lasti-(.LPIC29+4)
	.word	_ZZ4mainENUliE0_4_FUNEi-(.LPIC30+4)
	.word	.LC10-(.LPIC31+4)
	.word	.LC6-(.LPIC19+4)
	.word	.LC7-(.LPIC17+4)
	.word	.LC9-(.LPIC22+4)
	.word	_ZZ4mainENUliE_4_FUNEi-(.LPIC24+4)
	.fnend
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZL5count, %object
	.size	_ZL5count, 4
_ZL5count:
	.space	4
	.space	4
	.type	_ZL4back, %object
	.size	_ZL4back, 392
_ZL4back:
	.space	392
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
