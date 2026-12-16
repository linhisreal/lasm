# exit: 138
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
	.file	"arrivals.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4notei, %function
_ZL4notei:
	.fnstart
.LFB111:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
.LPIC0:
	add	r3, pc
	str	r0, [r3]
	ldr	r2, [r3, #4]
	adds	r2, r2, #1
	str	r2, [r3, #4]
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.cantunwind
	.fnend
	.size	_ZL4notei, .-_ZL4notei
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4telliP9siginfo_tPv, %function
_ZL4telliP9siginfo_tPv:
	.fnstart
.LFB112:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L7
	push	{r4}
.LPIC3:
	add	r3, pc
	ldrd	r4, r2, [r1, #8]
	str	r0, [r3]
	ldr	r0, [r1, #20]
	cmp	r2, #0
	ldr	r1, [r3, #4]
	ite	le
	movle	r2, #0
	movgt	r2, #1
	adds	r1, r1, #1
	str	r1, [r3, #4]
	str	r2, [r3, #8]
	str	r4, [r3, #12]
	ldr	r4, [sp], #4
	str	r0, [r3, #16]
	bx	lr
.L8:
	.align	2
.L7:
	.word	.LANCHOR0-(.LPIC3+4)
	.cantunwind
	.fnend
	.size	_ZL4telliP9siginfo_tPv, .-_ZL4telliP9siginfo_tPv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL3napi, %function
_ZL3napi:
	.fnstart
.LFB114:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	movw	r3, #16960
	movt	r3, 15
	.pad #16
	sub	sp, sp, #16
	vldr.64	d7, .L19	@ int
	mov	r4, sp
	movs	r2, #0
	mul	r0, r3, r0
	str	r2, [sp, #12]
	str	r0, [sp, #8]
	vstr.64	d7, [sp]	@ int
.L11:
	mov	r1, r4
	mov	r0, r4
	bl	__nanosleep64(PLT)
	cbnz	r0, .L18
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L18:
	bl	__errno_location(PLT)
	ldr	r3, [r0]
	cmp	r3, #4
	beq	.L11
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L20:
	.align	3
.L19:
	.word	0
	.word	0
	.fnend
	.size	_ZL3napi, .-_ZL3napi
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4pokev, %function
_ZL4pokev:
	.fnstart
.LFB117:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	movs	r0, #20
	bl	_ZL3napi(PLT)
	bl	getppid(PLT)
	movs	r1, #10
	pop	{r3, lr}
	b	kill(PLT)
	.fnend
	.size	_ZL4pokev, .-_ZL4pokev
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4slowv, %function
_ZL4slowv:
	.fnstart
.LFB120:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r0, #60
	push	{r3, lr}
	.save {r3, lr}
	bl	_ZL3napi(PLT)
	movs	r0, #4
	bl	_exit(PLT)
	.fnend
	.size	_ZL4slowv, .-_ZL4slowv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL2oniPFviEi, %function
_ZL2oniPFviEi:
	.fnstart
.LFB113:
	@ args = 0, pretend = 0, frame = 144
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r2
	sub	sp, sp, #144
	mov	r6, r0
	movs	r1, #0
	movs	r2, #136
	add	r0, sp, #8
	bl	memset(PLT)
	movs	r2, #0
	add	r1, sp, #4
	mov	r0, r6
	str	r5, [sp, #4]
	str	r4, [sp, #136]
	bl	sigaction(PLT)
	add	sp, sp, #144
	@ sp needed
	pop	{r4, r5, r6, pc}
	.cantunwind
	.fnend
	.size	_ZL2oniPFviEi, .-_ZL2oniPFviEi
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4stayv, %function
_ZL4stayv:
	.fnstart
.LFB127:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	movs	r2, #0
	ldr	r4, .L33
	ldr	r1, .L33+4
	movs	r0, #15
.LPIC10:
	add	r4, pc
.LPIC9:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	bl	getppid(PLT)
	movs	r1, #12
	bl	kill(PLT)
	ldr	r3, [r4, #4]
	cbnz	r3, .L28
.L29:
	bl	pause(PLT)
	ldr	r3, [r4, #4]
	cmp	r3, #0
	beq	.L29
.L28:
	ldr	r3, .L33+8
.LPIC12:
	add	r3, pc
	ldr	r0, [r3, #4]
	adds	r0, r0, #40
	bl	_exit(PLT)
.L34:
	.align	2
.L33:
	.word	.LANCHOR0-(.LPIC10+4)
	.word	_ZL4notei-(.LPIC9+4)
	.word	.LANCHOR0-(.LPIC12+4)
	.fnend
	.size	_ZL4stayv, .-_ZL4stayv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5guardPv, %function
_ZL5guardPv:
	.fnstart
.LFB131:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	.save {lr}
	.pad #12
	sub	sp, sp, #12
	add	r1, sp, #4
	bl	sigwait(PLT)
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.fnend
	.size	_ZL5guardPv, .-_ZL5guardPv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4leapi, %function
_ZL4leapi:
	.fnstart
.LFB123:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r1, r0
	ldr	r3, .L39
.LPIC13:
	add	r3, pc
	add	r0, r3, #24
	bl	__longjmp_chk(PLT)
.L40:
	.align	2
.L39:
	.word	.LANCHOR0-(.LPIC13+4)
	.cantunwind
	.fnend
	.size	_ZL4leapi, .-_ZL4leapi
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6workerPv, %function
_ZL6workerPv:
	.fnstart
.LFB130:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	movs	r1, #10
	ldr	r4, .L46
	mov	r5, r0
.LPIC14:
	add	r4, pc
	ldr	r0, [r4, #416]
	bl	pthread_kill(PLT)
	ldr	r3, [r4, #4]
	cmp	r3, #1
	bgt	.L42
.L43:
	movs	r0, #1
	bl	_ZL3napi(PLT)
	ldr	r3, [r4, #4]
	cmp	r3, #1
	ble	.L43
.L42:
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L47:
	.align	2
.L46:
	.word	.LANCHOR0-(.LPIC14+4)
	.fnend
	.size	_ZL6workerPv, .-_ZL6workerPv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4posti, %function
_ZL4posti:
	.fnstart
.LFB129:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	pthread_self(PLT)
	ldr	r3, .L50
	mov	r2, r0
.LPIC17:
	add	r3, pc
	add	r0, r3, #424
	str	r2, [r3, #420]
	str	r4, [r3]
	pop	{r4, lr}
	ldr	r2, [r3, #4]
	adds	r2, r2, #1
	str	r2, [r3, #4]
	b	sem_post(PLT)
.L51:
	.align	2
.L50:
	.word	.LANCHOR0-(.LPIC17+4)
	.cantunwind
	.fnend
	.size	_ZL4posti, .-_ZL4posti
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5endedi, %function
_ZL5endedi:
	.fnstart
.LFB116:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	mov	r4, r0
	.pad #12
	sub	sp, sp, #12
	add	r5, sp, #4
	b	.L53
.L55:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	cmp	r0, #4
	bne	.L60
.L53:
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
	bl	waitpid(PLT)
	cmp	r0, #0
	blt	.L55
	ldr	r0, [sp, #4]
	ands	r3, r0, #127
	ite	ne
	addne	r0, r3, #1000
	ubfxeq	r0, r0, #8, #8
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L60:
	rsbs	r0, r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.fnend
	.size	_ZL5endedi, .-_ZL5endedi
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5startPFvvE, %function
_ZL5startPFvvE:
	.fnstart
.LFB115:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r5, r0
	ldr	r3, .L64
	ldr	r2, .L64+4
.LPIC22:
	add	r3, pc
	ldr	r3, [r3, r2]
	ldr	r0, [r3]
	bl	fflush(PLT)
	bl	fork(PLT)
	cbnz	r0, .L61
	mov	r4, r0
	blx	r5
	mov	r0, r4
	bl	_exit(PLT)
.L61:
	pop	{r3, r4, r5, pc}
.L65:
	.align	2
.L64:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC22+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL5startPFvvE, .-_ZL5startPFvvE
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"jumps %d\000"
	.align	2
.LC1:
	.ascii	", children %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6leavesv, %function
_ZL6leavesv:
	.fnstart
.LFB124:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	movs	r2, #0
	ldr	r1, .L78
	.pad #12
	sub	sp, sp, #12
	movs	r0, #10
.LPIC23:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	ldr	r0, .L78+4
	movs	r1, #1
	movs	r3, #0
.LPIC24:
	add	r0, pc
	str	r3, [sp, #4]
	adds	r0, r0, #24
	bl	__sigsetjmp(PLT)
	cmp	r0, #99
	bgt	.L68
	ldr	r3, [sp, #4]
	cmp	r3, #59
	ble	.L77
.L68:
	ldr	r1, .L78+8
	movs	r0, #2
	ldr	r2, [sp, #4]
	movs	r4, #0
.LPIC26:
	add	r1, pc
	mov	r5, r4
	bl	__printf_chk(PLT)
	b	.L70
.L73:
	adds	r4, r4, #1
.L70:
	mov	r0, r5
	bl	wait(PLT)
	cmp	r0, #0
	bgt	.L73
	ldr	r1, .L78+12
	mov	r2, r4
	movs	r0, #2
.LPIC27:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r1, .L78+16
	movs	r2, #0
	movs	r0, #10
.LPIC28:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L77:
	ldr	r0, .L78+20
	ldr	r3, [sp, #4]
.LPIC25:
	add	r0, pc
	adds	r3, r3, #1
	str	r3, [sp, #4]
	bl	_ZL5startPFvvE(PLT)
	ldr	r3, [sp, #4]
	cmp	r3, #2
	ble	.L72
.L71:
	b	.L71
.L72:
	bl	pause(PLT)
	b	.L72
.L79:
	.align	2
.L78:
	.word	_ZL4leapi-(.LPIC23+4)
	.word	.LANCHOR0-(.LPIC24+4)
	.word	.LC0-(.LPIC26+4)
	.word	.LC1-(.LPIC27+4)
	.word	_ZL4notei-(.LPIC28+4)
	.word	_ZL4pokev-(.LPIC25+4)
	.fnend
	.size	_ZL6leavesv, .-_ZL6leavesv
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"end %d, count %d\000"
	.align	2
.LC3:
	.ascii	", pending %d\000"
	.align	2
.LC4:
	.ascii	", suspended %d %s, count %d\012\000"
	.align	2
.LC5:
	.ascii	"waited %d %d, user %d, count %d, end %d\012\000"
	.align	2
.LC6:
	.ascii	"nothing %d %s\012\000"
	.align	2
.LC7:
	.ascii	"sigwait %d %d, end %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6maskedv, %function
_ZL6maskedv:
	.fnstart
.LFB122:
	@ args = 0, pretend = 0, frame = 544
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r4, #0
	ldr	r5, .L82+8
	.pad #564
	sub	sp, sp, #564
	ldr	r8, .L82+12
	add	r7, sp, #48
.LPIC29:
	add	r5, pc
	mov	r0, r7
	add	fp, sp, #176
	bl	sigemptyset(PLT)
	movs	r1, #10
	mov	r0, r7
.LPIC30:
	add	r8, pc
	bl	sigaddset(PLT)
	mov	r2, fp
	mov	r1, r7
	movs	r0, #0
	bl	sigprocmask(PLT)
	mov	r0, r8
	str	r4, [r5, #4]
	bl	_ZL5startPFvvE(PLT)
	bl	_ZL5endedi(PLT)
	ldr	r1, .L82+16
	ldr	r3, [r5, #4]
	mov	r2, r0
.LPIC32:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	add	r6, sp, #304
	movs	r0, #5
	bl	_ZL3napi(PLT)
	mov	r0, r6
	bl	sigpending(PLT)
	mov	r0, r6
	movs	r1, #10
	bl	sigismember(PLT)
	ldr	r1, .L82+20
	mov	r2, r0
	movs	r0, #2
.LPIC33:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, fp
	bl	sigsuspend(PLT)
	mov	r6, r0
	bl	__errno_location(PLT)
	mov	r9, r0
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, [r5, #4]
	str	r1, [sp]
	mov	r3, r0
	ldr	r1, .L82+24
	mov	r2, r6
	movs	r0, #2
	add	r6, sp, #32
.LPIC35:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, r8
	bl	_ZL5startPFvvE(PLT)
	vldr.64	d7, .L82	@ int
	mov	r10, r0
	mov	r2, r6
	add	r1, sp, #432
	mov	r0, r7
	vstr.64	d7, [sp, #32]	@ int
	strd	r4, r4, [sp, #40]
	bl	__sigtimedwait64(PLT)
	ldr	r3, [sp, #444]
	ldr	r1, [sp, #440]
	sub	r3, r3, r10
	str	r0, [sp, #28]
	clz	r1, r1
	clz	r3, r3
	mov	r0, r10
	ldr	r10, [r5, #4]
	lsrs	r1, r1, #5
	lsrs	r3, r3, #5
	str	r1, [sp, #24]
	str	r3, [sp, #20]
	bl	_ZL5endedi(PLT)
	ldr	r2, [sp, #28]
	ldr	r1, [sp, #24]
	sub	r2, #10
	str	r1, [sp]
	clz	r2, r2
	ldr	r1, .L82+28
	ldr	r3, [sp, #20]
	strd	r10, r0, [sp, #4]
	lsrs	r2, r2, #5
.LPIC38:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r2, r6
	mov	r1, r4
	mov	r0, r7
	strd	r4, r4, [sp, #32]
	movw	r3, #16960
	movt	r3, 15
	str	r4, [sp, #44]
	str	r3, [sp, #40]
	bl	__sigtimedwait64(PLT)
	mov	r6, r0
	ldr	r0, [r9]
	bl	strerror(PLT)
	ldr	r1, .L82+32
	mov	r2, r6
	mov	r3, r0
.LPIC39:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r0, r8
	bl	_ZL5startPFvvE(PLT)
	add	r1, r5, #440
	mov	r3, r0
	mov	r0, r7
	mov	r7, r3
	bl	sigwait(PLT)
	ldr	r6, [r5, #440]
	mov	r2, r0
	mov	r0, r7
	mov	r5, r2
	sub	r6, #10
	bl	_ZL5endedi(PLT)
	clz	r6, r6
	ldr	r1, .L82+36
	mov	r2, r5
	str	r0, [sp]
	lsrs	r6, r6, #5
.LPIC43:
	add	r1, pc
	mov	r3, r6
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r2, r4
	mov	r1, fp
	movs	r0, #2
	bl	sigprocmask(PLT)
	add	sp, sp, #564
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L83:
	.align	3
.L82:
	.word	5
	.word	0
	.word	.LANCHOR0-(.LPIC29+4)
	.word	_ZL4pokev-(.LPIC30+4)
	.word	.LC2-(.LPIC32+4)
	.word	.LC3-(.LPIC33+4)
	.word	.LC4-(.LPIC35+4)
	.word	.LC5-(.LPIC38+4)
	.word	.LC6-(.LPIC39+4)
	.word	.LC7-(.LPIC43+4)
	.fnend
	.size	_ZL6maskedv, .-_ZL6maskedv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5outeri, %function
_ZL5outeri:
	.fnstart
.LFB125:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	cmp	r0, #10
	ldr	r4, .L90
.LPIC44:
	add	r4, pc
	str	r0, [r4]
	ldr	r3, [r4, #4]
	add	r3, r3, #1
	str	r3, [r4, #4]
	beq	.L88
	pop	{r4, pc}
.L88:
	bl	getpid(PLT)
	movs	r1, #12
	bl	kill(PLT)
	bl	fork(PLT)
	cbz	r0, .L89
	bl	_ZL5endedi(PLT)
	str	r0, [r4, #16]
	pop	{r4, pc}
.L89:
	movs	r0, #6
	bl	_exit(PLT)
.L91:
	.align	2
.L90:
	.word	.LANCHOR0-(.LPIC44+4)
	.fnend
	.size	_ZL5outeri, .-_ZL5outeri
	.section	.rodata.str1.4
	.align	2
.LC8:
	.ascii	"spin %d %d %d, end %d\012\000"
	.align	2
.LC9:
	.ascii	"pause %d %s, count %d, end %d\012\000"
	.align	2
.LC10:
	.ascii	"sleep %d %s, left %d, end %d\012\000"
	.align	2
.LC11:
	.ascii	"rest %d, end %d\012\000"
	.align	2
.LC12:
	.ascii	"read %d %s, end %d\012\000"
	.align	2
.LC13:
	.ascii	"x\000"
	.align	2
.LC14:
	.ascii	"restarted read %d %c, count %d, end %d\012\000"
	.align	2
.LC15:
	.ascii	"child %d %d, known %d, exited %d, status %d\000"
	.align	2
.LC16:
	.ascii	", end %d\012\000"
	.align	2
.LC17:
	.ascii	"child killed %d, status %d, end %d\012\000"
	.align	2
.LC18:
	.ascii	"nested %d, last %d, status %d, end %d\012\000"
	.align	2
.LC19:
	.ascii	"child caught it %d\012\000"
	.align	2
.LC20:
	.ascii	"nobody catches %d\012\000"
	.align	2
.LC21:
	.ascii	"in main %d\000"
	.align	2
.LC22:
	.ascii	", in the other %d\000"
	.align	2
.LC23:
	.ascii	", guard %d, count %d, end %d\012\000"
	.align	2
.LC24:
	.ascii	"exit 7\000"
	.align	2
.LC25:
	.ascii	"system %d\012\000"
	.align	2
.LC26:
	.ascii	"ignored end %d\012\000"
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
.LFB133:
	@ args = 0, pretend = 0, frame = 184
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #0
	ldr	r1, .L126
	vpush.64	{d8, d9}
	.vsave {d8, d9}
	movs	r0, #10
.LPIC48:
	add	r1, pc
	.pad #204
	sub	sp, sp, #204
	bl	_ZL2oniPFviEi(PLT)
	ldr	r0, .L126+4
	ldr	fp, .L126+8
	vmov.f64	d8, #1.0e+0
.LPIC49:
	add	r0, pc
	bl	_ZL5startPFvvE(PLT)
	ldr	r1, .L126+12
.LPIC65:
	add	fp, pc
.LPIC50:
	add	r1, pc
	ldr	r5, [r1, #4]
	cmp	r5, #0
	bne	.L108
	vmov.f64	d6, d8
	movs	r3, #1
	vmov.f64	d5, #3.0e+0
.L94:
	vdiv.f64	d7, d8, d5
	ldr	r2, [r1, #4]
	adds	r3, r3, #1
	rsb	r5, r5, r5, lsl #5
	add	r5, r5, r3
	vadd.f64	d8, d7, d6
	cmp	r2, #0
	beq	.L94
	cmp	r3, #1
	bls	.L109
	vmov.f64	d9, #1.0e+0
	movs	r2, #2
	movs	r6, #0
	vmov.f64	d5, #3.0e+0
	vmov.f64	d6, d9
.L95:
	vdiv.f64	d7, d9, d5
	rsb	r6, r6, r6, lsl #5
	add	r6, r6, r2
	adds	r2, r2, #1
	cmp	r3, r2
	vadd.f64	d9, d7, d6
	bcs	.L95
.L93:
	ldr	r4, .L126+16
	ldr	r10, .L126+20
.LPIC52:
	add	r4, pc
.LPIC55:
	add	r10, pc
	ldr	r7, [r4]
	bl	_ZL5endedi(PLT)
	vcmp.f64	d8, d9
	subs	r3, r5, r6
	ldr	r1, .L126+24
	clz	r3, r3
	str	r0, [sp, #4]
	movs	r0, #2
.LPIC53:
	add	r1, pc
	lsrs	r3, r3, #5
	vmrs	APSR_nzcv, FPSCR
	mov	r5, #0
	ite	eq
	moveq	r2, #1
	movne	r2, #0
	str	r2, [sp]
	sub	r2, r7, #10
	clz	r2, r2
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	mov	r0, r10
	str	r5, [r4, #4]
	bl	_ZL5startPFvvE(PLT)
	mov	r9, r0
	bl	pause(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	mov	r7, r0
	ldr	r0, [r0]
	bl	strerror(PLT)
	mov	r6, r0
	mov	r0, r9
	ldr	r9, [r4, #4]
	bl	_ZL5endedi(PLT)
	ldr	r1, .L126+28
	mov	r3, r6
	mov	r2, r8
.LPIC57:
	add	r1, pc
	strd	r9, r0, [sp]
	movs	r0, #2
	add	r6, sp, #56
	bl	__printf_chk(PLT)
	add	r9, sp, #40
	mov	r0, r10
	bl	_ZL5startPFvvE(PLT)
	mov	r1, r6
	mov	r8, r0
	mov	r0, r9
	movs	r2, #5
	movs	r3, #0
	str	r5, [sp, #52]
	strd	r2, [sp, #40]
	str	r5, [sp, #48]
	strd	r5, r5, [sp, #56]
	strd	r5, r5, [sp, #64]
	bl	__nanosleep64(PLT)
	str	r0, [sp, #20]
	ldr	r0, [r7]
	bl	strerror(PLT)
	mov	r3, r0
	mov	r0, r8
	mov	r8, r3
	ldr	r3, [sp, #56]
	ldr	r1, [sp, #60]
	subs	r3, r3, #4
	orrs	r3, r3, r1
	ite	eq
	moveq	r3, #1
	movne	r3, r5
	str	r3, [sp, #16]
	bl	_ZL5endedi(PLT)
	ldr	r1, .L126+32
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #20]
.LPIC59:
	add	r1, pc
	strd	r3, r0, [sp]
	mov	r3, r8
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r0, r10
	bl	_ZL5startPFvvE(PLT)
	mov	r8, r0
	movs	r0, #5
	bl	sleep(PLT)
	mov	r3, r0
	mov	r0, r8
	mov	r8, r3
	bl	_ZL5endedi(PLT)
	sub	r2, r8, #4
	ldr	r1, .L126+36
	cmp	r2, #1
	ite	hi
	movhi	r2, #0
	movls	r2, #1
.LPIC61:
	add	r1, pc
	mov	r3, r0
	add	r8, sp, #32
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r0, r8
	movs	r3, #45
	strb	r3, [sp, #31]
	bl	pipe(PLT)
	mov	r0, r10
	add	r10, sp, #31
	bl	_ZL5startPFvvE(PLT)
	movs	r2, #1
	mov	r1, r10
	str	r0, [sp, #16]
	ldr	r0, [sp, #32]
	bl	read(PLT)
	mov	r3, r0
	ldr	r0, [r7]
	mov	r7, r3
	bl	strerror(PLT)
	mov	r3, r0
	ldr	r0, [sp, #16]
	str	r3, [sp, #16]
	bl	_ZL5endedi(PLT)
	mov	r2, r7
	ldr	r1, .L126+40
	ldr	r7, .L126+44
	ldr	r3, [sp, #16]
.LPIC63:
	add	r1, pc
	str	r0, [sp]
.LPIC64:
	add	r7, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r2, #268435456
	mov	r1, r7
	movs	r0, #10
	bl	_ZL2oniPFviEi(PLT)
	ldr	r3, .L126+48
	ldr	r3, [fp, r3]
	str	r3, [sp, #16]
	ldr	r0, [r3]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	fp, r0
	cmp	r0, #0
	beq	.L124
	mov	r1, r10
	movs	r2, #1
	ldr	r0, [sp, #32]
	str	r5, [r4, #4]
	bl	read(PLT)
	ldr	r2, [r4, #4]
	mov	r10, r0
	mov	r0, fp
	str	r2, [sp, #20]
	ldrb	fp, [sp, #31]	@ zero_extendqisi2
	bl	_ZL5endedi(PLT)
	ldr	r1, .L126+52
	ldr	r2, [sp, #20]
	mov	r3, fp
	strd	r2, r0, [sp]
.LPIC69:
	add	r1, pc
	mov	r2, r10
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r2, r5
	mov	r1, r7
	movs	r0, #10
	bl	_ZL2oniPFviEi(PLT)
	ldr	r7, .L126+56
	mov	r1, r5
	movs	r2, #136
	add	r0, sp, #60
.LPIC73:
	add	r7, pc
	bl	memset(PLT)
	ldr	r3, .L126+60
	mov	r2, r5
	mov	r1, r6
	movs	r0, #17
.LPIC71:
	add	r3, pc
	str	r3, [sp, #56]
	movs	r3, #4
	str	r3, [sp, #188]
	bl	sigaction(PLT)
	mov	r0, r7
	str	r5, [r4, #4]
	bl	_ZL5startPFvvE(PLT)
	mov	r5, r0
	bl	pause(PLT)
	ldr	r2, [r4]
	ldr	r3, [r4, #4]
	movs	r0, #2
	ldr	r1, [r4, #8]
	sub	r2, #17
	str	r1, [sp]
	clz	r2, r2
	ldr	r1, [r4, #12]
	lsrs	r2, r2, #5
	sub	r1, #1
	clz	r1, r1
	lsrs	r1, r1, #5
	str	r1, [sp, #4]
	ldr	r1, [r4, #16]
	str	r1, [sp, #8]
	ldr	r1, .L126+64
.LPIC79:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, r5
	bl	_ZL5endedi(PLT)
	ldr	r1, .L126+68
	mov	r2, r0
	movs	r0, #2
.LPIC80:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, r7
	bl	_ZL5startPFvvE(PLT)
	movs	r1, #15
	mov	r5, r0
	bl	kill(PLT)
	ldr	r3, [r4, #4]
	cmp	r3, #1
	bgt	.L97
.L98:
	bl	pause(PLT)
	ldr	r3, [r4, #4]
	cmp	r3, #1
	ble	.L98
.L97:
	ldr	r4, .L126+72
	mov	r0, r5
.LPIC84:
	add	r4, pc
	ldr	r5, [r4, #12]
	ldr	r7, [r4, #16]
	bl	_ZL5endedi(PLT)
	sub	r2, r5, #2
	ldr	r1, .L126+76
	clz	r2, r2
	ldr	r5, .L126+80
	mov	r3, r7
.LPIC86:
	add	r1, pc
	lsrs	r2, r2, #5
	str	r0, [sp]
	movs	r0, #2
.LPIC87:
	add	r5, pc
	bl	__printf_chk(PLT)
	movs	r1, #0
	movs	r0, #17
	bl	signal(PLT)
	bl	_ZL6maskedv(PLT)
	bl	_ZL6leavesv(PLT)
	mov	r1, r5
	movs	r2, #0
	movs	r0, #10
	bl	_ZL2oniPFviEi(PLT)
	mov	r1, r5
	movs	r2, #0
	movs	r0, #12
	bl	_ZL2oniPFviEi(PLT)
	ldr	r0, .L126+84
	movs	r3, #0
	str	r3, [r4, #4]
.LPIC90:
	add	r0, pc
	bl	_ZL5startPFvvE(PLT)
	ldr	r3, [r4, #4]
	mov	r5, r0
	cmp	r3, #1
	bgt	.L99
.L100:
	bl	pause(PLT)
	ldr	r3, [r4, #4]
	cmp	r3, #1
	ble	.L100
.L99:
	movs	r0, #1
	bl	_ZL3napi(PLT)
	mov	r0, r5
	ldr	r5, .L126+88
.LPIC93:
	add	r5, pc
	ldr	r4, [r5, #4]
	ldr	r7, [r5]
	ldr	r10, [r5, #16]
	bl	_ZL5endedi(PLT)
	sub	r3, r7, #12
	ldr	r1, .L126+92
	clz	r3, r3
	mov	r2, r4
.LPIC96:
	add	r1, pc
	strd	r10, r0, [sp]
	lsrs	r3, r3, #5
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r1, .L126+96
	movs	r2, #0
	movs	r0, #12
.LPIC97:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	ldr	r0, .L126+100
	movs	r3, #0
	str	r3, [r5, #4]
.LPIC99:
	add	r0, pc
	bl	_ZL5startPFvvE(PLT)
	ldr	r3, [r5, #4]
	mov	r4, r0
	cbnz	r3, .L101
.L102:
	bl	pause(PLT)
	ldr	r3, [r5, #4]
	cmp	r3, #0
	beq	.L102
.L101:
	movs	r1, #15
	mov	r0, r4
	bl	kill(PLT)
	mov	r0, r4
	bl	_ZL5endedi(PLT)
	ldr	r1, .L126+104
	ldr	r5, .L126+108
	mov	r2, r0
.LPIC102:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
.LPIC103:
	add	r5, pc
	ldr	r0, .L126+112
	movs	r3, #0
.LPIC104:
	add	r0, pc
	str	r3, [r5, #4]
	bl	_ZL5startPFvvE(PLT)
	ldr	r3, [r5, #4]
	mov	r4, r0
	cbnz	r3, .L103
.L104:
	bl	pause(PLT)
	ldr	r3, [r5, #4]
	cmp	r3, #0
	beq	.L104
.L103:
	movs	r1, #9
	mov	r0, r4
	bl	kill(PLT)
	mov	r0, r4
	bl	_ZL5endedi(PLT)
	ldr	r4, .L126+116
	ldr	r1, .L126+120
	sub	r2, r0, #1000
.LPIC108:
	add	r4, pc
	movs	r0, #2
.LPIC107:
	add	r1, pc
	add	r5, r4, #424
	bl	__printf_chk(PLT)
	movs	r2, #0
	mov	r1, r2
	mov	r0, r5
	bl	sem_init(PLT)
	bl	pthread_self(PLT)
	ldr	r1, .L126+124
	mov	r2, #268435456
	str	r0, [r4, #416]
.LPIC110:
	add	r1, pc
	movs	r0, #10
	bl	_ZL2oniPFviEi(PLT)
	ldr	r2, .L126+128
	movs	r3, #0
	mov	r0, r8
.LPIC112:
	add	r2, pc
	mov	r1, r3
	str	r3, [r4, #4]
	bl	pthread_create(PLT)
.L105:
	mov	r0, r5
	bl	sem_wait(PLT)
	cmp	r0, #0
	bne	.L105
	ldr	r3, [r4, #420]
	sub	r7, r5, #424
	ldr	r2, [r4, #416]
	movs	r0, #2
	ldr	r1, .L126+132
	subs	r2, r2, r3
	clz	r2, r2
.LPIC116:
	add	r1, pc
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	ldr	r0, [sp, #32]
	movs	r1, #10
	bl	pthread_kill(PLT)
.L106:
	mov	r0, r5
	bl	sem_wait(PLT)
	mov	r4, r0
	cmp	r0, #0
	bne	.L106
	ldr	r3, [r7, #420]
	movs	r0, #2
	ldr	r2, [sp, #32]
	ldr	r1, .L126+136
	subs	r2, r2, r3
	clz	r2, r2
.LPIC119:
	add	r1, pc
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	mov	r1, r4
	ldr	r0, [sp, #32]
	bl	pthread_join(PLT)
	mov	r0, r6
	bl	sigemptyset(PLT)
	movs	r1, #10
	mov	r0, r6
	bl	sigaddset(PLT)
	mov	r2, r4
	mov	r1, r6
	mov	r0, r4
	bl	pthread_sigmask(PLT)
	mov	r0, r8
	ldr	r2, .L126+140
	mov	r3, r6
	ldr	r8, .L126+144
	mov	r1, r4
.LPIC120:
	add	r2, pc
.LPIC121:
	add	r8, pc
	bl	pthread_create(PLT)
	mov	r0, r8
	bl	_ZL5startPFvvE(PLT)
	mov	r1, r9
	mov	r5, r0
	ldr	r0, [sp, #32]
	bl	pthread_join(PLT)
	ldr	r3, [sp, #40]
	mov	r0, r5
	ldr	r9, [r7, #4]
	sub	r5, r3, #10
	bl	_ZL5endedi(PLT)
	clz	r5, r5
	ldr	r1, .L126+148
	mov	r3, r9
	str	r0, [sp]
	lsrs	r5, r5, #5
.LPIC123:
	add	r1, pc
	mov	r2, r5
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r2, r4
	mov	r1, r6
	movs	r0, #1
	bl	pthread_sigmask(PLT)
	ldr	r1, .L126+152
	mov	r2, r4
	movs	r0, #17
.LPIC124:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	ldr	r0, .L126+156
	str	r4, [r7, #4]
.LPIC126:
	add	r0, pc
	bl	system(PLT)
	ldr	r1, .L126+160
	asrs	r2, r0, #8
	movs	r0, #2
.LPIC127:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r1, r4
	movs	r0, #17
	bl	signal(PLT)
	movs	r1, #1
	movs	r0, #10
	bl	signal(PLT)
	mov	r0, r8
	bl	_ZL5startPFvvE(PLT)
	bl	_ZL5endedi(PLT)
	ldr	r1, .L126+164
	mov	r2, r0
	movs	r0, #2
.LPIC129:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r1, r4
	movs	r0, #10
	bl	signal(PLT)
	ldr	r3, [sp, #16]
	ldr	r0, [r3]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cbz	r0, .L125
.L107:
	b	.L107
.L125:
	bl	getppid(PLT)
	movs	r1, #10
	bl	kill(PLT)
	mov	r0, r4
	bl	_exit(PLT)
.L108:
	movs	r5, #0
	vmov.f64	d9, d8
	mov	r6, r5
	b	.L93
.L109:
	movs	r6, #0
	vmov.f64	d9, #1.0e+0
	b	.L93
.L124:
	movs	r0, #20
	bl	_ZL3napi(PLT)
	bl	getppid(PLT)
	movs	r1, #10
	bl	kill(PLT)
	movs	r0, #20
	bl	_ZL3napi(PLT)
	ldr	r1, .L126+168
	ldr	r0, [sp, #36]
	movs	r2, #1
.LPIC66:
	add	r1, pc
	bl	write(PLT)
	movs	r0, #3
	bl	_exit(PLT)
.L127:
	.align	2
.L126:
	.word	_ZL4notei-(.LPIC48+4)
	.word	_ZL4pokev-(.LPIC49+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC65+4)
	.word	.LANCHOR0-(.LPIC50+4)
	.word	.LANCHOR0-(.LPIC52+4)
	.word	_ZL4pokev-(.LPIC55+4)
	.word	.LC8-(.LPIC53+4)
	.word	.LC9-(.LPIC57+4)
	.word	.LC10-(.LPIC59+4)
	.word	.LC11-(.LPIC61+4)
	.word	.LC12-(.LPIC63+4)
	.word	_ZL4notei-(.LPIC64+4)
	.word	stdout(GOT)
	.word	.LC14-(.LPIC69+4)
	.word	_ZL4slowv-(.LPIC73+4)
	.word	_ZL4telliP9siginfo_tPv-(.LPIC71+4)
	.word	.LC15-(.LPIC79+4)
	.word	.LC16-(.LPIC80+4)
	.word	.LANCHOR0-(.LPIC84+4)
	.word	.LC17-(.LPIC86+4)
	.word	_ZL5outeri-(.LPIC87+4)
	.word	_ZL4pokev-(.LPIC90+4)
	.word	.LANCHOR0-(.LPIC93+4)
	.word	.LC18-(.LPIC96+4)
	.word	_ZL4notei-(.LPIC97+4)
	.word	_ZL4stayv-(.LPIC99+4)
	.word	.LC19-(.LPIC102+4)
	.word	.LANCHOR0-(.LPIC103+4)
	.word	_ZL4stayv-(.LPIC104+4)
	.word	.LANCHOR0-(.LPIC108+4)
	.word	.LC20-(.LPIC107+4)
	.word	_ZL4posti-(.LPIC110+4)
	.word	_ZL6workerPv-(.LPIC112+4)
	.word	.LC21-(.LPIC116+4)
	.word	.LC22-(.LPIC119+4)
	.word	_ZL5guardPv-(.LPIC120+4)
	.word	_ZL4pokev-(.LPIC121+4)
	.word	.LC23-(.LPIC123+4)
	.word	_ZL4notei-(.LPIC124+4)
	.word	.LC24-(.LPIC126+4)
	.word	.LC25-(.LPIC127+4)
	.word	.LC26-(.LPIC129+4)
	.word	.LC13-(.LPIC66+4)
	.fnend
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZL4last, %object
	.size	_ZL4last, 4
_ZL4last:
	.space	4
	.type	_ZL5count, %object
	.size	_ZL5count, 4
_ZL5count:
	.space	4
	.type	_ZL12sender_known, %object
	.size	_ZL12sender_known, 4
_ZL12sender_known:
	.space	4
	.type	_ZL4code, %object
	.size	_ZL4code, 4
_ZL4code:
	.space	4
	.type	_ZL6status, %object
	.size	_ZL6status, 4
_ZL6status:
	.space	4
	.space	4
	.type	_ZL4back, %object
	.size	_ZL4back, 392
_ZL4back:
	.space	392
	.type	_ZL11main_thread, %object
	.size	_ZL11main_thread, 4
_ZL11main_thread:
	.space	4
	.type	_ZL4took, %object
	.size	_ZL4took, 4
_ZL4took:
	.space	4
	.type	_ZL5ready, %object
	.size	_ZL5ready, 16
_ZL5ready:
	.space	16
	.type	_ZL6target, %object
	.size	_ZL6target, 4
_ZL6target:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
