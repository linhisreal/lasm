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
	.file	"alarms.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL2oni, %function
_ZL2oni:
	.fnstart
.LFB68:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.cantunwind
	.fnend
	.size	_ZL2oni, .-_ZL2oni
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%s: %d %d \000"
	.align	2
.LC1:
	.ascii	"signal %d\012\000"
	.align	2
.LC2:
	.ascii	"exit %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4tellPKci, %function
_ZL4tellPKci:
	.fnstart
.LFB69:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r3, #-1
	.pad #20
	sub	sp, sp, #20
	mov	r6, r0
	ldr	r7, .L7
	str	r3, [sp, #12]
	bl	__errno_location(PLT)
	movs	r2, #0
	mov	r5, r0
	str	r2, [r0]
	add	r1, sp, #12
	mov	r0, r4
.LPIC3:
	add	r7, pc
	bl	waitpid(PLT)
	subs	r3, r4, r0
	ldr	r1, .L7+4
	clz	r3, r3
	ldr	r5, [r5]
	mov	r2, r6
	lsrs	r3, r3, #5
.LPIC0:
	add	r1, pc
	movs	r0, #2
	str	r5, [sp]
	bl	__printf_chk(PLT)
	ldr	r0, [sp, #12]
	and	r2, r0, #127
	adds	r3, r2, #1
	sbfx	r3, r3, #1, #7
	cmp	r3, #0
	ble	.L4
	ldr	r1, .L7+8
	movs	r0, #2
.LPIC1:
	add	r1, pc
	bl	__printf_chk(PLT)
.L5:
	ldr	r3, .L7+12
	ldr	r3, [r7, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L4:
	ldr	r1, .L7+16
	ubfx	r2, r0, #8, #8
	movs	r0, #2
.LPIC2:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L5
.L8:
	.align	2
.L7:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC3+4)
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.word	stdout(GOT)
	.word	.LC2-(.LPIC2+4)
	.fnend
	.size	_ZL4tellPKci, .-_ZL4tellPKci
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"pause\000"
	.align	2
.LC4:
	.ascii	"handled\000"
	.align	2
.LC5:
	.ascii	"read\000"
	.align	2
.LC6:
	.ascii	"sigsuspend\000"
	.align	2
.LC7:
	.ascii	"grandchild\000"
	.align	2
.LC8:
	.ascii	"20\000"
	.align	2
.LC9:
	.ascii	"sleep\000"
	.align	2
.LC10:
	.ascii	"/bin/sleep\000"
	.align	2
.LC11:
	.ascii	"exec sleep\000"
	.align	2
.LC12:
	.ascii	"cat\000"
	.align	2
.LC13:
	.ascii	"/bin/cat\000"
	.align	2
.LC14:
	.ascii	"exec cat\000"
	.align	2
.LC15:
	.ascii	"trap 'echo trapped; exit 3' ALRM; sleep 0.1; echo l"
	.ascii	"ate\000"
	.align	2
.LC16:
	.ascii	"-c\000"
	.align	2
.LC17:
	.ascii	"sh\000"
	.align	2
.LC18:
	.ascii	"/bin/sh\000"
	.align	2
.LC19:
	.ascii	"exec sh\000"
	.align	2
.LC20:
	.ascii	"sleep 0.05; echo ignored\000"
	.align	2
.LC21:
	.ascii	"ignored\000"
	.align	2
.LC22:
	.ascii	"while :; do :; done\000"
	.align	2
.LC23:
	.ascii	"exec loop\000"
	.align	2
.LC24:
	.ascii	"not inherited\000"
	.align	2
.LC25:
	.ascii	"left %d\012\000"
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
.LFB70:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #148
	sub	sp, sp, #148
	add	r0, sp, #8
	bl	pipe(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L15
	mov	r1, r0
	ldr	r0, .L36
.LPIC4:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L26
	ldr	r0, .L36+4
	mov	r1, r4
.LPIC6:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r1, r0
	cmp	r0, #0
	beq	.L27
	ldr	r0, .L36+8
.LPIC7:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L28
	ldr	r0, .L36+12
	mov	r1, r4
.LPIC9:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r1, r0
	cmp	r0, #0
	beq	.L29
	ldr	r0, .L36+16
.LPIC10:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L30
.L16:
	ldr	r0, .L36+20
	mov	r1, r4
.LPIC14:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L31
.L17:
	ldr	r0, .L36+24
	mov	r1, r4
.LPIC17:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L32
.L18:
	ldr	r0, .L36+28
	mov	r1, r4
.LPIC22:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L33
.L19:
	ldr	r0, .L36+32
	mov	r1, r4
.LPIC27:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L34
.L20:
	ldr	r0, .L36+36
	mov	r1, r4
.LPIC32:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	movs	r0, #100
	bl	alarm(PLT)
	bl	fork(PLT)
	mov	r1, r0
	cmp	r0, #0
	beq	.L35
	ldr	r0, .L36+40
.LPIC33:
	add	r0, pc
	bl	_ZL4tellPKci(PLT)
	movs	r0, #0
	bl	alarm(PLT)
	ldr	r1, .L36+44
	mov	r2, r0
	movs	r0, #2
.LPIC34:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r0, #0
	add	sp, sp, #148
	@ sp needed
	pop	{r4, r5, pc}
.L29:
	bl	fork(PLT)
	cbz	r0, .L15
	add	r0, sp, #16
	bl	wait(PLT)
	ldr	r0, [sp, #16]
	and	r0, r0, #127
	bl	_exit(PLT)
.L26:
	ldr	r1, .L36+48
	movs	r0, #14
.LPIC5:
	add	r1, pc
	bl	signal(PLT)
.L15:
	movs	r1, #0
	movw	r0, #20000
	bl	ualarm(PLT)
	bl	pause(PLT)
	movs	r0, #7
	bl	_exit(PLT)
.L30:
	mov	r1, r0
	movw	r0, #20000
	bl	ualarm(PLT)
	ldr	r2, .L36+52
	ldr	r1, .L36+56
	mov	r3, r4
	ldr	r0, .L36+60
.LPIC11:
	add	r2, pc
.LPIC12:
	add	r1, pc
.LPIC13:
	add	r0, pc
	bl	execl(PLT)
	b	.L16
.L34:
	mov	r1, r0
	movw	r0, #20000
	bl	ualarm(PLT)
	ldr	r3, .L36+64
	ldr	r2, .L36+68
	ldr	r1, .L36+72
.LPIC28:
	add	r3, pc
	ldr	r0, .L36+76
.LPIC29:
	add	r2, pc
.LPIC30:
	add	r1, pc
	str	r4, [sp]
.LPIC31:
	add	r0, pc
	bl	execl(PLT)
	b	.L20
.L33:
	movs	r1, #1
	movs	r0, #14
	bl	signal(PLT)
	mov	r1, r4
	movw	r0, #20000
	bl	ualarm(PLT)
	ldr	r3, .L36+80
	ldr	r2, .L36+84
	ldr	r1, .L36+88
.LPIC23:
	add	r3, pc
	ldr	r0, .L36+92
.LPIC24:
	add	r2, pc
.LPIC25:
	add	r1, pc
	str	r4, [sp]
.LPIC26:
	add	r0, pc
	bl	execl(PLT)
	b	.L19
.L32:
	mov	r1, r0
	movw	r0, #20000
	bl	ualarm(PLT)
	ldr	r3, .L36+96
	ldr	r2, .L36+100
	ldr	r1, .L36+104
.LPIC18:
	add	r3, pc
	ldr	r0, .L36+108
.LPIC19:
	add	r2, pc
.LPIC20:
	add	r1, pc
	str	r4, [sp]
.LPIC21:
	add	r0, pc
	bl	execl(PLT)
	b	.L18
.L31:
	mov	r1, r4
	ldr	r0, [sp, #8]
	bl	dup2(PLT)
	mov	r1, r4
	movw	r0, #20000
	bl	ualarm(PLT)
	ldr	r1, .L36+112
	ldr	r0, .L36+116
	mov	r2, r4
.LPIC15:
	add	r1, pc
.LPIC16:
	add	r0, pc
	bl	execl(PLT)
	b	.L17
.L27:
	movw	r0, #20000
	bl	ualarm(PLT)
	ldr	r0, [sp, #8]
	movs	r2, #1
	add	r1, sp, #16
	bl	read(PLT)
	movs	r0, #7
	bl	_exit(PLT)
.L28:
	add	r5, sp, #16
	mov	r0, r5
	bl	sigemptyset(PLT)
	ldr	r1, .L36+120
	movs	r0, #14
.LPIC8:
	add	r1, pc
	bl	signal(PLT)
	mov	r1, r4
	movw	r0, #20000
	bl	ualarm(PLT)
	mov	r0, r5
	bl	sigsuspend(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	subs	r3, r0, #4
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bl	_exit(PLT)
.L35:
	bl	alarm(PLT)
	bl	_exit(PLT)
.L37:
	.align	2
.L36:
	.word	.LC3-(.LPIC4+4)
	.word	.LC4-(.LPIC6+4)
	.word	.LC5-(.LPIC7+4)
	.word	.LC6-(.LPIC9+4)
	.word	.LC7-(.LPIC10+4)
	.word	.LC11-(.LPIC14+4)
	.word	.LC14-(.LPIC17+4)
	.word	.LC19-(.LPIC22+4)
	.word	.LC21-(.LPIC27+4)
	.word	.LC23-(.LPIC32+4)
	.word	.LC24-(.LPIC33+4)
	.word	.LC25-(.LPIC34+4)
	.word	_ZL2oni-(.LPIC5+4)
	.word	.LC8-(.LPIC11+4)
	.word	.LC9-(.LPIC12+4)
	.word	.LC10-(.LPIC13+4)
	.word	.LC22-(.LPIC28+4)
	.word	.LC16-(.LPIC29+4)
	.word	.LC17-(.LPIC30+4)
	.word	.LC18-(.LPIC31+4)
	.word	.LC20-(.LPIC23+4)
	.word	.LC16-(.LPIC24+4)
	.word	.LC17-(.LPIC25+4)
	.word	.LC18-(.LPIC26+4)
	.word	.LC15-(.LPIC18+4)
	.word	.LC16-(.LPIC19+4)
	.word	.LC17-(.LPIC20+4)
	.word	.LC18-(.LPIC21+4)
	.word	.LC12-(.LPIC15+4)
	.word	.LC13-(.LPIC16+4)
	.word	_ZL2oni-(.LPIC8+4)
	.fnend
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
