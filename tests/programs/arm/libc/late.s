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
	.file	"late.cpp"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"ok\000"
	.align	2
.LC1:
	.ascii	"no\000"
	.align	2
.LC2:
	.ascii	"event %d\012\000"
	.align	2
.LC3:
	.ascii	"UTF-8\000"
	.align	2
.LC4:
	.ascii	"SHIFT_JIS\000"
	.align	2
.LC5:
	.ascii	"iconv %02x%02x\012\000"
	.align	2
.LC6:
	.ascii	"de_DE.UTF-8\000"
	.align	2
.LC7:
	.ascii	"locale %s\012\000"
	.align	2
.LC8:
	.ascii	"B\000"
	.align	2
.LC9:
	.ascii	"a\000"
	.align	2
.LC10:
	.ascii	"%.2f %d\012\000"
	.align	2
.LC11:
	.ascii	"Asia/Tokyo\000"
	.align	2
.LC12:
	.ascii	"TZ\000"
	.align	2
.LC13:
	.ascii	"hour %d\012\000"
	.align	2
.LC14:
	.ascii	"r\000"
	.align	2
.LC15:
	.ascii	"echo hi | sed s/h/H/\000"
	.align	2
.LC16:
	.ascii	"pipe %s\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL3onePv, %function
_ZL3onePv:
	.fnstart
.LFB107:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	movs	r2, #64
	ldr	r6, .L21
	.pad #144
	sub	sp, sp, #144
	mov	r4, r0
	add	r5, sp, #80
	movs	r1, #0
	mov	r0, r5
.LPIC17:
	add	r6, pc
	bl	memset(PLT)
	movs	r3, #63
	strd	r5, r3, [sp, #12]
	cmp	r4, #4
	bhi	.L2
	tbb	[pc, r4]
.L4:
	.byte	(.L8-.L4)/2
	.byte	(.L7-.L4)/2
	.byte	(.L6-.L4)/2
	.byte	(.L5-.L4)/2
	.byte	(.L3-.L4)/2
	.p2align 1
.L6:
	ldr	r1, .L21+4
	movs	r0, #6
.LPIC6:
	add	r1, pc
	bl	setlocale(PLT)
	cmp	r0, #0
	beq	.L11
	ldr	r2, .L21+8
.LPIC0:
	add	r2, pc
.L9:
	ldr	r1, .L21+12
	movs	r0, #2
.LPIC7:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r1, .L21+16
	ldr	r0, .L21+20
.LPIC8:
	add	r1, pc
.LPIC9:
	add	r0, pc
	bl	strcoll(PLT)
	ldr	r1, .L21+24
	lsrs	r0, r0, #31
	movs	r3, #0
	movt	r3, 16376
	str	r0, [sp]
	movs	r2, #0
.LPIC10:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
.L2:
	ldr	r3, .L21+28
	ldr	r3, [r6, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	movs	r0, #0
	add	sp, sp, #144
	@ sp needed
	pop	{r4, r5, r6, pc}
.L3:
	ldr	r1, .L21+32
	ldr	r0, .L21+36
.LPIC14:
	add	r1, pc
.LPIC15:
	add	r0, pc
	bl	popen(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L2
	mov	r2, r0
	movs	r1, #60
	mov	r0, r5
	bl	fgets(PLT)
	cbz	r0, .L10
	ldr	r1, .L21+40
	mov	r2, r5
	movs	r0, #2
.LPIC16:
	add	r1, pc
	bl	__printf_chk(PLT)
.L10:
	mov	r0, r4
	bl	pclose(PLT)
	b	.L2
.L8:
	movs	r1, #0
	movs	r0, #3
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #32]
	bl	eventfd(PLT)
	add	r1, sp, #32
	bl	eventfd_read(PLT)
	ldr	r1, .L21+44
	ldr	r2, [sp, #32]
	movs	r0, #2
.LPIC2:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L2
.L7:
	ldr	r1, .L21+48
	add	r3, sp, #20
	ldr	r0, .L21+52
	movs	r4, #3
.LPIC3:
	add	r1, pc
	str	r4, [sp, #32]
.LPIC4:
	add	r0, pc
	movw	r2, #33251
	movt	r2, 130
	strd	r2, r3, [sp, #20]
	bl	iconv_open(PLT)
	add	r3, sp, #12
	add	r2, sp, #32
	add	r1, sp, #16
	str	r1, [sp]
	add	r1, sp, #24
	bl	iconv(PLT)
	ldr	r1, .L21+56
	ldrb	r3, [sp, #81]	@ zero_extendqisi2
	movs	r0, #2
	ldrb	r2, [sp, #80]	@ zero_extendqisi2
.LPIC5:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L2
.L5:
	ldr	r1, .L21+60
	movs	r2, #1
	ldr	r0, .L21+64
.LPIC11:
	add	r1, pc
.LPIC12:
	add	r0, pc
	bl	setenv(PLT)
	bl	tzset(PLT)
	add	r1, sp, #32
	add	r0, sp, #24
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #24]
	bl	__localtime64_r(PLT)
	ldr	r1, .L21+68
	ldr	r2, [sp, #40]
	movs	r0, #2
.LPIC13:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L2
.L11:
	ldr	r2, .L21+72
.LPIC1:
	add	r2, pc
	b	.L9
.L22:
	.align	2
.L21:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC17+4)
	.word	.LC6-(.LPIC6+4)
	.word	.LC0-(.LPIC0+4)
	.word	.LC7-(.LPIC7+4)
	.word	.LC8-(.LPIC8+4)
	.word	.LC9-(.LPIC9+4)
	.word	.LC10-(.LPIC10+4)
	.word	stdout(GOT)
	.word	.LC14-(.LPIC14+4)
	.word	.LC15-(.LPIC15+4)
	.word	.LC16-(.LPIC16+4)
	.word	.LC2-(.LPIC2+4)
	.word	.LC3-(.LPIC3+4)
	.word	.LC4-(.LPIC4+4)
	.word	.LC5-(.LPIC5+4)
	.word	.LC11-(.LPIC11+4)
	.word	.LC12-(.LPIC12+4)
	.word	.LC13-(.LPIC13+4)
	.word	.LC1-(.LPIC1+4)
	.fnend
	.size	_ZL3onePv, .-_ZL3onePv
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
.LFB108:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	movs	r4, #0
	ldr	r6, .L31
	.pad #8
	sub	sp, sp, #8
.LPIC18:
	add	r6, pc
	add	r5, sp, #4
.L24:
	mov	r3, r4
	mov	r2, r6
	movs	r1, #0
	mov	r0, r5
	bl	pthread_create(PLT)
	adds	r4, r4, #1
	ldr	r0, [sp, #4]
	movs	r1, #0
	bl	pthread_join(PLT)
	cmp	r4, #5
	bne	.L24
	movs	r5, #0
.L26:
	bl	fork(PLT)
	mov	r4, r0
	cbz	r0, .L30
	movs	r0, #0
	adds	r5, r5, #1
	bl	wait(PLT)
	cmp	r5, #5
	bne	.L26
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L30:
	mov	r0, r5
	bl	_ZL3onePv(PLT)
	mov	r0, r4
	bl	_exit(PLT)
.L32:
	.align	2
.L31:
	.word	_ZL3onePv-(.LPIC18+4)
	.fnend
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
