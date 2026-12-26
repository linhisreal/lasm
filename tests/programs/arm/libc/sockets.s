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
	.file	"sockets.cpp"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC23:
	.ascii	"much %ld wrong %ld\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4muchv, %function
_ZL4muchv:
	.fnstart
.LFB112:
	@ args = 0, pretend = 0, frame = 5008
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r1, #1
	movs	r2, #0
	.pad #4992
	sub	sp, sp, #4992
	mov	r0, r1
	.pad #16
	sub	sp, sp, #16
	mov	r3, sp
	add	r7, sp, #16
	bl	socketpair(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cbnz	r0, .L2
	mov	r3, sp
	sub	r8, r7, #8
	add	r5, sp, #912
	ldr	r0, [r3]
	bl	close(PLT)
	sub	r3, r7, #9
	add	r7, r7, #4960
	adds	r7, r7, #31
.L3:
	strb	r4, [r3, #1]!
	adds	r4, r4, #7
	cmp	r7, r3
	uxtb	r4, r4
	bne	.L3
	movs	r4, #100
	sub	r5, r5, #912
	movw	r6, #5000
.L5:
	ldr	r0, [r5, #4]
	mov	r1, r8
	movw	r2, #5000
	bl	write(PLT)
	cmp	r0, r6
	bne	.L14
	subs	r4, r4, #1
	bne	.L5
	mov	r0, r4
	bl	_exit(PLT)
.L2:
	mov	r9, sp
	movs	r6, #0
	movw	r10, #35757
	movt	r10, 26843
	mov	r5, r6
	add	r8, sp, #8
	ldr	r0, [r9, #4]
	bl	close(PLT)
.L6:
	ldr	r0, [r9]
	mov	r2, #4096
	mov	r1, r8
	bl	read(PLT)
	cmp	r0, #0
	ble	.L8
	sub	r3, r7, #9
	add	r0, r0, r5
	movw	ip, #5000
.L7:
	smull	r2, lr, r10, r5
	asrs	r2, r5, #31
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	rsb	r2, r2, lr, asr #11
	mls	r2, ip, r2, r5
	adds	r5, r5, #1
	rsb	r2, r2, r2, lsl #3
	uxtb	r2, r2
	cmp	r1, r2
	it	ne
	addne	r6, r6, #1
	cmp	r5, r0
	bne	.L7
	b	.L6
.L8:
	ldr	r1, .L15
	mov	r3, r6
	mov	r2, r5
	movs	r0, #2
.LPIC0:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	waitpid(PLT)
	add	sp, sp, #4992
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L14:
	movs	r0, #1
	bl	_exit(PLT)
.L16:
	.align	2
.L15:
	.word	.LC23-(.LPIC0+4)
	.fnend
	.size	_ZL4muchv, .-_ZL4muchv
	.section	.rodata.str1.4
	.align	2
.LC24:
	.ascii	"%s: %s\012\000"
	.align	2
.LC25:
	.ascii	"%s: %ld\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL3sayPKcl, %function
_ZL3sayPKcl:
	.fnstart
.LFB106:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	subs	r3, r1, #0
	mov	r4, r0
	blt	.L20
	ldr	r1, .L21
	mov	r2, r0
	pop	{r4, lr}
.LPIC2:
	add	r1, pc
	movs	r0, #2
	b	__printf_chk(PLT)
.L20:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L21+4
	mov	r3, r0
	mov	r2, r4
.LPIC1:
	add	r1, pc
	movs	r0, #2
	pop	{r4, lr}
	b	__printf_chk(PLT)
.L22:
	.align	2
.L21:
	.word	.LC25-(.LPIC2+4)
	.word	.LC24-(.LPIC1+4)
	.cantunwind
	.fnend
	.size	_ZL3sayPKcl, .-_ZL3sayPKcl
	.section	.rodata.str1.4
	.align	2
.LC27:
	.ascii	"%s %d %08x %d %08x\012\000"
	.align	2
.LC29:
	.ascii	"%s %d %s\012\000"
	.align	2
.LC30:
	.ascii	"room\000"
	.align	2
.LC31:
	.ascii	"80\000"
	.align	2
.LC32:
	.ascii	"localhost\000"
	.align	2
.LC33:
	.ascii	"info %d\012\000"
	.align	2
.LC34:
	.ascii	"%d %d %d %s %s %d\012\000"
	.align	2
.LC35:
	.ascii	"example\000"
	.align	2
.LC36:
	.ascii	"1234\000"
	.align	2
.LC37:
	.ascii	"10.1.2.3\000"
	.align	2
.LC38:
	.ascii	"%d\012\000"
	.align	2
.LC39:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC40:
	.ascii	"8080\000"
	.align	2
.LC41:
	.ascii	"%d %d\012\000"
	.align	2
.LC42:
	.ascii	"127.0.0.1\000"
	.align	2
.LC43:
	.ascii	"%s %d %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5namesv, %function
_ZL5namesv:
	.fnstart
.LFB113:
	@ args = 0, pretend = 0, frame = 240
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, #0
	ldr	r6, .L49
	.pad #260
	sub	sp, sp, #260
	ldr	r10, .L49+4
.LPIC3:
	add	r6, pc
	add	r4, sp, #40
	mov	r8, r4
.LPIC4:
	add	r10, pc
	add	fp, sp, #132
	add	r5, sp, #192
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	add	r7, sp, #64
	ldm	r6, {r0, r1}
	stm	r4, {r0, r1}
.L24:
	ldr	r4, [r8], #4
	mov	r2, fp
	movs	r0, #2
	str	r9, [sp, #132]
	mov	r1, r4
	str	r9, [sp, #192]
	bl	inet_pton(PLT)
	mov	r1, r5
	mov	r6, r0
	mov	r0, r4
	bl	inet_aton(PLT)
	ldr	r2, [sp, #132]
	ldr	r1, [sp, #192]
	mov	r3, r6
	rev	r6, r2
	mov	r2, r4
	str	r6, [sp]
	rev	r4, r1
	mov	r1, r10
	strd	r0, r4, [sp, #4]
	movs	r0, #2
	bl	__printf_chk(PLT)
	cmp	r8, r7
	bne	.L24
	ldr	ip, .L49+8
	mov	r4, fp
	mov	r6, fp
	ldr	fp, .L49+12
.LPIC5:
	add	ip, pc
	add	r10, sp, #196
	add	ip, ip, #24
.LPIC6:
	add	fp, pc
	add	r8, sp, #100
	mov	r9, #45
	str	r7, [sp, #20]
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	ip, {r0, r1, r2}
	stm	r4, {r0, r1, r2}
	b	.L26
.L25:
	mov	r3, r4
	mov	r2, r7
	mov	r1, fp
	movs	r0, #2
	str	r5, [sp]
	bl	__printf_chk(PLT)
	cmp	r6, r5
	beq	.L48
.L26:
	ldr	r7, [r6], #4
	movs	r2, #42
	movs	r1, #0
	mov	r0, r10
	str	r9, [sp, #192]
	bl	memset(PLT)
	mov	r2, r8
	mov	r1, r7
	movs	r0, #10
	bl	inet_pton(PLT)
	mov	r4, r0
	cmp	r0, #1
	bne	.L25
	movs	r3, #46
	mov	r2, r5
	mov	r1, r8
	movs	r0, #10
	bl	inet_ntop(PLT)
	b	.L25
.L48:
	movs	r3, #4
	add	r2, sp, #28
	movs	r1, #127
	movt	r1, 256
	movs	r0, #2
	str	r1, [sp, #32]
	add	r1, sp, #32
	ldr	r7, [sp, #20]
	bl	inet_ntop(PLT)
	clz	r1, r0
	ldr	r0, .L49+16
	add	fp, sp, #36
	lsrs	r1, r1, #5
	movs	r4, #2
.LPIC7:
	add	r0, pc
	rsbs	r1, r1, #0
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #32
	movs	r1, #0
	mov	r0, r7
	bl	memset(PLT)
	ldr	r1, .L49+20
	ldr	r0, .L49+24
	movs	r3, #0
.LPIC8:
	add	r1, pc
	mov	r2, r7
	str	r3, [sp, #36]
.LPIC9:
	add	r0, pc
	mov	r3, fp
	str	r4, [sp, #68]
	movs	r6, #1
	str	r6, [sp, #72]
	bl	getaddrinfo(PLT)
	ldr	r1, .L49+28
	mov	r2, r0
	mov	r0, r4
.LPIC10:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r4, [sp, #36]
	mov	r0, r4
	cbz	r4, .L27
	ldr	r10, .L49+32
	mov	r3, r5
	mov	r9, #3
	mov	r5, r8
.LPIC11:
	add	r10, pc
	mov	r8, r7
	mov	r7, r3
.L28:
	ldrd	r1, r0, [r4, #16]
	movs	r3, #64
	mov	r2, r7
	movs	r6, #32
	str	r9, [sp, #8]
	strd	r5, r6, [sp]
	bl	getnameinfo(PLT)
	mov	r1, r10
	ldrd	r2, r3, [r4, #4]
	strd	r5, r0, [sp, #8]
	str	r7, [sp, #4]
	movs	r0, #2
	ldr	r6, [r4, #12]
	str	r6, [sp]
	bl	__printf_chk(PLT)
	ldr	r4, [r4, #28]
	cmp	r4, #0
	bne	.L28
	ldr	r0, [sp, #36]
	mov	r7, r8
.L27:
	bl	freeaddrinfo(PLT)
	ldr	r1, .L49+36
	ldr	r0, .L49+40
	mov	r3, fp
.LPIC12:
	add	r1, pc
	movs	r2, #0
.LPIC13:
	add	r0, pc
	str	r2, [sp, #72]
	mov	r2, r7
	movs	r4, #4
	movs	r5, #0
	strd	r4, [sp, #64]
	bl	getaddrinfo(PLT)
	bl	gai_strerror(PLT)
	bl	puts(PLT)
	ldr	r1, .L49+44
	ldr	r0, .L49+48
	mov	r3, fp
	mov	r2, r7
.LPIC14:
	add	r1, pc
.LPIC15:
	add	r0, pc
	bl	getaddrinfo(PLT)
	ldr	r1, .L49+52
	mov	r2, r0
	movs	r0, #2
.LPIC16:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r4, [sp, #36]
	mov	r0, r4
	cbz	r4, .L29
	ldr	r6, .L49+56
.LPIC17:
	add	r6, pc
.L30:
	ldr	r1, [r4, #16]
	movs	r0, #2
	ldrd	r2, r3, [r4, #4]
	str	r1, [sp, #4]
	mov	r1, r6
	ldr	r5, [r4, #12]
	str	r5, [sp]
	bl	__printf_chk(PLT)
	ldr	r4, [r4, #28]
	cmp	r4, #0
	bne	.L30
	ldr	r0, [sp, #36]
.L29:
	bl	freeaddrinfo(PLT)
	ldr	r1, .L49+60
	movs	r0, #1
	mov	r3, fp
	str	r0, [sp, #64]
.LPIC18:
	add	r1, pc
	str	r0, [sp, #72]
	mov	r2, r7
	movs	r0, #0
	bl	getaddrinfo(PLT)
	ldr	r4, [sp, #36]
	mov	r0, r4
	cbz	r4, .L31
	ldr	r5, .L49+64
.LPIC19:
	add	r5, pc
.L32:
	ldr	r3, [r4, #20]
	mov	r1, r5
	ldr	r2, [r4, #4]
	movs	r0, #2
	ldrh	r3, [r3, #2]
	rev16	r3, r3
	uxth	r3, r3
	bl	__printf_chk(PLT)
	ldr	r4, [r4, #28]
	cmp	r4, #0
	bne	.L32
	ldr	r0, [sp, #36]
.L31:
	bl	freeaddrinfo(PLT)
	movs	r1, #0
	mov	r3, fp
	mov	r2, r7
	mov	r0, r1
	bl	getaddrinfo(PLT)
	bl	gai_strerror(PLT)
	bl	puts(PLT)
	ldr	r0, .L49+68
.LPIC20:
	add	r0, pc
	bl	gethostbyname(PLT)
	mov	r4, r0
	ldr	r1, .L49+72
	movs	r0, #2
	ldr	r3, [r4, #8]
.LPIC21:
	add	r1, pc
	ldr	r2, [r4]
	ldr	r4, [r4, #12]
	str	r4, [sp]
	bl	__printf_chk(PLT)
	add	sp, sp, #260
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L50:
	.align	2
.L49:
	.word	.LANCHOR0-(.LPIC3+4)
	.word	.LC27-(.LPIC4+4)
	.word	.LANCHOR0-(.LPIC5+4)
	.word	.LC29-(.LPIC6+4)
	.word	.LC30-(.LPIC7+4)
	.word	.LC31-(.LPIC8+4)
	.word	.LC32-(.LPIC9+4)
	.word	.LC33-(.LPIC10+4)
	.word	.LC34-(.LPIC11+4)
	.word	.LC31-(.LPIC12+4)
	.word	.LC35-(.LPIC13+4)
	.word	.LC36-(.LPIC14+4)
	.word	.LC37-(.LPIC15+4)
	.word	.LC38-(.LPIC16+4)
	.word	.LC39-(.LPIC17+4)
	.word	.LC40-(.LPIC18+4)
	.word	.LC41-(.LPIC19+4)
	.word	.LC42-(.LPIC20+4)
	.word	.LC43-(.LPIC21+4)
	.fnend
	.size	_ZL5namesv, .-_ZL5namesv
	.section	.rodata.str1.4
	.align	2
.LC44:
	.ascii	"pair\000"
	.align	2
.LC45:
	.ascii	"sendmsg\000"
	.align	2
.LC46:
	.ascii	"recvmsg\000"
	.align	2
.LC47:
	.ascii	"rights %d %c\012\000"
	.align	2
.LC48:
	.ascii	"through\000"
	.align	2
.LC49:
	.ascii	"pipe\000"
	.align	2
.LC50:
	.ascii	"closed\000"
	.align	2
.LC51:
	.ascii	"peer %d\012\000"
	.align	2
.LC52:
	.ascii	"socket %d\012\000"
	.align	2
.LC53:
	.ascii	"seek\000"
	.align	2
.LC54:
	.ascii	"end\000"
	.align	2
.LC55:
	.ascii	"/tmp/lasm-socket-%d\000"
	.align	2
.LC56:
	.ascii	"bind\000"
	.align	2
.LC57:
	.ascii	"file %d\012\000"
	.align	2
.LC58:
	.ascii	"too early\000"
	.align	2
.LC59:
	.ascii	"connect\000"
	.align	2
.LC60:
	.ascii	"over a file\000"
	.align	2
.LC61:
	.ascii	"select\000"
	.align	2
.LC62:
	.ascii	"read\000"
	.align	2
.LC63:
	.ascii	"in use\000"
	.align	2
.LC64:
	.ascii	"unlinked\000"
	.align	2
.LC65:
	.ascii	"packets\000"
	.align	2
.LC66:
	.ascii	"first\000"
	.align	2
.LC67:
	.ascii	"second\000"
	.align	2
.LC68:
	.ascii	"one\000"
	.align	2
.LC69:
	.ascii	"two\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6unixesv, %function
_ZL6unixesv:
	.fnstart
.LFB111:
	@ args = 0, pretend = 0, frame = 488
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r1, #1
	movs	r2, #0
	.pad #500
	sub	sp, sp, #500
	mov	r0, r1
	add	r5, sp, #28
	add	r9, sp, #36
	mov	r3, r5
	add	r10, sp, #23
	bl	socketpair(PLT)
	mov	r1, r0
	ldr	r0, .L56
	movs	r4, #0
	add	r6, sp, #84
	mov	fp, #16
.LPIC22:
	add	r0, pc
	add	r8, sp, #64
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r9
	bl	pipe(PLT)
	add	r3, sp, #112
	mov	r0, r3
	movs	r2, #32
	movs	r1, #0
	str	r3, [sp, #12]
	movs	r3, #70
	strb	r3, [r10]
	bl	memset(PLT)
	mov	r2, r4
	ldr	r3, [r9, #4]
	mov	r1, r6
	ldr	r0, [r5]
	add	ip, sp, #44
	strd	r4, r4, [sp, #84]
	str	ip, [sp, #92]
	str	r4, [sp, #108]
	str	r3, [sp, #76]
	movs	r3, #1
	str	r10, [sp, #44]
	str	r3, [sp, #48]
	str	r3, [sp, #68]
	str	r3, [sp, #72]
	str	r3, [sp, #96]
	str	r8, [sp, #100]
	str	fp, [sp, #104]
	str	fp, [sp, #64]
	bl	__sendmsg64(PLT)
	mov	r1, r0
	ldr	r0, .L56+4
.LPIC23:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, [r9, #4]
	bl	close(PLT)
	mov	r2, r4
	mov	r1, r6
	ldr	r0, [r5, #4]
	strd	r4, r4, [sp, #64]
	strd	r4, r4, [sp, #72]
	str	fp, [sp, #104]
	bl	__recvmsg64(PLT)
	mov	r1, r0
	ldr	r0, .L56+8
.LPIC24:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r3, [sp, #104]
	cmp	r3, #11
	itt	ls
	movls	r2, r4
	movls	r4, #-1
	bls	.L52
	ldr	r2, [sp, #100]
	cmp	r2, #0
	beq	.L54
	ldr	r3, [r2, #8]
	ldr	r4, [r2, #12]	@ unaligned
	subs	r3, r3, #1
	rsbs	r2, r3, #0
	adcs	r2, r2, r3
.L52:
	ldr	r1, .L56+12
	movs	r0, #2
	ldrb	r3, [r10]	@ zero_extendqisi2
	add	fp, sp, #256
.LPIC25:
	add	r1, pc
	add	r8, sp, #144
	bl	__printf_chk(PLT)
	ldr	r1, .L56+16
	movs	r2, #7
	mov	r0, r4
.LPIC26:
	add	r1, pc
	bl	write(PLT)
	mov	r0, r4
	bl	close(PLT)
	ldr	r6, [sp, #12]
	movs	r2, #32
	ldr	r0, [r9]
	mov	r1, r6
	add	r4, sp, #52
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L56+20
.LPIC27:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #32
	mov	r1, r6
	ldr	r0, [r9]
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L56+24
	add	r9, sp, #146
.LPIC28:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	add	r2, sp, #24
	str	r2, [sp]
	mov	r3, r4
	movs	r2, #17
	movs	r1, #12
	ldr	r0, [r5]
	str	r1, [sp, #24]
	movs	r1, #1
	bl	__getsockopt64(PLT)
	ldr	r4, [sp, #52]
	bl	getpid(PLT)
	ldr	r1, .L56+28
	subs	r2, r4, r0
	movs	r0, #2
	clz	r2, r2
.LPIC29:
	add	r1, pc
	movs	r4, #0
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	mov	r1, fp
	ldr	r0, [r5]
	bl	__fstat64_time64(PLT)
	ldr	r2, [sp, #272]
	ldr	r1, .L56+32
	movs	r0, #2
	and	r2, r2, #61440
	sub	r2, r2, #49152
.LPIC30:
	add	r1, pc
	clz	r2, r2
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	str	r4, [sp]
	movs	r3, #0
	movs	r2, #0
	ldr	r0, [r5]
	bl	lseek64(PLT)
	mov	r1, r0
	ldr	r0, .L56+36
.LPIC31:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, [r5]
	bl	close(PLT)
	movs	r2, #1
	mov	r1, r6
	ldr	r0, [r5, #4]
	str	r6, [sp, #12]
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L56+40
	movs	r6, #1
.LPIC32:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, [r5, #4]
	bl	close(PLT)
	mov	r1, r4
	movs	r2, #108
	mov	r0, r9
	bl	memset(PLT)
	strh	r6, [sp, #144]	@ movhi
	bl	getpid(PLT)
	ldr	r3, .L56+44
	str	r0, [sp, #4]
	movs	r2, #2
.LPIC33:
	add	r3, pc
	str	r3, [sp]
	movs	r3, #108
	mov	r0, r9
	mov	r1, r3
	bl	__snprintf_chk(PLT)
	mov	r2, r4
	mov	r1, r6
	mov	r0, r6
	bl	socket(PLT)
	movs	r2, #110
	mov	r1, r8
	mov	r10, r0
	bl	bind(PLT)
	mov	r1, r0
	ldr	r0, .L56+48
.LPIC34:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, fp
	mov	r0, r9
	bl	__stat64_time64(PLT)
	ldr	r2, [sp, #272]
	ldr	r1, .L56+52
	movs	r0, #2
	and	r2, r2, #61440
	sub	r2, r2, #49152
.LPIC35:
	add	r1, pc
	clz	r2, r2
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	mov	r2, r4
	mov	r1, r6
	mov	r0, r6
	bl	socket(PLT)
	movs	r2, #110
	mov	r1, r8
	mov	fp, r0
	bl	connect(PLT)
	mov	r1, r0
	ldr	r0, .L56+56
.LPIC36:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r1, #5
	mov	r0, r10
	bl	listen(PLT)
	movs	r2, #110
	mov	r1, r8
	mov	r0, fp
	bl	connect(PLT)
	mov	r1, r0
	ldr	r0, .L56+60
.LPIC37:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r4
	mov	r1, r4
	mov	r0, r10
	bl	accept(PLT)
	ldr	r1, .L56+64
	mov	r10, r0
	movs	r2, #11
	mov	r0, fp
.LPIC38:
	add	r1, pc
	add	fp, sp, #368
	bl	write(PLT)
	mov	r1, r4
	movs	r2, #128
	mov	r0, fp
	bl	memset(PLT)
	mov	r0, r10
	bl	__fdelt_chk(PLT)
	add	r3, sp, #496
	add	r0, r3, r0, lsl #2
	str	r4, [sp]
	and	r2, r10, #31
	mov	r3, r4
	mov	r1, fp
	ldr	r7, [r0, #-128]
	lsl	r2, r6, r2
	orrs	r2, r2, r7
	str	r2, [r0, #-128]
	mov	r2, r4
	add	r0, r10, r6
	bl	__select64(PLT)
	mov	r1, r0
	ldr	r0, .L56+68
.LPIC39:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r7, [sp, #12]
	movs	r2, #32
	mov	r0, r10
	mov	r1, r7
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L56+72
.LPIC40:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r4
	mov	r1, r6
	mov	r0, r6
	bl	socket(PLT)
	movs	r2, #110
	mov	r1, r8
	mov	r10, r0
	bl	bind(PLT)
	mov	r1, r0
	ldr	r0, .L56+76
.LPIC41:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r9
	bl	unlink(PLT)
	mov	r1, r8
	movs	r2, #110
	mov	r0, r10
	bl	connect(PLT)
	mov	r1, r0
	ldr	r0, .L56+80
.LPIC42:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r5
	mov	r2, r4
	mov	r0, r6
	movs	r1, #5
	bl	socketpair(PLT)
	mov	r1, r0
	ldr	r0, .L56+84
.LPIC43:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L56+88
	mov	r3, r4
	ldr	r0, [r5]
	movs	r2, #5
.LPIC44:
	add	r1, pc
	bl	send(PLT)
	ldr	r1, .L56+92
	mov	r3, r4
	ldr	r0, [r5]
	movs	r2, #6
.LPIC45:
	add	r1, pc
	bl	send(PLT)
	mov	r3, r4
	movs	r2, #32
	mov	r1, r7
	ldr	r0, [r5, #4]
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, .L56+96
.LPIC46:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	movs	r2, #32
	mov	r1, r7
	ldr	r0, [r5, #4]
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, .L56+100
.LPIC47:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	add	sp, sp, #500
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L54:
	mov	r4, #-1
	b	.L52
.L57:
	.align	2
.L56:
	.word	.LC44-(.LPIC22+4)
	.word	.LC45-(.LPIC23+4)
	.word	.LC46-(.LPIC24+4)
	.word	.LC47-(.LPIC25+4)
	.word	.LC48-(.LPIC26+4)
	.word	.LC49-(.LPIC27+4)
	.word	.LC50-(.LPIC28+4)
	.word	.LC51-(.LPIC29+4)
	.word	.LC52-(.LPIC30+4)
	.word	.LC53-(.LPIC31+4)
	.word	.LC54-(.LPIC32+4)
	.word	.LC55-(.LPIC33+4)
	.word	.LC56-(.LPIC34+4)
	.word	.LC57-(.LPIC35+4)
	.word	.LC58-(.LPIC36+4)
	.word	.LC59-(.LPIC37+4)
	.word	.LC60-(.LPIC38+4)
	.word	.LC61-(.LPIC39+4)
	.word	.LC62-(.LPIC40+4)
	.word	.LC63-(.LPIC41+4)
	.word	.LC64-(.LPIC42+4)
	.word	.LC65-(.LPIC43+4)
	.word	.LC66-(.LPIC44+4)
	.word	.LC67-(.LPIC45+4)
	.word	.LC68-(.LPIC46+4)
	.word	.LC69-(.LPIC47+4)
	.fnend
	.size	_ZL6unixesv, .-_ZL6unixesv
	.section	.rodata.str1.4
	.align	2
.LC70:
	.ascii	"listen\000"
	.align	2
.LC71:
	.ascii	"named %d %s %d\012\000"
	.align	2
.LC72:
	.ascii	"r+\000"
	.align	2
.LC73:
	.ascii	"hello\000"
	.align	2
.LC74:
	.ascii	"GET /%s\012\000"
	.align	2
.LC75:
	.ascii	"child: %s\000"
	.align	2
.LC76:
	.ascii	"from %s %d\012\000"
	.align	2
.LC77:
	.ascii	"server: %ld %s\000"
	.align	2
.LC78:
	.ascii	"one\012two\012\000"
	.align	2
.LC79:
	.ascii	"shutdown %d left %d\012\000"
	.align	2
.LC80:
	.ascii	"refused\000"
	.align	2
.LC81:
	.ascii	"nobody\000"
	.align	2
.LC82:
	.ascii	"taken\000"
	.align	2
.LC83:
	.ascii	"under way\000"
	.align	2
.LC84:
	.ascii	"poll %d %x %x\012\000"
	.align	2
.LC85:
	.ascii	"error %d\012\000"
	.align	2
.LC86:
	.ascii	"nothing yet\000"
	.align	2
.LC87:
	.ascii	"cloexec %d\012\000"
	.align	2
.LC88:
	.ascii	"too late\000"
	.align	2
.LC89:
	.ascii	"abcdef\000"
	.align	2
.LC90:
	.ascii	"peek\000"
	.align	2
.LC91:
	.ascii	"whole\000"
	.align	2
.LC92:
	.ascii	"%.6s\012\000"
	.align	2
.LC93:
	.ascii	"poll %d\000"
	.align	2
.LC94:
	.ascii	" %x\012\000"
	.align	2
.LC95:
	.ascii	"x\000"
	.align	2
.LC96:
	.ascii	"broken\000"
	.align	2
.LC97:
	.ascii	"kind %d listens %d\012\000"
	.align	2
.LC98:
	.ascii	"no delay %d\012\000"
	.align	2
.LC99:
	.ascii	"ping!\000"
	.align	2
.LC100:
	.ascii	"sendto\000"
	.align	2
.LC101:
	.ascii	"\000"
	.align	2
.LC102:
	.ascii	"empty\000"
	.align	2
.LC103:
	.ascii	"cut\000"
	.align	2
.LC104:
	.ascii	"%s from %s\012\000"
	.align	2
.LC105:
	.ascii	"none\000"
	.align	2
.LC106:
	.ascii	"pong\000"
	.align	2
.LC107:
	.ascii	"reply\000"
	.align	2
.LC108:
	.ascii	"got\000"
	.align	2
.LC109:
	.ascii	"unconnected\000"
	.align	2
.LC110:
	.ascii	"xyz\000"
	.align	2
.LC111:
	.ascii	"send\000"
	.align	2
.LC112:
	.ascii	"gone\000"
	.align	2
.LC113:
	.ascii	"/dev/null\000"
	.align	2
.LC114:
	.ascii	"no socket\000"
	.align	2
.LC115:
	.ascii	"family\000"
	.align	2
.LC116:
	.ascii	"protocol\000"
	.align	2
.LC117:
	.ascii	"bad number\000"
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
.LFB114:
	@ args = 0, pretend = 0, frame = 160
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L65
	movs	r3, #0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r1, r3
	ldr	r4, .L65+4
.LPIC48:
	add	r0, pc
	.pad #172
	sub	sp, sp, #172
	movs	r2, #1
	movs	r6, #1
	movs	r5, #2
	ldr	r10, [r0, r4]
	movs	r4, #0
	ldr	r0, [r10]
	bl	setvbuf(PLT)
	movs	r2, #0
	movs	r1, #1
	movs	r0, #2
	bl	socket(PLT)
	add	r3, sp, #56
	movs	r2, #4
	mov	r1, r6
	str	r2, [sp]
	movs	r2, #2
	mov	r8, r0
	str	r3, [sp, #24]
	str	r6, [sp, #56]
	bl	__setsockopt64(PLT)
	add	r2, sp, #72
	mov	r0, r8
	mov	r7, r2
	str	r2, [sp, #12]
	mov	r1, r7
	movs	r2, #16
	add	r3, sp, #80
	strd	r4, r4, [sp, #80]
	str	r3, [sp, #40]
	movs	r3, #127
	movt	r3, 256
	str	r5, [sp, #72]
	str	r3, [sp, #32]
	mov	fp, r7
	str	r3, [sp, #76]
	bl	bind(PLT)
	mov	r1, r0
	ldr	r0, .L65+8
.LPIC49:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r1, #4
	mov	r0, r8
	bl	listen(PLT)
	mov	r1, r0
	ldr	r0, .L65+12
.LPIC50:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	add	r3, sp, #60
	mov	r2, r3
	mov	r1, r7
	mov	r0, r8
	str	r3, [sp, #36]
	movs	r7, #16
	str	r7, [sp, #60]
	bl	getsockname(PLT)
	ldrh	r9, [sp, #74]
	ldr	r0, [sp, #76]
	subs	r9, r9, r4
	it	ne
	movne	r9, #1
	bl	inet_ntoa(PLT)
	ldr	r1, [sp, #60]
	mov	r3, r0
	str	r1, [sp]
	mov	r2, r9
	ldr	r1, .L65+16
	mov	r0, r5
.LPIC51:
	add	r1, pc
	bl	__printf_chk(PLT)
	bl	fork(PLT)
	mov	r9, r0
	cmp	r0, #0
	bne	.L59
	mov	r2, r0
	mov	r1, r6
	mov	r0, r5
	bl	socket(PLT)
	mov	r2, r7
	mov	r1, fp
	mov	r4, r0
	bl	connect(PLT)
	cmp	r0, #0
	bne	.L64
	ldr	r1, .L65+20
	mov	r0, r4
	ldr	r6, .L65+24
	add	r4, sp, #104
.LPIC52:
	add	r1, pc
	bl	fdopen(PLT)
	ldr	r3, .L65+28
	ldr	r2, .L65+32
	mov	r1, r5
.LPIC53:
	add	r3, pc
	mov	r5, r0
.LPIC54:
	add	r2, pc
.LPIC55:
	add	r6, pc
	bl	__fprintf_chk(PLT)
	mov	r0, r5
	bl	fflush(PLT)
	b	.L61
.L62:
	mov	r2, r4
	mov	r1, r6
	movs	r0, #2
	bl	__printf_chk(PLT)
.L61:
	mov	r2, r5
	movs	r1, #64
	mov	r0, r4
	bl	fgets(PLT)
	cmp	r0, #0
	bne	.L62
	ldr	r0, [r10]
	bl	fflush(PLT)
	movs	r0, #7
	bl	_exit(PLT)
.L66:
	.align	2
.L65:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC48+4)
	.word	stdout(GOT)
	.word	.LC56-(.LPIC49+4)
	.word	.LC70-(.LPIC50+4)
	.word	.LC71-(.LPIC51+4)
	.word	.LC72-(.LPIC52+4)
	.word	.LC75-(.LPIC55+4)
	.word	.LC73-(.LPIC53+4)
	.word	.LC74-(.LPIC54+4)
.L59:
	add	r1, sp, #88
	ldr	r2, [sp, #36]
	mov	r0, r8
	str	r1, [sp, #16]
	str	r7, [sp, #60]
	bl	accept(PLT)
	mov	r10, r0
	ldr	r0, [sp, #92]
	bl	inet_ntoa(PLT)
	ldrh	r3, [sp, #90]
	ldr	r1, .L67+16
	add	fp, sp, #104
	subs	r3, r3, #0
	mov	r2, r0
	it	ne
	movne	r3, #1
.LPIC56:
	add	r1, pc
	mov	r0, r5
	bl	__printf_chk(PLT)
	mov	r1, r4
	movs	r2, #64
	mov	r0, fp
	bl	memset(PLT)
	mov	r1, fp
	movs	r2, #63
	mov	r0, r10
	bl	read(PLT)
	ldr	r1, .L67+20
	mov	r3, fp
	mov	r2, r0
.LPIC57:
	add	r1, pc
	mov	r0, r5
	bl	__printf_chk(PLT)
	ldr	r1, .L67+24
	movs	r2, #8
	mov	r0, r10
.LPIC58:
	add	r1, pc
	bl	write(PLT)
	mov	r1, r6
	mov	r0, r10
	bl	shutdown(PLT)
	mov	r3, r0
	mov	r0, r9
	mov	r9, r3
	add	r3, sp, #64
	mov	r2, r4
	mov	r1, r3
	str	r3, [sp, #20]
	bl	waitpid(PLT)
	ldr	r1, .L67+28
	ldrb	r3, [sp, #65]	@ zero_extendqisi2
	mov	r2, r9
.LPIC59:
	add	r1, pc
	mov	r0, r5
	bl	__printf_chk(PLT)
	movs	r2, #64
	mov	r1, fp
	mov	r0, r10
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L67+32
.LPIC60:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r10
	bl	close(PLT)
	mov	r0, r8
	bl	close(PLT)
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	bl	socket(PLT)
	mov	r2, r7
	ldr	r1, [sp, #12]
	mov	r8, r0
	bl	connect(PLT)
	mov	r1, r0
	ldr	r0, .L67+36
.LPIC61:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r8
	bl	close(PLT)
	mov	r2, r4
	mov	r0, r5
	movw	r1, #2049
	bl	socket(PLT)
	ldr	r10, [sp, #16]
	ldr	r2, [sp, #32]
	mov	r8, r0
	mov	r1, r10
	str	r2, [sp, #92]
	mov	r2, r7
	str	r5, [sp, #88]
	str	r4, [sp, #100]
	str	r4, [sp, #96]
	bl	bind(PLT)
	mov	r1, r6
	mov	r0, r8
	bl	listen(PLT)
	add	r0, sp, #48
	mov	r1, r10
	mov	r2, r0
	str	r0, [sp, #28]
	mov	r0, r8
	str	r7, [sp, #48]
	bl	getsockname(PLT)
	mov	r2, r4
	mov	r1, r4
	mov	r0, r8
	bl	accept(PLT)
	mov	r1, r0
	ldr	r0, .L67+40
.LPIC62:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	bl	socket(PLT)
	mov	r2, r7
	mov	r1, r10
	mov	r9, r0
	str	r10, [sp, #16]
	bl	bind(PLT)
	mov	r1, r0
	ldr	r0, .L67+44
.LPIC63:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r9
	bl	close(PLT)
	mov	r2, r4
	mov	r0, r5
	movw	r1, #2049
	bl	socket(PLT)
	mov	r2, r7
	ldr	r1, [sp, #16]
	mov	r10, r0
	bl	connect(PLT)
	mov	r1, r0
	ldr	r0, .L67+48
.LPIC64:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r5
	mov	r2, #1000
	mov	r0, fp
	mov	ip, #5	@ movhi
	str	r4, [sp, #110]	@ unaligned
	strh	ip, [sp, #116]	@ movhi
	str	r8, [sp, #104]
	str	r10, [sp, #112]
	strh	r4, [sp, #118]	@ movhi
	strh	r6, [sp, #108]	@ movhi
	bl	poll(PLT)
	ldr	r1, .L67+52
	mov	r2, r0
	ldrsh	r3, [sp, #118]
	mov	r0, r5
	str	r3, [sp]
.LPIC65:
	add	r1, pc
	ldrsh	r3, [sp, #110]
	bl	__printf_chk(PLT)
	ldr	r0, [sp, #28]
	mov	ip, #4
	str	ip, [sp, #48]
	add	ip, sp, #52
	mov	r1, r6
	mov	r3, ip
	str	r0, [sp]
	movs	r2, #4
	mov	r0, r10
	str	ip, [sp, #44]
	mov	ip, #-1
	str	ip, [sp, #52]
	bl	__getsockopt64(PLT)
	ldr	r1, .L67+56
	mov	r0, r5
	ldr	r2, [sp, #52]
.LPIC66:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r2, r4
	mov	r1, r4
	mov	r3, #524288
	mov	r0, r8
	bl	accept4(PLT)
	mov	r3, r4
	mov	r9, r0
	movs	r2, #4
	ldr	r1, [sp, #44]
	mov	r0, r10
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, .L67+60
.LPIC67:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r6
	mov	r0, r9
	bl	__fcntl_time64(PLT)
	ldr	r1, .L67+64
	mov	r2, r0
	mov	r0, r5
.LPIC68:
	add	r1, pc
	bl	__printf_chk(PLT)
	vldr.64	d7, .L67	@ int
	ldr	r3, [sp, #12]
	mov	r1, r6
	movs	r2, #66
	mov	r0, r9
	vstr.64	d7, [sp, #72]	@ int
	vldr.64	d7, .L67+8	@ int
	str	r7, [sp]
	vstr.64	d7, [sp, #80]	@ int
	bl	__setsockopt64(PLT)
	mov	r3, r4
	ldr	r1, [sp, #44]
	movs	r2, #4
	mov	r0, r9
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, .L67+68
.LPIC69:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L67+72
	mov	r3, r4
	movs	r2, #6
.LPIC70:
	add	r1, pc
	mov	r0, r10
	bl	send(PLT)
	mov	r3, r5
	ldr	r1, [sp, #20]
	movs	r2, #3
	mov	r0, r9
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, .L67+76
.LPIC71:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, #256
	ldr	r1, [sp, #20]
	movs	r2, #6
	mov	r0, r9
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, .L67+80
.LPIC72:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L67+84
	ldr	r2, [sp, #20]
	mov	r0, r5
.LPIC73:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, r10
	bl	close(PLT)
	mov	r2, r4
	mov	r1, r6
	mov	r0, fp
	movw	r3, #8193
	str	r9, [sp, #104]
	str	r3, [sp, #108]
	bl	poll(PLT)
	ldr	r1, .L67+88
	mov	r2, r0
	mov	r0, r5
	ldr	r10, .L67+92
.LPIC74:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r1, .L67+96
	ldrsh	r2, [sp, #110]
	mov	r0, r5
.LPIC75:
	add	r1, pc
.LPIC76:
	add	r10, pc
	bl	__printf_chk(PLT)
	mov	r1, r6
	movs	r0, #13
	bl	signal(PLT)
	mov	r3, r4
	mov	r2, r6
	mov	r1, r10
	mov	r0, r9
	bl	send(PLT)
	movw	r0, #10000
	bl	usleep(PLT)
	mov	r2, r6
	mov	r3, #16384
	mov	r1, r10
	mov	r0, r9
	bl	send(PLT)
	mov	r1, r0
	ldr	r0, .L67+100
.LPIC78:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, [sp, #28]
	ldr	r3, [sp, #24]
	mov	r1, r6
	str	r0, [sp]
	movs	r2, #3
	mov	r0, r8
	mov	ip, #4
	str	ip, [sp, #48]
	bl	__getsockopt64(PLT)
	ldr	r0, [sp, #28]
	mov	r1, r6
	ldr	r3, [sp, #36]
	movs	r2, #30
	str	r0, [sp]
	mov	r0, r8
	bl	__getsockopt64(PLT)
	ldr	r1, .L67+104
	ldrd	r2, r3, [sp, #56]
.LPIC79:
	add	r1, pc
	mov	r0, r5
	bl	__printf_chk(PLT)
	mov	ip, #4
	ldr	r3, [sp, #24]
	mov	r2, r6
	str	ip, [sp]
	movs	r1, #6
	mov	r0, r8
	bl	__setsockopt64(PLT)
	ldr	r0, [sp, #28]
	ldr	r3, [sp, #24]
	mov	r2, r6
	str	r0, [sp]
	movs	r1, #6
	mov	r0, r8
	bl	__getsockopt64(PLT)
	ldr	r2, [sp, #56]
	ldr	r1, .L67+108
	mov	r0, r5
	subs	r2, r2, #0
	it	ne
	movne	r2, #1
.LPIC80:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, r9
	bl	close(PLT)
	mov	r0, r8
	bl	close(PLT)
	mov	r2, r4
	mov	r1, r5
	mov	r0, r5
	bl	socket(PLT)
	mov	r2, r4
	mov	r9, r0
	mov	r1, r5
	mov	r0, r5
	bl	socket(PLT)
	ldr	r1, [sp, #40]
	ldr	r2, [sp, #32]
	mov	r8, r0
	mov	r0, r9
	str	r4, [r1, #4]
	ldr	r1, [sp, #12]
	str	r2, [sp, #76]
	mov	r2, r7
	str	r5, [sp, #72]
	str	r4, [sp, #80]
	bl	bind(PLT)
	ldr	r2, [sp, #20]
	mov	r0, r9
	ldr	r1, [sp, #12]
	str	r7, [sp, #64]
	bl	getsockname(PLT)
	ldr	r1, .L67+112
	movs	r2, #5
	ldr	r3, [sp, #12]
	mov	r0, r8
	str	r3, [sp]
.LPIC81:
	add	r1, pc
	mov	r3, r4
	str	r7, [sp, #4]
	bl	sendto(PLT)
	mov	r1, r0
	ldr	r0, .L67+116
.LPIC82:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L67+120
	ldr	r3, [sp, #12]
	mov	r2, r4
	str	r3, [sp]
.LPIC83:
	add	r1, pc
	mov	r3, r4
	mov	r0, r8
	str	r7, [sp, #4]
	bl	sendto(PLT)
	mov	r1, r0
	ldr	r0, .L67+124
.LPIC84:
	add	r0, pc
	str	r0, [sp, #24]
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, [sp, #20]
	str	r2, [sp, #4]
	movs	r3, #32
	ldr	r2, [sp, #16]
	mov	r1, fp
	str	r2, [sp]
	mov	r0, r9
	movs	r2, #3
	strd	r4, r4, [sp, #104]
	strd	r4, r4, [sp, #112]
	str	r7, [sp, #64]
	bl	recvfrom(PLT)
	mov	r1, r0
	ldr	r0, .L67+128
.LPIC85:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, [sp, #92]
	bl	inet_ntoa(PLT)
	ldr	r1, .L67+132
	mov	r3, r0
	mov	r2, fp
.LPIC86:
	add	r1, pc
	mov	r0, r5
	bl	__printf_chk(PLT)
	mov	r3, r4
	mov	r2, r7
	mov	r1, fp
	mov	r0, r9
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, [sp, #24]
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r7
	movs	r3, #64
	mov	r1, fp
	mov	r0, r9
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, .L67+136
.LPIC88:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L67+140
	ldr	r2, [sp, #16]
	mov	r0, r9
	ldr	r3, [sp, #64]
.LPIC89:
	add	r1, pc
	str	r2, [sp]
	movs	r2, #4
	str	r3, [sp, #4]
	mov	r3, r4
	bl	sendto(PLT)
	mov	r1, r0
	ldr	r0, .L67+144
.LPIC90:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r7
	mov	r1, fp
	mov	r0, r8
	bl	read(PLT)
	ldr	r2, .L67+148
	mov	r1, r0
.LPIC91:
	add	r2, pc
	str	r2, [sp, #16]
	mov	r0, r2
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r6
	mov	r1, r10
	mov	r0, r8
	bl	send(PLT)
	mov	r1, r0
	ldr	r0, .L67+152
.LPIC93:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r7
	ldr	r1, [sp, #12]
	mov	r0, r8
	bl	connect(PLT)
	mov	r1, r0
	ldr	r0, .L67+156
.LPIC94:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L67+160
	mov	r3, r4
	movs	r2, #3
.LPIC95:
	add	r1, pc
	mov	r0, r8
	bl	send(PLT)
	mov	r1, r0
	ldr	r0, .L67+164
.LPIC96:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r7
	mov	r1, fp
	mov	r0, r9
	bl	recv(PLT)
	mov	r1, r0
	ldr	r0, [sp, #16]
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r9
	bl	close(PLT)
	mov	r3, r4
	mov	r2, r6
	mov	r1, r10
	mov	r0, r8
	bl	send(PLT)
	mov	r3, r4
	mov	r2, r6
	mov	r1, r10
	mov	r0, r8
	bl	send(PLT)
	mov	r1, r0
	ldr	r0, .L67+168
.LPIC100:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r8
	bl	close(PLT)
	bl	_ZL6unixesv(PLT)
	bl	_ZL4muchv(PLT)
	bl	_ZL5namesv(PLT)
	ldr	r0, .L67+172
	mov	r1, r5
.LPIC101:
	add	r0, pc
	bl	open64(PLT)
	mov	r1, r6
	bl	listen(PLT)
	mov	r1, r0
	ldr	r0, .L67+176
.LPIC102:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r4
	mov	r1, r6
	movs	r0, #77
	bl	socket(PLT)
	mov	r1, r0
	ldr	r0, .L67+180
.LPIC103:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #17
	mov	r1, r6
	mov	r0, r5
	bl	socket(PLT)
	mov	r1, r0
	ldr	r0, .L67+184
.LPIC104:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	bl	socket(PLT)
	b	.L68
.L69:
	.align	3
.L67:
	.word	0
	.word	0
	.word	20000
	.word	0
	.word	.LC76-(.LPIC56+4)
	.word	.LC77-(.LPIC57+4)
	.word	.LC78-(.LPIC58+4)
	.word	.LC79-(.LPIC59+4)
	.word	.LC54-(.LPIC60+4)
	.word	.LC80-(.LPIC61+4)
	.word	.LC81-(.LPIC62+4)
	.word	.LC82-(.LPIC63+4)
	.word	.LC83-(.LPIC64+4)
	.word	.LC84-(.LPIC65+4)
	.word	.LC85-(.LPIC66+4)
	.word	.LC86-(.LPIC67+4)
	.word	.LC87-(.LPIC68+4)
	.word	.LC88-(.LPIC69+4)
	.word	.LC89-(.LPIC70+4)
	.word	.LC90-(.LPIC71+4)
	.word	.LC91-(.LPIC72+4)
	.word	.LC92-(.LPIC73+4)
	.word	.LC93-(.LPIC74+4)
	.word	.LC95-(.LPIC76+4)
	.word	.LC94-(.LPIC75+4)
	.word	.LC96-(.LPIC78+4)
	.word	.LC97-(.LPIC79+4)
	.word	.LC98-(.LPIC80+4)
	.word	.LC99-(.LPIC81+4)
	.word	.LC100-(.LPIC82+4)
	.word	.LC101-(.LPIC83+4)
	.word	.LC102-(.LPIC84+4)
	.word	.LC103-(.LPIC85+4)
	.word	.LC104-(.LPIC86+4)
	.word	.LC105-(.LPIC88+4)
	.word	.LC106-(.LPIC89+4)
	.word	.LC107-(.LPIC90+4)
	.word	.LC108-(.LPIC91+4)
	.word	.LC109-(.LPIC93+4)
	.word	.LC59-(.LPIC94+4)
	.word	.LC110-(.LPIC95+4)
	.word	.LC111-(.LPIC96+4)
	.word	.LC112-(.LPIC100+4)
	.word	.LC113-(.LPIC101+4)
	.word	.LC114-(.LPIC102+4)
	.word	.LC115-(.LPIC103+4)
	.word	.LC116-(.LPIC104+4)
.L68:
	mov	r2, r4
	mov	r5, r0
	mov	r1, r4
	movs	r0, #99
	bl	connect(PLT)
	mov	r1, r0
	ldr	r0, .L70
.LPIC105:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r5
	bl	close(PLT)
	mov	r0, r4
	add	sp, sp, #172
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L64:
	mov	r0, r6
	bl	_exit(PLT)
.L71:
	.align	2
.L70:
	.word	.LC117-(.LPIC105+4)
	.fnend
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC7:
	.ascii	"::\000"
	.align	2
.LC8:
	.ascii	"::1\000"
	.align	2
.LC9:
	.ascii	"1::\000"
	.align	2
.LC10:
	.ascii	"2001:db8::ff00:42:8329\000"
	.align	2
.LC11:
	.ascii	"::ffff:1.2.3.4\000"
	.align	2
.LC12:
	.ascii	"1:2:3:4:5:6:7:8\000"
	.align	2
.LC13:
	.ascii	"1:0:0:2:0:0:0:3\000"
	.align	2
.LC14:
	.ascii	"1:2:3:4:5:6:7\000"
	.align	2
.LC15:
	.ascii	"1::2::3\000"
	.align	2
.LC16:
	.ascii	":1\000"
	.align	2
.LC17:
	.ascii	"1:\000"
	.align	2
.LC18:
	.ascii	"12345::\000"
	.align	2
.LC19:
	.ascii	"::1.2.3.4\000"
	.align	2
.LC20:
	.ascii	"1:2:3:4:5:6:7::\000"
	.align	2
.LC21:
	.ascii	"fe80::1%lo\000"
	.align	2
.LC0:
	.ascii	"1.2.3.4\000"
	.align	2
.LC1:
	.ascii	"1.2.3\000"
	.align	2
.LC2:
	.ascii	"01.2.3.4\000"
	.align	2
.LC3:
	.ascii	"256.1.1.1\000"
	.align	2
.LC4:
	.ascii	"1.2.3.4x\000"
	.align	2
.LC5:
	.ascii	"0.0.0.0\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
.LC26:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
.LC28:
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
