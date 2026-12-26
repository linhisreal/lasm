	.arch armv8-a
	.file	"outside.c"
	.text
	.align	2
	.p2align 4,,11
	.type	show, %function
show:
.LFB72:
	.cfi_startproc
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	adrp	x1, :got:__stack_chk_guard
	ldr	x1, [x1, :got_lo12:__stack_chk_guard]
	stp	x29, x30, [sp, 112]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 112
	stp	x19, x20, [sp, 128]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w20, w0
	mov	x19, sp
	str	x21, [sp, 144]
	.cfi_offset 21, -16
	adrp	x21, :got:stdout
	ldr	x21, [x21, :got_lo12:stdout]
	ldr	x0, [x1]
	str	x0, [sp, 104]
	mov	x0, 0
	b	.L2
	.p2align 2,,3
.L3:
	ldr	x3, [x21]
	mov	x0, x19
	mov	x1, 1
	bl	fwrite
.L2:
	mov	x2, 100
	mov	x1, x19
	mov	w0, w20
	bl	read
	mov	x2, x0
	cmp	x0, 0
	bgt	.L3
	mov	w0, w20
	bl	close
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 104]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L7
	ldp	x29, x30, [sp, 112]
	ldp	x19, x20, [sp, 128]
	ldr	x21, [sp, 144]
	add	sp, sp, 160
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L7:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE72:
	.size	show, .-show
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC0:
	.string	"%s: %s\n"
	.text
	.align	2
	.p2align 4,,11
	.type	reach, %function
reach:
.LFB71:
	.cfi_startproc
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	mov	w4, 1
	adrp	x3, :got:__stack_chk_guard
	ldr	x3, [x3, :got_lo12:__stack_chk_guard]
	stp	x29, x30, [sp, 64]
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	add	x29, sp, 64
	stp	x19, x20, [sp, 80]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	mov	x20, x0
	ldr	x2, [x3]
	str	x2, [sp, 56]
	mov	x2, 0
	stp	xzr, xzr, [sp, 8]
	mov	x3, sp
	add	x2, sp, 8
	str	w4, [sp, 16]
	stp	xzr, xzr, [sp, 24]
	stp	xzr, xzr, [sp, 40]
	bl	getaddrinfo
	cbnz	w0, .L17
	ldr	x3, [sp]
	ldp	w0, w1, [x3, 4]
	ldr	w2, [x3, 12]
	bl	socket
	mov	w19, w0
	ldr	x1, [sp]
	ldr	w2, [x1, 16]
	ldr	x1, [x1, 24]
	bl	connect
	cbnz	w0, .L18
.L11:
	ldr	x0, [sp]
	bl	freeaddrinfo
.L8:
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 56]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L19
	ldp	x29, x30, [sp, 64]
	mov	w0, w19
	ldp	x19, x20, [sp, 80]
	add	sp, sp, 96
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L18:
	.cfi_restore_state
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, x20
	adrp	x1, .LC0
	add	x1, x1, :lo12:.LC0
	mov	w0, 2
	bl	__printf_chk
	mov	w0, w19
	mov	w19, -1
	bl	close
	b	.L11
.L17:
	bl	gai_strerror
	mov	w19, -1
	mov	x3, x0
	mov	x2, x20
	adrp	x1, .LC0
	mov	w0, 2
	add	x1, x1, :lo12:.LC0
	bl	__printf_chk
	b	.L8
.L19:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE71:
	.size	reach, .-reach
	.section	.rodata.str1.8
	.align	3
.LC1:
	.string	"7"
	.align	3
.LC2:
	.string	"echo.test"
	.align	3
.LC3:
	.string	"hello"
	.align	3
.LC4:
	.string	"%.*s\n"
	.align	3
.LC5:
	.string	"%s %s %s\n"
	.align	3
.LC6:
	.string	"again %d\n"
	.align	3
.LC7:
	.string	"poll %d %x\n"
	.align	3
.LC8:
	.string	"one"
	.align	3
.LC9:
	.string	"from a child"
	.align	3
.LC10:
	.string	"epoll %d\n"
	.align	3
.LC11:
	.string	"bye"
	.align	3
.LC12:
	.string	""
	.align	3
.LC13:
	.string	"80"
	.align	3
.LC14:
	.string	"web.test"
	.align	3
