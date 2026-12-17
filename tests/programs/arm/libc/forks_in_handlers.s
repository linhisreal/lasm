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
	.file	"forks_in_handlers.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5endedi, %function
_ZL5endedi:
	.fnstart
.LFB109:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	mov	r4, r0
	.pad #12
	sub	sp, sp, #12
	add	r5, sp, #4
	b	.L2
.L4:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	cmp	r0, #4
	bne	.L10
.L2:
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
	bl	waitpid(PLT)
	cmp	r0, #0
	blt	.L4
	ldr	r0, [sp, #4]
	ands	r3, r0, #127
	ite	ne
	addne	r0, r3, #1000
	ubfxeq	r0, r0, #8, #8
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L10:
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
	.type	_ZL6splitsi, %function
_ZL6splitsi:
	.fnstart
.LFB110:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	ldr	r5, .L15
	ldr	r6, .L15+4
	bl	__errno_location(PLT)
.LPIC0:
	add	r5, pc
	ldr	r3, .L15+8
.LPIC2:
	add	r6, pc
	ldr	r7, [r0]
	mov	r4, r0
	ldr	r2, [r5]
	adds	r2, r2, #1
	str	r2, [r5]
	ldr	r3, [r6, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	bl	fork(PLT)
	cbnz	r0, .L12
	ldr	r3, [r5, #4]
	str	r7, [r4]
	adds	r3, r3, #1
	str	r3, [r5, #4]
	pop	{r3, r4, r5, r6, r7, pc}
.L12:
	bl	_ZL5endedi(PLT)
	str	r7, [r4]
	str	r0, [r5, #8]
	pop	{r3, r4, r5, r6, r7, pc}
.L16:
	.align	2
.L15:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL6splitsi, .-_ZL6splitsi
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL2oniPFviEi, %function
_ZL2oniPFviEi:
	.fnstart
.LFB107:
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
	.type	_ZL3napi, %function
_ZL3napi:
	.fnstart
.LFB108:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	movw	r3, #16960
	movt	r3, 15
	.pad #16
	sub	sp, sp, #16
	vldr.64	d7, .L29	@ int
	mov	r4, sp
	movs	r2, #0
	mul	r0, r3, r0
	str	r2, [sp, #12]
	str	r0, [sp, #8]
	vstr.64	d7, [sp]	@ int
.L21:
	mov	r1, r4
	mov	r0, r4
	bl	__nanosleep64(PLT)
	cbnz	r0, .L28
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L28:
	bl	__errno_location(PLT)
	ldr	r3, [r0]
	cmp	r3, #4
	beq	.L21
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L30:
	.align	3
.L29:
	.word	0
	.word	0
	.fnend
	.size	_ZL3napi, .-_ZL3napi
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"middle %d %d, waited %d, depth %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6withini, %function
_ZL6withini:
	.fnstart
.LFB115:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.save {r4, r5, r6, r7, lr}
	cmp	r0, #10
	ldr	r4, .L47
	ldr	r5, .L47+4
	.pad #12
	sub	sp, sp, #12
.LPIC6:
	add	r4, pc
.LPIC14:
	add	r5, pc
	ldr	r7, [r4, #12]
	ldr	r3, [r4, #12]
	add	r3, r3, #1
	str	r3, [r4, #12]
	beq	.L46
	movs	r3, #1
	str	r3, [r4, #16]
	bl	_ZL6splitsi(PLT)
.L37:
	ldr	r2, .L47+8
.LPIC16:
	add	r2, pc
	ldr	r3, [r2, #12]
	subs	r3, r3, #1
	str	r3, [r2, #12]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L46:
	bl	fork(PLT)
	mov	r6, r0
	cbnz	r0, .L45
	b	.L33
.L34:
	movs	r0, #5
	bl	_ZL3napi(PLT)
.L45:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	beq	.L34
	mov	r0, r6
	bl	_ZL5endedi(PLT)
	ldr	r3, .L47+12
.LPIC11:
	add	r3, pc
	ldr	r3, [r3, #4]
	cbz	r3, .L36
	cmn	r0, #10
	ite	ne
	movne	r0, #0
	moveq	r0, #1
.L36:
	ldr	r4, .L47+16
	mov	r3, r7
	str	r0, [sp]
	movs	r2, #1
.LPIC12:
	add	r4, pc
	ldr	r1, .L47+20
.LPIC13:
	add	r1, pc
	ldr	r0, [r4, #12]
	str	r0, [sp, #4]
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r3, .L47+24
	ldr	r3, [r5, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	b	.L37
.L33:
	bl	getppid(PLT)
	movs	r1, #12
	bl	kill(PLT)
	mov	r0, r6
	bl	_exit(PLT)
.L48:
	.align	2
.L47:
	.word	.LANCHOR0-(.LPIC6+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC16+4)
	.word	.LANCHOR0-(.LPIC11+4)
	.word	.LANCHOR0-(.LPIC12+4)
	.word	.LC0-(.LPIC13+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL6withini, .-_ZL6withini
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	", in the child\000"
	.align	2
.LC2:
	.ascii	", child %d, end %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4donev, %function
_ZL4donev:
	.fnstart
.LFB112:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	ldr	r4, .L53
	ldr	r5, .L53+4
.LPIC18:
	add	r4, pc
.LPIC20:
	add	r5, pc
	ldr	r3, [r4, #4]
	cbnz	r3, .L52
	ldr	r0, [r4, #20]
	ldr	r4, [r4, #8]
	bl	_ZL5endedi(PLT)
	ldr	r1, .L53+8
	mov	r3, r0
	mov	r2, r4
	movs	r0, #2
	pop	{r4, r5, r6, lr}
.LPIC24:
	add	r1, pc
	b	__printf_chk(PLT)
.L52:
	ldr	r0, .L53+12
.LPIC19:
	add	r0, pc
	bl	puts(PLT)
	ldr	r3, .L53+16
	ldr	r3, [r5, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	ldr	r0, [r4, #4]
	adds	r0, r0, #30
	bl	_exit(PLT)
.L54:
	.align	2
.L53:
	.word	.LANCHOR0-(.LPIC18+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC20+4)
	.word	.LC2-(.LPIC24+4)
	.word	.LC1-(.LPIC19+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL4donev, .-_ZL4donev
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5inneri, %function
_ZL5inneri:
	.fnstart
.LFB118:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	_ZL6splitsi(PLT)
	ldr	r0, .L59
.LPIC25:
	add	r0, pc
	ldr	r3, [r0, #4]
	cbnz	r3, .L58
	pop	{r3, pc}
.L58:
	movs	r1, #6
	adds	r0, r0, #24
	bl	__longjmp_chk(PLT)
.L60:
	.align	2
.L59:
	.word	.LANCHOR0-(.LPIC25+4)
	.fnend
	.size	_ZL5inneri, .-_ZL5inneri
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5leapsi, %function
_ZL5leapsi:
	.fnstart
.LFB117:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	_ZL6splitsi(PLT)
	ldr	r0, .L65
.LPIC27:
	add	r0, pc
	ldr	r3, [r0, #4]
	cbnz	r3, .L64
	pop	{r3, pc}
.L64:
	movs	r1, #5
	add	r0, r0, #416
	bl	__longjmp_chk(PLT)
.L66:
	.align	2
.L65:
	.word	.LANCHOR0-(.LPIC27+4)
	.fnend
	.size	_ZL5leapsi, .-_ZL5leapsi
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4pokeiii.constprop.0, %function
_ZL4pokeiii.constprop.0:
	.fnstart
.LFB129:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	movs	r2, #0
	ldr	r5, .L71
	ldr	r3, .L71+4
	mov	r7, r0
.LPIC29:
	add	r5, pc
	mov	r6, r1
.LPIC30:
	add	r3, pc
	str	r2, [r5]
	ldr	r2, .L71+8
	ldr	r3, [r3, r2]
	ldr	r0, [r3]
	bl	fflush(PLT)
	bl	fork(PLT)
	str	r0, [r5, #20]
	cbz	r0, .L70
	pop	{r3, r4, r5, r6, r7, pc}
.L70:
	mov	r4, r0
	movs	r0, #20
	bl	_ZL3napi(PLT)
	bl	getppid(PLT)
	mov	r1, r7
	bl	kill(PLT)
	mov	r0, r6
	bl	_ZL3napi(PLT)
	mov	r0, r4
	bl	_exit(PLT)
.L72:
	.align	2
.L71:
	.word	.LANCHOR0-(.LPIC29+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC30+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL4pokeiii.constprop.0, .-_ZL4pokeiii.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"leaped %d, masked %d\000"
	.align	2
.LC4:
	.ascii	"out again\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6leavesv, %function
_ZL6leavesv:
	.fnstart
.LFB120:
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	movs	r2, #0
	ldr	r1, .L80
	.pad #132
	sub	sp, sp, #132
	movs	r0, #10
.LPIC32:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	ldr	r0, .L80+4
	movs	r1, #1
.LPIC33:
	add	r0, pc
	add	r0, r0, #416
	bl	__sigsetjmp(PLT)
	mov	r4, r0
	cbz	r0, .L79
.L75:
	mov	r5, sp
	movs	r1, #0
	mov	r2, r5
	mov	r0, r1
	bl	sigprocmask(PLT)
	movs	r1, #10
	mov	r0, r5
	bl	sigismember(PLT)
	ldr	r1, .L80+8
	mov	r3, r0
	mov	r2, r4
.LPIC35:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r4, .L80+12
	bl	_ZL4donev(PLT)
	ldr	r1, .L80+16
	movs	r2, #0
	movs	r0, #10
.LPIC36:
	add	r1, pc
.LPIC38:
	add	r4, pc
	bl	_ZL2oniPFviEi(PLT)
	ldr	r1, .L80+20
	movs	r2, #0
	movs	r0, #12
.LPIC37:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	movs	r1, #0
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
	ldr	r5, [r4, #20]
	bl	pause(PLT)
	ldr	r1, .L80+24
	movs	r0, #2
	str	r5, [r4, #20]
.LPIC40:
	add	r1, pc
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	add	sp, sp, #132
	@ sp needed
	pop	{r4, r5, pc}
.L79:
	mov	r1, r0
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
	ldr	r2, .L80+28
.LPIC34:
	add	r2, pc
.L76:
	ldr	r3, [r2]
	cmp	r3, #0
	beq	.L76
	b	.L75
.L81:
	.align	2
.L80:
	.word	_ZL5leapsi-(.LPIC32+4)
	.word	.LANCHOR0-(.LPIC33+4)
	.word	.LC3-(.LPIC35+4)
	.word	.LANCHOR0-(.LPIC38+4)
	.word	_ZL5outeri-(.LPIC36+4)
	.word	_ZL5inneri-(.LPIC37+4)
	.word	.LC4-(.LPIC40+4)
	.word	.LANCHOR0-(.LPIC34+4)
	.fnend
	.size	_ZL6leavesv, .-_ZL6leavesv
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"between %d %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5outeri, %function
_ZL5outeri:
	.fnstart
.LFB119:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	movs	r1, #1
	ldr	r0, .L92
	.pad #20
	sub	sp, sp, #20
	ldr	r2, .L92+4
.LPIC41:
	add	r0, pc
	movs	r3, #77
	adds	r0, r0, #24
.LPIC45:
	add	r2, pc
	str	r3, [sp, #12]
	str	r2, [sp, #4]
	bl	__sigsetjmp(PLT)
	mov	r5, r0
	cbz	r0, .L91
.L88:
	ldr	r1, .L92+8
	mov	r2, r5
	ldr	r3, [sp, #12]
	movs	r0, #2
.LPIC42:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r3, .L92+12
	ldr	r2, [sp, #4]
	ldr	r3, [r2, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L91:
	ldr	r4, .L92+16
	mov	r1, r0
	movs	r0, #12
.LPIC43:
	add	r4, pc
	bl	_ZL4pokeiii.constprop.0(PLT)
	b	.L86
.L87:
	bl	pause(PLT)
.L86:
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L87
	ldr	r0, [r4, #20]
	bl	_ZL5endedi(PLT)
	b	.L88
.L93:
	.align	2
.L92:
	.word	.LANCHOR0-(.LPIC41+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC45+4)
	.word	.LC5-(.LPIC42+4)
	.word	stdout(GOT)
	.word	.LANCHOR0-(.LPIC43+4)
	.fnend
	.size	_ZL5outeri, .-_ZL5outeri
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"thread %d %d\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5worksPv, %function
_ZL5worksPv:
	.fnstart
.LFB122:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mrc	p15, 0, r5, c13, c0, 3	@ load_tp_hard
	ldr	r8, .L101+4
	ldr	r6, .L101
	mov	r4, r0
.LPIC46:
	add	r8, pc
	movs	r1, #0
	movs	r0, #12
	movs	r3, #8
	str	r3, [r6, r5]
	bl	_ZL4pokeiii.constprop.0(PLT)
	ldr	r3, [r8]
	cbnz	r3, .L97
	mov	r1, r3
	mov	r2, r3
	mov	ip, r3
.L96:
	ldr	r7, [r8]
	adds	lr, r3, #1
	mov	r0, r3
	mov	r3, lr
	mov	lr, r1
	adc	r1, r1, #0
	adds	r2, r3, r2
	adc	ip, r1, ip
	cmp	r7, #0
	beq	.L96
	adds	r0, r0, #2
	adc	lr, lr, #0
	mul	r1, r0, r1
	mla	r1, r3, lr, r1
	umull	r0, r3, r0, r3
	add	r1, r1, r3
	lsrs	r0, r0, #1
	orr	r0, r0, r1, lsl #31
	lsrs	r1, r1, #1
	cmp	r1, ip
	it	eq
	cmpeq	r0, r2
	ite	eq
	moveq	r3, #1
	movne	r3, #0
.L95:
	ldr	r1, .L101+8
	movs	r0, #2
	ldr	r2, [r6, r5]
.LPIC48:
	add	r1, pc
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L97:
	movs	r3, #1
	b	.L95
.L102:
	.align	2
.L101:
	.word	.LANCHOR1(tpoff)
	.word	.LANCHOR0-(.LPIC46+4)
	.word	.LC6-(.LPIC48+4)
	.fnend
	.size	_ZL5worksPv, .-_ZL5worksPv
	.section	.rodata.str1.4
	.align	2
.LC7:
	.ascii	"spin %d %d %d\000"
	.align	2
.LC8:
	.ascii	"pause %d %s\000"
	.align	2
.LC9:
	.ascii	"sleep %d %s, left %d\000"
	.align	2
.LC10:
	.ascii	"read %d %s\000"
	.align	2
.LC11:
	.ascii	"write %d\000"
	.align	2
.LC12:
	.ascii	"xy\000"
	.align	2
.LC13:
	.ascii	"restarted read %d %c, count %d\000"
	.align	2
.LC14:
	.ascii	"restarted wait %d %s\000"
	.align	2
.LC15:
	.ascii	"restarted wait %d, child %d\012\000"
	.align	2
.LC16:
	.ascii	"nested %d\000"
	.align	2
.LC17:
	.ascii	"again %d %s, copies %d\000"
	.align	2
.LC18:
	.ascii	", grandchild %d, end %d\012\000"
	.align	2
.LC19:
	.ascii	"first\000"
	.align	2
.LC20:
	.ascii	"joined %d\012\000"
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
.LFB124:
	@ args = 0, pretend = 0, frame = 168
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #0
	ldr	r1, .L134
	movs	r0, #10
	vpush.64	{d8}
	.vsave {d8}
.LPIC49:
	add	r1, pc
	.pad #180
	sub	sp, sp, #180
	bl	_ZL2oniPFviEi(PLT)
	movs	r1, #0
	movs	r0, #10
	ldr	r4, .L134+4
	bl	_ZL4pokeiii.constprop.0(PLT)
	ldr	r1, .L134+8
.LPIC60:
	add	r4, pc
	vmov.f64	d7, #1.0e+0
.LPIC50:
	add	r1, pc
	ldr	r2, [r1]
	cmp	r2, #0
	bne	.L116
	vmov.f64	d2, d7
	vmov.f64	d3, d7
	mov	ip, r2
	movs	r3, #1
	vmov.f64	d1, #3.0e+0
	vmov.f64	d4, #7.0e+0
.L105:
	vdiv.f64	d6, d7, d4
	adds	r3, r3, #1
	vdiv.f64	d5, d2, d1
	vmov	s15, r3	@ int
	ldr	r2, [r1]
	rsb	ip, ip, ip, lsl #5
	vcvt.f64.u32	d7, s15
	add	ip, ip, r3
	vadd.f64	d7, d7, d6
	vadd.f64	d2, d5, d3
	cmp	r2, #0
	beq	.L105
	cmp	r3, #1
	vmov.f64	d6, #1.0e+0
	bls	.L117
	vmov.f64	d5, d6
	vmov.f64	d0, d6
	movs	r1, #2
	movs	r2, #0
	vmov.f64	d8, #3.0e+0
	vmov.f64	d1, #7.0e+0
.L106:
	vdiv.f64	d4, d6, d1
	vmov	s13, r1	@ int
	vdiv.f64	d3, d5, d8
	rsb	r2, r2, r2, lsl #5
	vcvt.f64.u32	d6, s13
	add	r2, r2, r1
	adds	r1, r1, #1
	cmp	r3, r1
	vadd.f64	d6, d6, d4
	vadd.f64	d5, d3, d0
	bcs	.L106
.L104:
	vcmp.f64	d2, d5
	sub	r2, ip, r2
	ldr	r1, .L134+12
	clz	r2, r2
	movs	r0, #2
	add	r7, sp, #48
	lsrs	r2, r2, #5
.LPIC52:
	add	r1, pc
	vmrs	APSR_nzcv, FPSCR
	vcmp.f64	d7, d6
	add	r10, sp, #19
	ite	eq
	moveq	r3, #1
	movne	r3, #0
	vmrs	APSR_nzcv, FPSCR
	ite	eq
	moveq	r5, #1
	movne	r5, #0
	str	r5, [sp]
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	movs	r1, #0
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
	bl	pause(PLT)
	mov	r5, r0
	bl	__errno_location(PLT)
	mov	r6, r0
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L134+16
	mov	r3, r0
	mov	r2, r5
.LPIC53:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	movs	r5, #0
	bl	_ZL4donev(PLT)
	movs	r1, #0
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
	movs	r2, #5
	movs	r3, #0
	strd	r2, [sp, #32]
	add	r3, sp, #32
	mov	r1, r7
	mov	r0, r3
	strd	r5, r5, [sp, #48]
	str	r5, [sp, #56]
	str	r5, [r7, #12]
	str	r3, [sp, #8]
	str	r5, [sp, #40]
	str	r5, [sp, #44]
	bl	__nanosleep64(PLT)
	mov	r9, r0
	ldr	r0, [r6]
	bl	strerror(PLT)
	ldr	r1, [sp, #48]
	mov	r3, r0
	ldr	r0, [sp, #52]
	subs	r1, r1, #4
	mov	r2, r9
	orrs	r1, r1, r0
	ldr	r1, .L134+20
	ite	ne
	movne	r0, r5
	moveq	r0, #1
.LPIC54:
	add	r1, pc
	str	r0, [sp]
	add	r9, sp, #24
	movs	r0, #2
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	mov	r0, r9
	movs	r3, #45
	strb	r3, [sp, #19]
	bl	pipe(PLT)
	mov	r1, r5
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
	movs	r2, #1
	mov	r1, r10
	ldr	r0, [sp, #24]
	bl	read(PLT)
	mov	fp, r0
	ldr	r0, [r6]
	bl	strerror(PLT)
	ldr	r1, .L134+24
	mov	r3, r0
	mov	r2, fp
.LPIC55:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	mov	r1, r5
	ldr	r5, .L134+28
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
	ldr	r0, [sp, #28]
.LPIC56:
	add	r5, pc
	movw	r2, #34464
	movt	r2, 1
	mov	r1, r5
	bl	write(PLT)
	ldr	r1, .L134+32
	mov	r2, r0
	mov	r8, r0
.LPIC57:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	cmp	r8, #0
	ble	.L107
	movw	fp, #34464
	movt	fp, 1
.L108:
	ldr	r0, [sp, #24]
	mov	r2, fp
	mov	r1, r5
	bl	read(PLT)
	sub	r8, r8, r0
	cmp	r8, #0
	bgt	.L108
.L107:
	ldr	r1, .L134+36
	mov	r2, #268435456
	movs	r0, #10
	ldr	r5, .L134+40
.LPIC59:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	ldr	r3, .L134+44
.LPIC61:
	add	r5, pc
	ldr	r3, [r4, r3]
	movs	r4, #0
	str	r3, [sp, #12]
	ldr	r0, [r3]
	bl	fflush(PLT)
	str	r4, [r5]
	bl	fork(PLT)
	mov	fp, r0
	str	r0, [r5, #20]
	cbnz	r0, .L109
	movs	r0, #20
	bl	_ZL3napi(PLT)
	bl	getppid(PLT)
	movs	r1, #10
	bl	kill(PLT)
	movs	r0, #60
	bl	_ZL3napi(PLT)
	ldr	r1, .L134+48
	ldr	r0, [sp, #28]
	movs	r2, #2
.LPIC63:
	add	r1, pc
	bl	write(PLT)
	mov	r0, fp
	bl	_exit(PLT)
.L109:
	mov	r1, r10
	movs	r2, #1
	ldr	r0, [sp, #24]
	bl	read(PLT)
	ldr	r1, .L134+52
	ldr	r3, [r5]
	mov	r2, r0
.LPIC65:
	add	r1, pc
	str	r3, [sp]
	movs	r0, #2
	ldrb	r3, [sp, #19]	@ zero_extendqisi2
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	movs	r1, #60
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
	ldr	r0, [r5, #20]
	mov	r2, r4
	add	r1, sp, #20
	bl	waitpid(PLT)
	ldr	r3, [r5, #4]
	mov	r10, r0
	cmp	r3, #0
	bne	.L131
.L110:
	ldr	r5, .L134+56
	movs	r0, #2
	ldr	r1, .L134+60
.LPIC69:
	add	r5, pc
.LPIC71:
	add	r1, pc
	ldr	r2, [r5, #20]
	ldr	r3, [r5, #8]
	sub	r4, r2, r10
	ldr	r10, .L134+64
	rsbs	r2, r4, #0
	adcs	r2, r2, r4
.LPIC73:
	add	r10, pc
	bl	__printf_chk(PLT)
	ldr	r1, .L134+68
	movs	r2, #0
	movs	r0, #10
.LPIC72:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	mov	r1, r10
	movs	r2, #0
	movs	r0, #10
	bl	_ZL2oniPFviEi(PLT)
	mov	r1, r10
	movs	r2, #0
	movs	r0, #12
	bl	_ZL2oniPFviEi(PLT)
	movs	r1, #0
	movs	r0, #10
	str	r1, [r5, #16]
	bl	_ZL4pokeiii.constprop.0(PLT)
	b	.L111
.L112:
	bl	pause(PLT)
.L111:
	ldr	r3, [r5, #16]
	cmp	r3, #0
	beq	.L112
	ldr	r4, [r5, #12]
	cmp	r4, #0
	bne	.L112
	ldr	r1, .L134+72
	movs	r0, #2
	ldr	r2, [r5, #12]
.LPIC79:
	add	r1, pc
	ldr	r5, .L134+76
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
.LPIC81:
	add	r5, pc
	bl	_ZL6leavesv(PLT)
	ldr	r1, .L134+80
	mov	r2, r4
	movs	r0, #10
.LPIC80:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	mov	r1, r4
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
.L113:
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L113
	ldr	r4, [r5, #4]
	cmp	r4, #0
	bne	.L132
	ldr	r1, .L134+84
	movs	r0, #2
.LPIC89:
	add	r1, pc
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	ldr	r1, .L134+88
	mov	r2, r4
	movs	r0, #12
.LPIC90:
	add	r1, pc
	bl	_ZL2oniPFviEi(PLT)
	mov	r0, r7
	bl	sigemptyset(PLT)
	movs	r1, #12
	mov	r0, r7
	bl	sigaddset(PLT)
	ldr	r2, .L134+92
	mov	r3, r4
	mov	r1, r4
	mov	r0, r9
.LPIC91:
	add	r2, pc
	bl	pthread_create(PLT)
	mov	r2, r4
	mov	r1, r7
	mov	r0, r4
	bl	pthread_sigmask(PLT)
	ldr	r1, [sp, #8]
	ldr	r0, [sp, #24]
	bl	pthread_join(PLT)
	ldr	r2, [sp, #32]
	ldr	r1, .L134+96
	movs	r0, #2
	clz	r2, r2
.LPIC92:
	add	r1, pc
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	mov	r0, r4
	add	sp, sp, #180
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L131:
	ldr	r0, [r6]
	bl	strerror(PLT)
	ldr	r1, .L134+100
	mov	r3, r0
	mov	r2, r10
.LPIC68:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	bl	_ZL4donev(PLT)
	b	.L110
.L116:
	mov	ip, #0
	vmov.f64	d2, d7
	vmov.f64	d6, d7
	vmov.f64	d5, d7
	mov	r2, ip
	b	.L104
.L117:
	vmov.f64	d5, d6
	movs	r2, #0
	b	.L104
.L132:
	movs	r1, #0
	movs	r0, #10
	bl	_ZL4pokeiii.constprop.0(PLT)
	bl	pause(PLT)
	mov	r3, r0
	ldr	r0, [r6]
	mov	r6, r3
	bl	strerror(PLT)
	ldr	r1, [r5, #4]
	str	r1, [sp]
	mov	r3, r0
	ldr	r1, .L134+104
	mov	r2, r6
	movs	r0, #2
.LPIC84:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r3, [r5, #4]
	cmp	r3, #2
	beq	.L133
.L115:
	ldr	r5, .L134+108
.LPIC86:
	add	r5, pc
	ldr	r0, [r5, #20]
	bl	_ZL5endedi(PLT)
	ldr	r1, .L134+112
	mov	r3, r0
	ldr	r2, [r5, #8]
.LPIC88:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r3, [sp, #12]
	ldr	r0, [r3]
	bl	fflush(PLT)
	movs	r0, #9
	bl	_exit(PLT)
.L133:
	bl	_ZL4donev(PLT)
	b	.L115
.L135:
	.align	2
.L134:
	.word	_ZL6splitsi-(.LPIC49+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC60+4)
	.word	.LANCHOR0-(.LPIC50+4)
	.word	.LC7-(.LPIC52+4)
	.word	.LC8-(.LPIC53+4)
	.word	.LC9-(.LPIC54+4)
	.word	.LC10-(.LPIC55+4)
	.word	_ZZL5waitsvE4many-(.LPIC56+4)
	.word	.LC11-(.LPIC57+4)
	.word	_ZL6splitsi-(.LPIC59+4)
	.word	.LANCHOR0-(.LPIC61+4)
	.word	stdout(GOT)
	.word	.LC12-(.LPIC63+4)
	.word	.LC13-(.LPIC65+4)
	.word	.LANCHOR0-(.LPIC69+4)
	.word	.LC15-(.LPIC71+4)
	.word	_ZL6withini-(.LPIC73+4)
	.word	_ZL6splitsi-(.LPIC72+4)
	.word	.LC16-(.LPIC79+4)
	.word	.LANCHOR0-(.LPIC81+4)
	.word	_ZL6splitsi-(.LPIC80+4)
	.word	.LC19-(.LPIC89+4)
	.word	_ZL6splitsi-(.LPIC90+4)
	.word	_ZL5worksPv-(.LPIC91+4)
	.word	.LC20-(.LPIC92+4)
	.word	.LC14-(.LPIC68+4)
	.word	.LC17-(.LPIC84+4)
	.word	.LANCHOR0-(.LPIC86+4)
	.word	.LC18-(.LPIC88+4)
	.fnend
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZL5count, %object
	.size	_ZL5count, 4
_ZL5count:
	.space	4
	.type	_ZL4copy, %object
	.size	_ZL4copy, 4
_ZL4copy:
	.space	4
	.type	_ZL6status, %object
	.size	_ZL6status, 4
_ZL6status:
	.space	4
	.type	_ZL5depth, %object
	.size	_ZL5depth, 4
_ZL5depth:
	.space	4
	.type	_ZL7deepest, %object
	.size	_ZL7deepest, 4
_ZL7deepest:
	.space	4
	.type	_ZL5poker, %object
	.size	_ZL5poker, 4
_ZL5poker:
	.space	4
	.type	_ZL7between, %object
	.size	_ZL7between, 392
_ZL7between:
	.space	392
	.type	_ZL7outside, %object
	.size	_ZL7outside, 392
_ZL7outside:
	.space	392
	.type	_ZZL5waitsvE4many, %object
	.size	_ZZL5waitsvE4many, 100000
_ZZL5waitsvE4many:
	.space	100000
	.section	.tbss,"awT",%nobits
	.align	2
	.set	.LANCHOR1,. + 0
	.type	_ZL3own, %object
	.size	_ZL3own, 4
_ZL3own:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
