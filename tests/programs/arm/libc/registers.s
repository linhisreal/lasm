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
	.file	"registers.cpp"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"%x \000"
	.align	2
.LC2:
	.ascii	"signal %d at %d float %g address %d stack %d mask %"
	.ascii	"d more %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4lookiP9siginfo_tPv, %function
_ZL4lookiP9siginfo_tPv:
	.fnstart
.LFB72:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	fp, r2, #104
	ldr	r3, [r2, #232]
	.pad #76
	sub	sp, sp, #76
	ldr	r4, [r2, #40]
	ldr	r9, .L9
	add	r5, sp, #72
	ldr	r8, .L9+4
	str	r0, [sp, #28]
	movw	r0, #20481
	movt	r0, 22086
	str	r4, [sp, #56]
	sub	r10, r3, r0
	ldr	r4, [r2, #44]
	ldr	r3, [r2, #92]
	clz	r10, r10
	str	r4, [sp, #60]
.LPIC1:
	add	r9, pc
	ldr	r4, [r2, #48]
	lsr	r10, r10, #5
	ldr	r7, [r2, #268]	@ unaligned
.LPIC0:
	add	r8, pc
	ldr	r6, [r2, #264]	@ unaligned
	ldr	r0, [r2, #84]
	str	r4, [sp, #64]
	ldr	r4, [r2, #52]
	str	r4, [sp, #68]
	add	r4, sp, #52
	ldr	r2, [r2, #36]
	strd	r0, r9, [sp, #32]
	mov	r9, r1
	strd	r6, [sp, #40]
	mov	r7, r3
	str	r2, [sp, #52]
.L2:
	ldr	r2, [r4], #4
	mov	r1, r8
	movs	r0, #2
	bl	__printf_chk(PLT)
	cmp	r4, r5
	bne	.L2
	ldr	r2, .L9+8
	mov	r1, r9
	ldr	r9, [sp, #36]
	mov	r3, r7
.LPIC2:
	add	r2, pc
	ldr	r0, [sp, #32]
	ldr	r4, [r1, #12]
	ldrd	r6, [sp, #40]
	ldr	r1, [r2]
	ldr	r2, .L9+12
	ldr	r2, [r9, r2]
	sub	r8, r3, r2
	subs	r3, r1, r0
	cmp	r3, #4096
	it	ge
	movge	r5, #0
	bge	.L3
	subs	r0, r0, r1
	cmp	r0, #4096
	ite	ge
	movge	r5, #0
	movlt	r5, #1
.L3:
	movs	r1, #10
	mov	r0, fp
	bl	sigismember(PLT)
	ldr	r1, .L9+16
	str	r0, [sp, #16]
	mov	r3, r8
.LPIC3:
	add	r1, pc
	ldr	r2, [sp, #28]
	movs	r0, #2
	strd	r6, [sp]
	str	r10, [sp, #20]
	strd	r4, r5, [sp, #8]
	bl	__printf_chk(PLT)
	ldr	r0, .L9+20
	movs	r1, #1
.LPIC4:
	add	r0, pc
	adds	r0, r0, #8
	bl	__longjmp_chk(PLT)
.L10:
	.align	2
.L9:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC1+4)
	.word	.LC1-(.LPIC0+4)
	.word	.LANCHOR0-(.LPIC2+4)
	.word	fault_at(GOT)
	.word	.LC2-(.LPIC3+4)
	.word	.LANCHOR0-(.LPIC4+4)
	.fnend
	.size	_ZL4lookiP9siginfo_tPv, .-_ZL4lookiP9siginfo_tPv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4halfPdiPi.constprop.0, %function
_ZL4halfPdiPi.constprop.0:
	.fnstart
.LFB75:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r1]
	add	r3, r0, #32
	vldr.64	d0, .L14
	vmov.f64	d6, #5.0e-1
.L12:
	vldmia.64	r0!, {d7}
	vmla.f64	d0, d7, d6
	cmp	r3, r0
	bne	.L12
	adds	r2, r2, #6
	str	r2, [r1]
	bx	lr
.L15:
	.align	3
.L14:
	.word	0
	.word	0
	.cantunwind
	.fnend
	.size	_ZL4halfPdiPi.constprop.0, .-_ZL4halfPdiPi.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"%g %d\012\000"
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
.LFB74:
	@ args = 0, pretend = 0, frame = 320
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	movs	r2, #136
	movs	r1, #0
	.pad #328
	sub	sp, sp, #328
	movs	r4, #4
	add	r0, sp, #192
	movs	r5, #0
	movt	r5, 16372
	bl	memset(PLT)
	ldr	r3, .L20
	movs	r2, #0
	add	r1, sp, #188
	str	r4, [sp, #320]
	movs	r0, #11
	add	r4, sp, #60
.LPIC5:
	add	r3, pc
	str	r3, [sp, #188]
	bl	sigaction(PLT)
	mov	r0, r4
	bl	sigemptyset(PLT)
	movs	r1, #10
	mov	r0, r4
	bl	sigaddset(PLT)
	movs	r2, #0
	mov	r1, r4
	mov	r0, r2
	bl	sigprocmask(PLT)
	ldr	r0, .L20+4
	add	r3, sp, #16
	movs	r1, #1
.LPIC6:
	add	r0, pc
	movs	r4, #0
	strd	r4, [sp, #16]
	str	r3, [r0], #8
	bl	__sigsetjmp(PLT)
	cbnz	r0, .L18
	.syntax unified
@ 133 "registers.cpp" 1
	vldr d3, [sp, #16]
 mov r1, #0x11
 mov r2, #0x22
 mvn r3, #3
vadd.f64 d3, d3, d3
 add r1, r1, #1
 mov r4, #16
 mov r5, #6
.globl fault_at
fault_at:
ldr r1, [r4]
mov r1, #0
 mov r2, #0
 mov r3, #0
 mov r4, #0
 mov r5, #0
 vsub.f64 d3, d3, d3

@ 0 "" 2
	.thumb
	.syntax unified
.L18:
	ldr	lr, .L20+8
	add	r6, sp, #24
	mov	ip, r6
	add	r4, sp, #12
.LPIC8:
	add	lr, pc
	movs	r5, #0
	str	r5, [sp, #12]
	ldmia	lr!, {r0, r1, r2, r3}
	stmia	ip!, {r0, r1, r2, r3}
	ldm	lr, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	mov	r1, r4
	mov	r0, r6
	bl	_ZL4halfPdiPi.constprop.0(PLT)
	vmov	r2, r3, d0
	ldr	r1, .L20+12
	ldr	r0, [r4]
	str	r0, [sp]
.LPIC9:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r0, r5
	add	sp, sp, #328
	@ sp needed
	pop	{r4, r5, r6, pc}
.L21:
	.align	2
.L20:
	.word	_ZL4lookiP9siginfo_tPv-(.LPIC5+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LANCHOR1-(.LPIC8+4)
	.word	.LC3-(.LPIC9+4)
	.fnend
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR1,. + 0
.LC0:
	.word	0
	.word	1072693248
	.word	0
	.word	1073741824
	.word	0
	.word	1074266112
	.word	0
	.word	1074790400
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZL5frame, %object
	.size	_ZL5frame, 4
_ZL5frame:
	.space	4
	.space	4
	.type	_ZL4back, %object
	.size	_ZL4back, 392
_ZL4back:
	.space	392
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