.LC15:
	.string	"GET /a?b HTTP/1.1\r\nHost: web.test\r\nX-One: 1\r\nUser-Agent: me\r\n\r\nPOST /c HTTP/1.1\r\nHost: web.test\r\nContent-Length: 5\r\n\r\nab"
	.align	3
.LC16:
	.string	"cdePUT /d HTTP/1.1\r\nHost: web.test\r\nTransfer-Encoding: chunked\r\n\r\n3\r\nxyz\r\n2\r\n12\r\n0\r\n\r\n"
	.align	3
.LC17:
	.string	"HEAD /broken HTTP/1.1\r\nHost: web.test\r\nConnection: close\r\n\r\n"
	.align	3
.LC18:
	.string	"443"
	.align	3
.LC19:
	.string	"10.1.2.3"
	.align	3
.LC20:
	.string	"GET / HTTP/1.0\n\n"
	.align	3
.LC21:
	.string	"8080"
	.align	3
.LC22:
	.string	"\026\003\001"
	.align	3
.LC23:
	.string	"closed.test"
	.align	3
.LC24:
	.string	"WEB.test"
	.align	3
.LC25:
	.string	"%s %s\n"
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB73:
	.cfi_startproc
	sub	sp, sp, #336
	.cfi_def_cfa_offset 336
	mov	x3, 0
	adrp	x0, :got:stdout
	ldr	x0, [x0, :got_lo12:stdout]
	mov	w2, 2
	stp	x29, x30, [sp, 272]
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	add	x29, sp, 272
	adrp	x1, :got:__stack_chk_guard
	ldr	x1, [x1, :got_lo12:__stack_chk_guard]
	stp	x19, x20, [sp, 288]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	add	x20, sp, 56
	ldr	x0, [x0]
	stp	x21, x22, [sp, 304]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	adrp	x21, .LC4
	str	x23, [sp, 320]
	.cfi_offset 23, -16
	add	x23, sp, 40
	add	x22, sp, 160
	ldr	x4, [x1]
	str	x4, [sp, 264]
	mov	x4, 0
	mov	x1, 0
	bl	setvbuf
	adrp	x1, .LC1
	adrp	x0, .LC2
	add	x1, x1, :lo12:.LC1
	add	x0, x0, :lo12:.LC2
	bl	reach
	mov	w19, w0
	mov	w3, 0
	mov	x2, 5
	adrp	x1, .LC3
	add	x1, x1, :lo12:.LC3
	bl	send
	mov	x1, x20
	mov	w3, 0
	mov	x2, 100
	mov	w0, w19
	bl	recv
	mov	w2, w0
	mov	x3, x20
	add	x1, x21, :lo12:.LC4
	mov	w0, 2
	bl	__printf_chk
	mov	w3, 16
	mov	x1, x23
	add	x2, sp, 12
	mov	w0, w19
	str	w3, [sp, 12]
	bl	getpeername
	ldr	w1, [sp, 12]
	mov	w5, 100
	mov	w6, 2
	mov	w3, w5
	mov	x2, x22
	mov	x4, x20
	mov	x0, x23
	bl	getnameinfo
	ldr	w0, [sp, 44]
	bl	inet_ntoa
	mov	x4, x0
	mov	x2, x22
	mov	x3, x20
	adrp	x1, .LC5
	mov	w0, 2
	add	x1, x1, :lo12:.LC5
	bl	__printf_chk
	mov	x2, 100
	mov	x1, x20
	mov	w0, w19
	mov	w3, 64
	bl	recv
	mov	w2, 0
	tbz	x0, #63, .L21
	bl	__errno_location
	ldr	w0, [x0]
	cmp	w0, 11
	cset	w2, eq
