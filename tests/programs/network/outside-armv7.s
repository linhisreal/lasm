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
	.file	"outside.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	show, %function
show:
	@ args = 0, pretend = 0, frame = 104
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L8
	ldr	r3, .L8+4
.LPIC2:
	add	r2, pc
	push	{r4, r5, r6, lr}
	ldr	r6, .L8+8
	sub	sp, sp, #104
	mov	r5, r0
	ldr	r3, [r2, r3]
.LPIC0:
	add	r6, pc
	mov	r4, sp
	ldr	r3, [r3]
	str	r3, [sp, #100]
	mov	r3, #0
	b	.L2
.L3:
	ldr	r3, .L8+12
	movs	r1, #1
	mov	r0, r4
	ldr	r3, [r6, r3]
	ldr	r3, [r3]
	bl	fwrite(PLT)
.L2:
	movs	r2, #100
	mov	r1, r4
	mov	r0, r5
	bl	read(PLT)
	subs	r2, r0, #0
	bgt	.L3
	mov	r0, r5
	bl	close(PLT)
	ldr	r2, .L8+16
	ldr	r3, .L8+4
.LPIC1:
	add	r2, pc
	ldr	r3, [r2, r3]
	ldr	r2, [r3]
	ldr	r3, [sp, #100]
	eors	r2, r3, r2
	mov	r3, #0
	bne	.L7
	add	sp, sp, #104
	@ sp needed
	pop	{r4, r5, r6, pc}
.L7:
	bl	__stack_chk_fail(PLT)
.L9:
	.align	2
.L8:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	__stack_chk_guard(GOT)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC0+4)
	.word	stdout(GOT)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC1+4)
	.size	show, .-show
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%s: %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	reach, %function
reach:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, .L22
	ldr	r3, .L22+4
	sub	sp, sp, #40