.L21:
	adrp	x1, .LC6
	mov	w0, 2
	add	x1, x1, :lo12:.LC6
	bl	__printf_chk
	mov	w3, 5
	add	x23, sp, 16
	mov	x0, x23
	mov	w2, 0
	mov	x1, 1
	stp	w19, w3, [sp, 16]
	bl	poll
	adrp	x22, .LC7
	ldrsh	w3, [sp, 22]
	add	x22, x22, :lo12:.LC7
	mov	w2, w0
	mov	x1, x22
	mov	w0, 2
	add	x21, x21, :lo12:.LC4
	bl	__printf_chk
	mov	w3, 0
	mov	x2, 3
	mov	w0, w19
	adrp	x1, .LC8
	add	x1, x1, :lo12:.LC8
	bl	send
	mov	w3, 1
	mov	x0, x23
	mov	w2, 2000
	mov	x1, 1
	strh	w3, [sp, 20]
	bl	poll
	ldrsh	w3, [sp, 22]
	mov	x1, x22
	mov	w2, w0
	mov	w0, 2
	add	x23, sp, 24
	bl	__printf_chk
	mov	x1, x20
	mov	w3, 0
	mov	x2, 100
	mov	w0, w19
	bl	recv
	mov	w2, w0
	mov	x1, x21
	mov	x3, x20
	mov	w0, 2
	bl	__printf_chk
	mov	w0, 0
	bl	epoll_create1
	str	xzr, [sp, 28]
	mov	w4, -2147483647
	mov	x3, x23
	mov	w2, w19
	mov	w1, 1
	mov	w22, w0
	str	w4, [sp, 24]
	stp	w19, wzr, [sp, 32]
	bl	epoll_ctl
	bl	fork
	cbnz	w0, .L22
	adrp	x1, .LC9
	add	x1, x1, :lo12:.LC9
	mov	w3, 0
	mov	x2, 12
	mov	w0, w19
	bl	send
	mov	w0, 0
	bl	_exit
.L22:
	mov	x0, 0
	bl	wait
	mov	w3, 2000
	mov	x1, x23
	mov	w2, 1
	mov	w0, w22
	bl	epoll_wait
	mov	w2, w0
	adrp	x1, .LC10
	mov	w0, 2
	add	x1, x1, :lo12:.LC10
	bl	__printf_chk
	mov	x1, x20
	mov	w0, w19
	mov	w3, 0
	mov	x2, 100
	bl	recv
	mov	w2, w0
	mov	x3, x20
	mov	x1, x21
	mov	w0, 2
	bl	__printf_chk
	adrp	x1, .LC11
	add	x1, x1, :lo12:.LC11
	mov	w3, 0
	mov	x2, 3
	mov	w0, w19
	bl	send
	mov	w0, w19
	bl	show
	adrp	x0, .LC12
	adrp	x20, .LC13
	add	x0, x0, :lo12:.LC12
	add	x20, x20, :lo12:.LC13
	bl	puts
	adrp	x21, .LC14
	add	x21, x21, :lo12:.LC14
	mov	x1, x20
	mov	x0, x21
	bl	reach
	mov	w1, 2
	mov	w19, w0
	adrp	x2, .LC15
	add	x2, x2, :lo12:.LC15
	bl	__dprintf_chk
	mov	w0, w19
	mov	w1, 2
	adrp	x2, .LC16
	add	x2, x2, :lo12:.LC16
	bl	__dprintf_chk
	adrp	x2, .LC17
	add	x2, x2, :lo12:.LC17
	mov	w1, 2
	mov	w0, w19
	bl	__dprintf_chk
	mov	w0, w19
	bl	show
	adrp	x1, .LC18
	adrp	x0, .LC19
	add	x1, x1, :lo12:.LC18
	add	x0, x0, :lo12:.LC19
	bl	reach
	mov	w19, w0
	adrp	x2, .LC20
	add	x2, x2, :lo12:.LC20
	mov	w1, 2
	bl	__dprintf_chk
	mov	w0, w19
	bl	show
	mov	x0, x21
	adrp	x1, .LC21
	add	x1, x1, :lo12:.LC21
	bl	reach
	adrp	x2, .LC22
	add	x2, x2, :lo12:.LC22
	mov	w1, 2
	mov	w19, w0
	bl	__dprintf_chk
	mov	w0, w19
	bl	show
	mov	x1, x20
	adrp	x0, .LC23
	add	x0, x0, :lo12:.LC23
	bl	reach
	adrp	x0, .LC24
	add	x0, x0, :lo12:.LC24
	bl	gethostbyname
	ldr	x1, [x0, 24]
	ldr	x19, [x0]
	ldr	x0, [x1]
	ldr	w0, [x0]
	bl	inet_ntoa
	mov	x3, x0
	mov	x2, x19
	adrp	x1, .LC25
	mov	w0, 2
	add	x1, x1, :lo12:.LC25
	bl	__printf_chk
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 264]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L27
	ldp	x29, x30, [sp, 272]
	mov	w0, 0
	ldp	x19, x20, [sp, 288]
	ldp	x21, x22, [sp, 304]
	ldr	x23, [sp, 320]
	add	sp, sp, 336
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L27:
	.cfi_restore_state
	bl	__stack_chk_fail
	.cfi_endproc
.LFE73:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