.LPIC6:
	add	r0, pc
	add	r4, sp, #4
	mov	r6, r1
	movs	r2, #32
	movs	r1, #0
	ldr	r3, [r0, r3]
	mov	r0, r4
	ldr	r3, [r3]
	str	r3, [sp, #36]
	mov	r3, #0
	bl	memset(PLT)
	mov	r2, r4
	mov	r3, sp
	mov	r1, r6
	mov	r0, r5
	movs	r4, #1
	str	r4, [sp, #12]
	bl	getaddrinfo(PLT)
	cbnz	r0, .L19
	ldr	r3, [sp]
	ldrd	r1, r2, [r3, #8]
	ldr	r0, [r3, #4]
	bl	socket(PLT)
	ldr	r3, [sp]
	mov	r4, r0
	ldrd	r2, r1, [r3, #16]
	bl	connect(PLT)
	cbnz	r0, .L20
.L13:
	ldr	r0, [sp]
	bl	freeaddrinfo(PLT)
.L10:
	ldr	r2, .L22+8
	ldr	r3, .L22+4
.LPIC5:
	add	r2, pc
	ldr	r3, [r2, r3]
	ldr	r2, [r3]
	ldr	r3, [sp, #36]
	eors	r2, r3, r2
	mov	r3, #0
	bne	.L21
	mov	r0, r4
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L20:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L22+12
	mov	r3, r0
	mov	r2, r5
.LPIC4:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r0, r4
	bl	close(PLT)
	mov	r4, #-1
	b	.L13
.L19:
	bl	gai_strerror(PLT)
	ldr	r1, .L22+16
	mov	r3, r0
	mov	r2, r5
.LPIC3:
	add	r1, pc
	movs	r0, #2
	mov	r4, #-1
	bl	__printf_chk(PLT)
	b	.L10
.L21:
	bl	__stack_chk_fail(PLT)
.L23:
	.align	2
.L22:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC6+4)
	.word	__stack_chk_guard(GOT)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC5+4)
	.word	.LC0-(.LPIC4+4)
	.word	.LC0-(.LPIC3+4)
	.size	reach, .-reach
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"7\000"
	.align	2
.LC2:
	.ascii	"echo.test\000"
	.align	2
.LC3:
	.ascii	"hello\000"
	.align	2
.LC4:
	.ascii	"%.*s\012\000"
	.align	2
.LC5:
	.ascii	"%s %s %s\012\000"
	.align	2
.LC6:
	.ascii	"again %d\012\000"
	.align	2
.LC7:
	.ascii	"poll %d %x\012\000"
	.align	2
.LC8:
	.ascii	"one\000"
	.align	2
.LC9:
	.ascii	"from a child\000"
	.align	2
.LC10:
	.ascii	"epoll %d\012\000"
	.align	2
.LC11:
	.ascii	"bye\000"
	.align	2
.LC12:
	.ascii	"\000"
	.align	2
.LC13:
	.ascii	"80\000"
	.align	2
.LC14:
	.ascii	"web.test\000"
	.align	2
.LC15:
	.ascii	"GET /a?b HTTP/1.1\015\012Host: web.test\015\012X-On"
	.ascii	"e: 1\015\012User-Agent: me\015\012\015\012POST /c H"
	.ascii	"TTP/1.1\015\012Host: web.test\015\012Content-Length"
	.ascii	": 5\015\012\015\012ab\000"
	.align	2
.LC16:
	.ascii	"cdePUT /d HTTP/1.1\015\012Host: web.test\015\012Tra"
	.ascii	"nsfer-Encoding: chunked\015\012\015\0123\015\012xyz"
	.ascii	"\015\0122\015\01212\015\0120\015\012\015\012\000"
	.align	2
.LC17:
	.ascii	"HEAD /broken HTTP/1.1\015\012Host: web.test\015\012"
	.ascii	"Connection: close\015\012\015\012\000"
	.align	2
.LC18:
	.ascii	"443\000"
	.align	2
.LC19:
	.ascii	"10.1.2.3\000"
	.align	2
.LC20:
	.ascii	"GET / HTTP/1.0\012\012\000"
	.align	2
.LC21:
	.ascii	"8080\000"
	.align	2
.LC22:
	.ascii	"\026\003\001\000"
	.align	2
.LC23:
	.ascii	"closed.test\000"
	.align	2
.LC24:
	.ascii	"WEB.test\000"
	.align	2
.LC25:
	.ascii	"%s %s\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 256
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L31
	ldr	r3, .L31+4
.LPIC39:
	add	r2, pc
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r0, .L31+8
	sub	sp, sp, #276
	ldr	r4, .L31+12
	ldr	r3, [r2, r3]
.LPIC7:
	add	r0, pc
	movs	r2, #2
	add	r5, sp, #68
	ldr	r3, [r3]
	str	r3, [sp, #268]
	mov	r3, #0
	movs	r3, #0
	mov	r1, r3
	add	r6, sp, #52
	movs	r7, #100
	mov	r8, #2
	ldr	r0, [r0, r4]
	ldr	r0, [r0]
	bl	setvbuf(PLT)
	ldr	r1, .L31+16
	ldr	r0, .L31+20
.LPIC8:
	add	r1, pc
.LPIC9:
	add	r0, pc
	bl	reach(PLT)
	ldr	r1, .L31+24
	mov	r4, r0
	movs	r3, #0
.LPIC10:
	add	r1, pc
	movs	r2, #5
	bl	send(PLT)
	movs	r3, #0
	movs	r2, #100
	mov	r1, r5
	mov	r0, r4
	bl	recv(PLT)
	ldr	r1, .L31+28
	mov	r2, r0
	mov	r3, r5
.LPIC11:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, r6
	add	r2, sp, #20
	mov	r0, r4
	movs	r3, #16
	str	r3, [sp, #20]
	bl	getpeername(PLT)
	mov	r0, r6
	add	r6, sp, #168
	ldr	r1, [sp, #20]
	mov	r3, r7
	mov	r2, r6
	str	r8, [sp, #8]
	str	r5, [sp]
	str	r7, [sp, #4]
	bl	getnameinfo(PLT)
	ldr	r0, [sp, #56]
	bl	inet_ntoa(PLT)
	ldr	r1, .L31+32
	mov	r2, r6
	mov	r3, r5
.LPIC12:
	add	r1, pc
	str	r0, [sp]
	mov	r0, r8
	bl	__printf_chk(PLT)
	mov	r2, r7
	movs	r3, #64
	mov	r1, r5
	mov	r0, r4
	bl	recv(PLT)
	cmp	r0, #0
	it	ge
	movge	r2, #0
	bge	.L25
	bl	__errno_location(PLT)
	ldr	r2, [r0]
	sub	r3, r2, #11
	rsbs	r2, r3, #0
	adcs	r2, r2, r3
.L25:
	ldr	r1, .L31+36
	add	r7, sp, #24
	ldr	r6, .L31+40
	movs	r0, #2
.LPIC13:
	add	r1, pc
	mov	r8, #1
	bl	__printf_chk(PLT)
.LPIC14:
	add	r6, pc
	movs	r2, #0
	movs	r1, #1
	mov	r0, r7
	movs	r3, #5
	strd	r4, r3, [sp, #24]
	bl	poll(PLT)
	mov	r1, r6
	mov	r2, r0
	ldrsh	r3, [sp, #30]
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r1, .L31+44
	movs	r3, #0
	movs	r2, #3
.LPIC15:
	add	r1, pc
	mov	r0, r4
	bl	send(PLT)
	ldr	r10, .L31+48
	mov	r0, r7
	mov	r2, #2000
	mov	r1, r8
	strh	r8, [sp, #28]	@ movhi
	bl	poll(PLT)
	mov	r1, r6
	mov	r2, r0
	ldrsh	r3, [sp, #30]
	movs	r0, #2
.LPIC17:
	add	r10, pc
	bl	__printf_chk(PLT)
	movs	r3, #0
	movs	r2, #100
	mov	r1, r5
	mov	r0, r4
	add	fp, sp, #32
	bl	recv(PLT)
	mov	r3, r5
	mov	r2, r0
	mov	r1, r10
	movs	r0, #2
	mov	r6, r8
	bl	__printf_chk(PLT)
	movs	r0, #0
	bl	epoll_create1(PLT)
	mov	r3, fp
	mov	r2, r4
	mov	r1, r8
	movs	r7, #0
	movt	r6, 32768
	mov	r9, r0
	str	r6, [sp, #32]
	str	r4, [sp, #40]
	str	r7, [sp, #44]
	str	r7, [sp, #36]
	bl	epoll_ctl(PLT)
	bl	fork(PLT)
	mov	r6, r0
	cbnz	r0, .L26
	ldr	r1, .L31+52
	mov	r3, r0
	movs	r2, #12
	mov	r0, r4
.LPIC18:
	add	r1, pc
	bl	send(PLT)
	mov	r0, r6
	bl	_exit(PLT)
.L26:
	mov	r0, r7
	ldr	r6, .L31+56
	bl	wait(PLT)
	mov	r3, #2000
	mov	r2, r8
	mov	r1, fp
	mov	r0, r9
.LPIC24:
	add	r6, pc
	bl	epoll_wait(PLT)
	ldr	r1, .L31+60
	mov	r2, r0
	movs	r0, #2
.LPIC19:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r1, r5
	mov	r3, r7
	movs	r2, #100
	mov	r0, r4
	bl	recv(PLT)
	mov	r3, r5
	mov	r2, r0
	mov	r1, r10
	movs	r0, #2
	ldr	r5, .L31+64
	bl	__printf_chk(PLT)
	ldr	r1, .L31+68
	mov	r3, r7
	movs	r2, #3
.LPIC21:
	add	r1, pc
	mov	r0, r4
	bl	send(PLT)
	mov	r0, r4
	bl	show(PLT)
	ldr	r0, .L31+72
.LPIC23:
	add	r5, pc
.LPIC22:
	add	r0, pc
	bl	puts(PLT)
	mov	r1, r5
	mov	r0, r6
	bl	reach(PLT)
	ldr	r2, .L31+76
	movs	r1, #2
	mov	r4, r0
.LPIC25:
	add	r2, pc
	bl	__dprintf_chk(PLT)
	ldr	r2, .L31+80
	movs	r1, #2
	mov	r0, r4
.LPIC26:
	add	r2, pc
	bl	__dprintf_chk(PLT)
	ldr	r2, .L31+84
	movs	r1, #2
	mov	r0, r4
.LPIC27:
	add	r2, pc
	bl	__dprintf_chk(PLT)
	mov	r0, r4
	bl	show(PLT)
	ldr	r1, .L31+88
	ldr	r0, .L31+92
.LPIC28:
	add	r1, pc
.LPIC29:
	add	r0, pc
	bl	reach(PLT)
	ldr	r2, .L31+96
	mov	r4, r0
	movs	r1, #2
.LPIC30:
	add	r2, pc
	bl	__dprintf_chk(PLT)
	mov	r0, r4
	bl	show(PLT)
	ldr	r1, .L31+100
	mov	r0, r6
.LPIC31:
	add	r1, pc
	bl	reach(PLT)
	ldr	r2, .L31+104
	mov	r4, r0
	movs	r1, #2
.LPIC33:
	add	r2, pc
	bl	__dprintf_chk(PLT)
	mov	r0, r4
	bl	show(PLT)
	ldr	r0, .L31+108
	mov	r1, r5
.LPIC35:
	add	r0, pc
	bl	reach(PLT)
	ldr	r0, .L31+112
.LPIC36:
	add	r0, pc
	bl	gethostbyname(PLT)
	ldr	r3, [r0, #16]
	ldr	r4, [r0]
	ldr	r3, [r3]
	ldr	r0, [r3]
	bl	inet_ntoa(PLT)
	ldr	r1, .L31+116
	mov	r3, r0
	mov	r2, r4
.LPIC37:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r2, .L31+120
	ldr	r3, .L31+4
.LPIC38:
	add	r2, pc
	ldr	r3, [r2, r3]
	ldr	r2, [r3]
	ldr	r3, [sp, #268]
	eors	r2, r3, r2
	mov	r3, #0
	bne	.L30
	mov	r0, r7
	add	sp, sp, #276
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L30:
	bl	__stack_chk_fail(PLT)
.L32:
	.align	2
.L31:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC39+4)
	.word	__stack_chk_guard(GOT)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC7+4)
	.word	stdout(GOT)
	.word	.LC1-(.LPIC8+4)
	.word	.LC2-(.LPIC9+4)
	.word	.LC3-(.LPIC10+4)
	.word	.LC4-(.LPIC11+4)
	.word	.LC5-(.LPIC12+4)
	.word	.LC6-(.LPIC13+4)
	.word	.LC7-(.LPIC14+4)
	.word	.LC8-(.LPIC15+4)
	.word	.LC4-(.LPIC17+4)
	.word	.LC9-(.LPIC18+4)
	.word	.LC14-(.LPIC24+4)
	.word	.LC10-(.LPIC19+4)
	.word	.LC13-(.LPIC23+4)
	.word	.LC11-(.LPIC21+4)
	.word	.LC12-(.LPIC22+4)
	.word	.LC15-(.LPIC25+4)
	.word	.LC16-(.LPIC26+4)
	.word	.LC17-(.LPIC27+4)
	.word	.LC18-(.LPIC28+4)
	.word	.LC19-(.LPIC29+4)
	.word	.LC20-(.LPIC30+4)
	.word	.LC21-(.LPIC31+4)
	.word	.LC22-(.LPIC33+4)
	.word	.LC23-(.LPIC35+4)
	.word	.LC24-(.LPIC36+4)
	.word	.LC25-(.LPIC37+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC38+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
