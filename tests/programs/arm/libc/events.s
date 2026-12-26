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
	.file	"events.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL7handleri, %function
_ZL7handleri:
	.fnstart
.LFB103:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L3
.LPIC0:
	add	r2, pc
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.cantunwind
	.fnend
	.size	_ZL7handleri, .-_ZL7handleri
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	" \000"
	.align	2
.LC1:
	.ascii	"\000"
	.align	2
.LC2:
	.ascii	"%s: %ld%s%s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL3sayPKcl, %function
_ZL3sayPKcl:
	.fnstart
.LFB95:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r5, r0
	subs	r4, r1, #0
	.pad #8
	sub	sp, sp, #8
	blt	.L9
	ldr	r6, .L10
.LPIC3:
	add	r6, pc
	mov	r0, r6
.L6:
	ldr	r1, .L10+4
	mov	r3, r4
	strd	r6, r0, [sp]
	mov	r2, r5
.LPIC5:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L9:
	ldr	r6, .L10+8
	bl	__errno_location(PLT)
	ldr	r0, [r0]
.LPIC2:
	add	r6, pc
	bl	strerror(PLT)
	b	.L6
.L11:
	.align	2
.L10:
	.word	.LC1-(.LPIC3+4)
	.word	.LC2-(.LPIC5+4)
	.word	.LC0-(.LPIC2+4)
	.fnend
	.size	_ZL3sayPKcl, .-_ZL3sayPKcl
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"%s: %d\000"
	.align	2
.LC4:
	.ascii	" %llx=%x\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5readyPKciii, %function
_ZL5readyPKciii:
	.fnstart
.LFB97:
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r0, r1
	.pad #136
	sub	sp, sp, #136
	add	r4, sp, #8
	mov	r1, r4
	bl	epoll_wait(PLT)
	ldr	r1, .L17
	mov	r7, r0
	mov	r3, r0
.LPIC6:
	add	r1, pc
	mov	r2, r5
	movs	r0, #2
	bl	__printf_chk(PLT)
	cmp	r7, #0
	ble	.L13
	ldr	r8, .L17+4
	movs	r5, #0
.LPIC7:
	add	r8, pc
.L14:
	ldrd	r2, [r4, #8]
	mov	r1, r8
	ldr	r6, [r4], #16
	movs	r0, #2
	adds	r5, r5, #1
	str	r6, [sp]
	bl	__printf_chk(PLT)
	cmp	r7, r5
	bne	.L14
.L13:
	ldr	r0, .L17+8
.LPIC8:
	add	r0, pc
	bl	puts(PLT)
	add	sp, sp, #136
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L18:
	.align	2
.L17:
	.word	.LC3-(.LPIC6+4)
	.word	.LC4-(.LPIC7+4)
	.word	.LC1-(.LPIC8+4)
	.fnend
	.size	_ZL5readyPKciii, .-_ZL5readyPKciii
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"add\000"
	.align	2
.LC6:
	.ascii	"again\000"
	.align	2
.LC7:
	.ascii	"second\000"
	.align	2
.LC8:
	.ascii	"not there\000"
	.align	2
.LC9:
	.ascii	"itself\000"
	.align	2
.LC10:
	.ascii	"closed\000"
	.align	2
.LC11:
	.ascii	"file\000"
	.align	2
.LC12:
	.ascii	"a file\000"
	.align	2
.LC13:
	.ascii	"not a poll\000"
	.align	2
.LC14:
	.ascii	"nothing\000"
	.align	2
.LC15:
	.ascii	"b\000"
	.align	2
.LC16:
	.ascii	"a\000"
	.align	2
.LC17:
	.ascii	"both in order\000"
	.align	2
.LC18:
	.ascii	"one at a time\000"
	.align	2
.LC19:
	.ascii	"the other\000"
	.align	2
.LC20:
	.ascii	"the first again\000"
	.align	2
.LC21:
	.ascii	"one left\000"
	.align	2
.LC22:
	.ascii	"edge\000"
	.align	2
.LC23:
	.ascii	"no new edge\000"
	.align	2
.LC24:
	.ascii	"c\000"
	.align	2
.LC25:
	.ascii	"new edge\000"
	.align	2
.LC26:
	.ascii	"told\000"
	.align	2
.LC27:
	.ascii	"once\000"
	.align	2
.LC28:
	.ascii	"not twice\000"
	.align	2
.LC29:
	.ascii	"set again\000"
	.align	2
.LC30:
	.ascii	"remove\000"
	.align	2
.LC31:
	.ascii	"writable\000"
	.align	2
.LC32:
	.ascii	"blocks %d\012\000"
	.align	2
.LC33:
	.ascii	"full\000"
	.align	2
.LC34:
	.ascii	"room again\000"
	.align	2
.LC35:
	.ascii	"nobody reads\000"
	.align	2
.LC36:
	.ascii	"closed ones go\000"
	.align	2
.LC37:
	.ascii	"nested\000"
	.align	2
.LC38:
	.ascii	"a loop\000"
	.align	2
.LC39:
	.ascii	"through two\000"
	.align	2
.LC40:
	.ascii	"still open\000"
	.align	2
.LC41:
	.ascii	"gone\000"
	.align	2
.LC42:
	.ascii	"no room\000"
	.align	2
.LC43:
	.ascii	"negative\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5pollsv, %function
_ZL5pollsv:
	.fnstart
.LFB99:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r0, #524288
	movs	r5, #1
	vpush.64	{d8}
	.vsave {d8}
	.pad #44
	sub	sp, sp, #44
	bl	epoll_create1(PLT)
	mov	r6, r0
	add	r0, sp, #8
	add	r8, sp, #24
	bl	pipe(PLT)
	add	r0, sp, #16
	bl	pipe(PLT)
	mov	r1, r5
	adr	r3, .L29+8
	ldrd	r2, [r3]
	strd	r2, [sp, #32]
	mov	r0, r6
	ldr	r2, [sp, #8]
	mov	r3, r8
	movs	r4, #0
	strd	r5, r4, [sp, #24]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+16
	mov	r10, #1
	mov	fp, #0
.LPIC9:
	add	r0, pc
	vldr.64	d8, .L29	@ int
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, [sp, #8]
	mov	r3, r8
	mov	r1, r5
	mov	r0, r6
	strd	r10, [sp, #32]
	strd	r5, r4, [sp, #24]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+20
	mov	r7, r5
.LPIC10:
	add	r0, pc
	movt	r7, 32768
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, [sp, #16]
	mov	r3, r8
	mov	r1, r5
	mov	r0, r6
	strd	r5, r4, [sp, #24]
	vstr.64	d8, [sp, #32]	@ int
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+24
.LPIC11:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, [sp, #12]
	mov	r3, r8
	movs	r1, #3
	mov	r0, r6
	strd	r10, [sp, #32]
	strd	r5, r4, [sp, #24]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+28
.LPIC12:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r8
	mov	r2, r6
	mov	r1, r5
	mov	r0, r6
	strd	r10, [sp, #32]
	strd	r5, r4, [sp, #24]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+32
.LPIC13:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r8
	movs	r2, #99
	mov	r1, r5
	mov	r0, r6
	strd	r10, [sp, #32]
	strd	r5, r4, [sp, #24]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+36
.LPIC14:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, .L29+40
	mov	r1, r4
.LPIC15:
	add	r0, pc
	bl	memfd_create(PLT)
	mov	r3, r8
	mov	r2, r0
	mov	r1, r5
	mov	r9, r0
	mov	r0, r6
	strd	r10, [sp, #32]
	strd	r5, r4, [sp, #24]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+44
.LPIC16:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, [sp, #16]
	mov	r3, r8
	mov	r1, r5
	ldr	r0, [sp, #8]
	strd	r10, [sp, #32]
	mov	r10, #3
	strd	r5, r4, [sp, #24]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+48
	mov	fp, #0
.LPIC17:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, .L29+52
	mov	r3, r4
	movs	r2, #8
.LPIC18:
	add	r0, pc
	mov	r1, r6
	bl	_ZL5readyPKciii(PLT)
	ldr	r1, .L29+56
	mov	r2, r5
	ldr	r0, [sp, #20]
.LPIC19:
	add	r1, pc
	bl	write(PLT)
	ldr	r1, .L29+60
	mov	r2, r5
	ldr	r0, [sp, #12]
.LPIC20:
	add	r1, pc
	bl	write(PLT)
	ldr	r0, .L29+64
	mov	r3, r4
	movs	r2, #8
.LPIC21:
	add	r0, pc
	mov	r1, r6
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, .L29+68
	mov	r2, r5
	mov	r3, r4
	mov	r1, r6
.LPIC22:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, .L29+72
	mov	r2, r5
	mov	r3, r4
	mov	r1, r6
.LPIC23:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, .L29+76
	mov	r3, r4
	mov	r2, r5
	mov	r1, r6
.LPIC24:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	mov	r2, r5
	add	r1, sp, #7
	ldr	r0, [sp, #8]
	bl	read(PLT)
	ldr	r0, .L29+80
	mov	r3, r4
	movs	r2, #8
.LPIC25:
	add	r0, pc
	mov	r1, r6
	bl	_ZL5readyPKciii(PLT)
	ldr	r2, [sp, #16]
	mov	r3, r8
	movs	r1, #3
	mov	r0, r6
	str	r7, [sp, #24]
	str	r4, [sp, #28]
	mov	r7, r5
	vstr.64	d8, [sp, #32]	@ int
	bl	epoll_ctl(PLT)
	ldr	r0, .L29+84
	mov	r3, r4
	movs	r2, #8
	mov	r1, r6
.LPIC26:
	add	r0, pc
	movt	r7, 16384
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, .L29+88
	mov	r3, r4
	movs	r2, #8
.LPIC27:
	add	r0, pc
	mov	r1, r6
	bl	_ZL5readyPKciii(PLT)
	ldr	r1, .L29+92
	mov	r2, r5
	ldr	r0, [sp, #20]
.LPIC28:
	add	r1, pc
	bl	write(PLT)
	ldr	r0, .L29+96
	mov	r3, r4
	movs	r2, #8
.LPIC29:
	add	r0, pc
	mov	r1, r6
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, .L29+100
	mov	r3, r4
	movs	r2, #8
.LPIC30:
	add	r0, pc
	mov	r1, r6
	bl	_ZL5readyPKciii(PLT)
	ldr	r2, [sp, #16]
	mov	r3, r8
	movs	r1, #3
	mov	r0, r6
	strd	r10, [sp, #32]
	str	r7, [sp, #24]
	mov	r10, #4
	str	r4, [sp, #28]
	bl	epoll_ctl(PLT)
	ldr	r0, .L29+104
	mov	r3, r4
	movs	r2, #8
	mov	r1, r6
.LPIC31:
	add	r0, pc
	mov	fp, #0
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, .L29+108
	mov	r3, r4
	movs	r2, #8
.LPIC32:
	add	r0, pc
	mov	r1, r6
	bl	_ZL5readyPKciii(PLT)
	ldr	r2, [sp, #16]
	mov	r3, r8
	movs	r1, #3
	mov	r0, r6
	strd	r10, [sp, #32]
	strd	r7, r4, [sp, #24]
	bl	epoll_ctl(PLT)
	ldr	r0, .L29+112
	mov	r3, r4
	movs	r2, #8
	mov	r1, r6
.LPIC33:
	add	r0, pc
	mov	r10, #5
	bl	_ZL5readyPKciii(PLT)
	ldr	r2, [sp, #16]
	mov	r3, r4
	movs	r1, #2
	mov	r0, r6
	mov	fp, #0
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L29+116
	ldr	r7, .L29+120
.LPIC34:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r5
	ldr	r2, [sp, #12]
	mov	r3, r8
	mov	r0, r6
	movs	r5, #4
	movt	r5, 32768
	str	r4, [sp, #28]
	str	r5, [sp, #24]
.LPIC36:
	add	r7, pc
	strd	r10, [sp, #32]
	bl	epoll_ctl(PLT)
	ldr	r0, .L29+124
	mov	r3, r4
	movs	r2, #8
	mov	r1, r6
.LPIC35:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, [sp, #12]
	mov	r2, #2048
	movs	r1, #4
	bl	__fcntl_time64(PLT)
	b	.L20
.L30:
	.align	3
.L29:
	.word	2
	.word	0
	.word	1
	.word	305419896
	.word	.LC5-(.LPIC9+4)
	.word	.LC6-(.LPIC10+4)
	.word	.LC7-(.LPIC11+4)
	.word	.LC8-(.LPIC12+4)
	.word	.LC9-(.LPIC13+4)
	.word	.LC10-(.LPIC14+4)
	.word	.LC11-(.LPIC15+4)
	.word	.LC12-(.LPIC16+4)
	.word	.LC13-(.LPIC17+4)
	.word	.LC14-(.LPIC18+4)
	.word	.LC15-(.LPIC19+4)
	.word	.LC16-(.LPIC20+4)
	.word	.LC17-(.LPIC21+4)
	.word	.LC18-(.LPIC22+4)
	.word	.LC19-(.LPIC23+4)
	.word	.LC20-(.LPIC24+4)
	.word	.LC21-(.LPIC25+4)
	.word	.LC22-(.LPIC26+4)
	.word	.LC23-(.LPIC27+4)
	.word	.LC24-(.LPIC28+4)
	.word	.LC25-(.LPIC29+4)
	.word	.LC26-(.LPIC30+4)
	.word	.LC27-(.LPIC31+4)
	.word	.LC28-(.LPIC32+4)
	.word	.LC29-(.LPIC33+4)
	.word	.LC30-(.LPIC34+4)
	.word	_ZZL5pollsvE5block-(.LPIC36+4)
	.word	.LC31-(.LPIC35+4)
.L21:
	adds	r4, r4, #1
.L20:
	ldr	r0, [sp, #12]
	mov	r2, #4096
	mov	r1, r7
	bl	write(PLT)
	cmp	r0, #0
	bgt	.L21
	ldr	r1, .L31
	mov	r2, r4
	movs	r0, #2
	movs	r5, #0
.LPIC37:
	add	r1, pc
	mov	r10, #0
	bl	__printf_chk(PLT)
	ldr	r2, [sp, #8]
	movs	r1, #2
	mov	r3, r8
	mov	r0, r6
	strd	r5, r5, [sp, #24]
	mov	fp, #0
	strd	r10, [sp, #32]
	bl	epoll_ctl(PLT)
	ldr	r0, .L31+4
	mov	r3, r5
	movs	r2, #8
.LPIC38:
	add	r0, pc
	mov	r1, r6
	subs	r5, r4, #1
	bl	_ZL5readyPKciii(PLT)
	cbz	r4, .L22
.L23:
	ldr	r0, [sp, #8]
	mov	r2, #4096
	mov	r1, r7
	bl	read(PLT)
	subs	r5, r5, #1
	bcs	.L23
.L22:
	ldr	r0, .L31+8
	mov	r1, r6
	movs	r3, #0
	movs	r2, #8
.LPIC40:
	add	r0, pc
	movw	r7, #8193
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, [sp, #8]
	bl	close(PLT)
	ldr	r0, .L31+12
	mov	r1, r6
	movs	r3, #0
	movs	r2, #8
.LPIC41:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, [sp, #12]
	bl	close(PLT)
	ldr	r0, .L31+16
	mov	r1, r6
	movs	r3, #0
	movs	r2, #8
.LPIC42:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	movs	r0, #1
	bl	epoll_create(PLT)
	ldr	r2, [sp, #16]
	mov	r5, r0
	mov	r3, r8
	str	r7, [sp, #24]
	movs	r1, #1
	movs	r7, #1
	mov	r0, r6
	movs	r4, #0
	mov	r10, #6
	mov	fp, #0
	str	r4, [sp, #28]
	strd	r10, [sp, #32]
	bl	epoll_ctl(PLT)
	mov	r3, r8
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	str	r7, [sp, #24]
	mov	r10, #7
	mov	fp, #0
	str	r4, [sp, #28]
	strd	r10, [sp, #32]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L31+20
	mov	r10, #8
	mov	fp, #0
.LPIC43:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r8
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	strd	r7, r4, [sp, #24]
	strd	r10, [sp, #32]
	bl	epoll_ctl(PLT)
	mov	r1, r0
	ldr	r0, .L31+24
.LPIC44:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, .L31+28
	mov	r3, r4
	mov	r1, r5
	movs	r2, #8
.LPIC45:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, [sp, #16]
	bl	dup(PLT)
	mov	r7, r0
	ldr	r0, [sp, #16]
	bl	close(PLT)
	ldr	r0, .L31+32
	mov	r3, r4
	mov	r1, r6
	movs	r2, #8
.LPIC46:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	mov	r0, r7
	bl	close(PLT)
	ldr	r0, .L31+36
	mov	r3, r4
	mov	r1, r6
.LPIC47:
	add	r0, pc
	movs	r2, #8
	bl	_ZL5readyPKciii(PLT)
	mov	r3, r4
	mov	r2, r4
	mov	r1, r4
	mov	r0, r6
	bl	epoll_wait(PLT)
	mov	r1, r0
	ldr	r0, .L31+40
.LPIC48:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, #-1
	bl	epoll_create(PLT)
	mov	r1, r0
	ldr	r0, .L31+44
.LPIC49:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r5
	bl	close(PLT)
	mov	r0, r6
	bl	close(PLT)
	ldr	r0, [sp, #20]
	bl	close(PLT)
	mov	r0, r9
	bl	close(PLT)
	add	sp, sp, #44
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L32:
	.align	2
.L31:
	.word	.LC32-(.LPIC37+4)
	.word	.LC33-(.LPIC38+4)
	.word	.LC34-(.LPIC40+4)
	.word	.LC35-(.LPIC41+4)
	.word	.LC36-(.LPIC42+4)
	.word	.LC37-(.LPIC43+4)
	.word	.LC38-(.LPIC44+4)
	.word	.LC39-(.LPIC45+4)
	.word	.LC40-(.LPIC46+4)
	.word	.LC41-(.LPIC47+4)
	.word	.LC42-(.LPIC48+4)
	.word	.LC43-(.LPIC49+4)
	.fnend
	.size	_ZL5pollsv, .-_ZL5pollsv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5otherPv, %function
_ZL5otherPv:
	.fnstart
.LFB102:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	movw	r0, #10000
	bl	usleep(PLT)
	ldr	r1, .L35
	movs	r2, #7
	movs	r3, #0
.LPIC50:
	add	r1, pc
	ldr	r0, [r1, #4]
	bl	eventfd_write(PLT)
	movs	r0, #0
	pop	{r3, pc}
.L36:
	.align	2
.L35:
	.word	.LANCHOR0-(.LPIC50+4)
	.fnend
	.size	_ZL5otherPv, .-_ZL5otherPv
	.section	.rodata.str1.4
	.align	2
.LC44:
	.ascii	"from\000"
	.align	2
.LC45:
	.ascii	"to\000"
	.align	2
.LC46:
	.ascii	"0123456789abcdef\000"
	.align	2
.LC47:
	.ascii	"sendfile\000"
	.align	2
.LC48:
	.ascii	"offset %ld, own %ld\012\000"
	.align	2
.LC49:
	.ascii	"its own\000"
	.align	2
.LC50:
	.ascii	"own %ld\012\000"
	.align	2
.LC51:
	.ascii	"from a pipe\000"
	.align	2
.LC52:
	.ascii	"tee\000"
	.align	2
.LC53:
	.ascii	"splice\000"
	.align	2
.LC54:
	.ascii	"no pipe\000"
	.align	2
.LC55:
	.ascii	"pipe offset\000"
	.align	2
.LC56:
	.ascii	"splice none\000"
	.align	2
.LC57:
	.ascii	"read %ld\000"
	.align	2
.LC58:
	.ascii	" %s\012\000"
	.align	2
.LC59:
	.ascii	"range\000"
	.align	2
.LC60:
	.ascii	"offsets %ld %ld\012\000"
	.align	2
.LC61:
	.ascii	"vmsplice\000"
	.align	2
.LC62:
	.ascii	"seals\000"
	.align	2
.LC63:
	.ascii	"seal\000"
	.align	2
.LC64:
	.ascii	"grow\000"
	.align	2
.LC65:
	.ascii	"shrink\000"
	.align	2
.LC66:
	.ascii	"Z\000"
	.align	2
.LC67:
	.ascii	"same\000"
	.align	2
.LC68:
	.ascii	"sealed\000"
	.align	2
.LC69:
	.ascii	"select\000"
	.align	2
.LC70:
	.ascii	"%d %d %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6copiesv, %function
_ZL6copiesv:
	.fnstart
.LFB105:
	@ args = 0, pretend = 0, frame = 456
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #64
	movs	r1, #0
	vpush.64	{d8}
	.vsave {d8}
	.pad #468
	sub	sp, sp, #468
	add	r3, sp, #80
	add	r5, sp, #48
	mov	r0, r3
	add	r4, sp, #16
	str	r3, [sp, #8]
	bl	memset(PLT)
	ldr	r0, .L39+16
	movs	r1, #3
	mov	r10, #4
	mov	fp, #0
.LPIC51:
	add	r0, pc
	mov	r8, #1
	bl	memfd_create(PLT)
	mov	r6, r0
	ldr	r0, .L39+20
	movs	r1, #0
	mov	r9, #1
	vldr.64	d8, .L39	@ int
.LPIC52:
	add	r0, pc
	bl	memfd_create(PLT)
	mov	r7, r0
	mov	r0, r5
	bl	pipe(PLT)
	ldr	r1, .L39+24
	movs	r2, #16
	mov	r0, r6
.LPIC53:
	add	r1, pc
	bl	write(PLT)
	mov	r2, r4
	movs	r3, #6
	mov	r1, r6
	mov	r0, r7
	strd	r10, [sp, #16]
	bl	sendfile64(PLT)
	mov	r1, r0
	ldr	r0, .L39+28
	add	fp, sp, #56
	mov	r10, #0
.LPIC54:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	str	r8, [sp]
	mov	r0, r6
	movs	r2, #0
	movs	r3, #0
	ldr	r4, [sp, #16]
	bl	lseek64(PLT)
	ldr	r1, .L39+32
	mov	r3, r0
	mov	r2, r4
.LPIC55:
	add	r1, pc
	movs	r0, #2
	movs	r4, #0
	bl	__printf_chk(PLT)
	str	r4, [sp]
	mov	r0, r6
	movs	r2, #12
	movs	r3, #0
	bl	lseek64(PLT)
	mov	r2, r4
	movs	r3, #100
	mov	r1, r6
	ldr	r0, [sp, #52]
	bl	sendfile64(PLT)
	mov	r1, r0
	ldr	r0, .L39+36
.LPIC56:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r3, #0
	str	r8, [sp]
	mov	r0, r6
	movs	r2, #0
	bl	lseek64(PLT)
	ldr	r1, .L39+40
	mov	r2, r0
	movs	r0, #2
.LPIC57:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r2, r4
	movs	r3, #4
	ldr	r1, [sp, #48]
	mov	r0, r7
	bl	sendfile64(PLT)
	mov	r1, r0
	ldr	r0, .L39+44
.LPIC58:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, fp
	bl	pipe(PLT)
	mov	r3, r4
	ldr	r1, [sp, #60]
	movs	r2, #100
	ldr	r0, [sp, #48]
	bl	tee(PLT)
	mov	r1, r0
	ldr	r0, .L39+48
.LPIC59:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r7
	mov	r1, r4
	str	r4, [sp, #4]
	ldr	r0, [sp, #48]
	movs	r3, #100
	str	r3, [sp]
	add	r3, sp, #24
	strd	r9, [sp, #24]
	mov	r10, #10
	str	r3, [sp, #12]
	bl	splice(PLT)
	mov	r1, r0
	ldr	r0, .L39+52
.LPIC60:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r7
	mov	r1, r4
	str	r4, [sp, #4]
	mov	r0, r6
	str	r10, [sp]
	bl	splice(PLT)
	mov	r1, r0
	ldr	r0, .L39+56
.LPIC61:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r7
	strd	r10, r4, [sp]
	ldr	r1, [sp, #12]
	ldr	r0, [sp, #56]
	bl	splice(PLT)
	mov	r1, r0
	ldr	r0, .L39+60
.LPIC62:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r7
	mov	r1, r4
	str	r10, [sp]
	mov	r10, #2
	ldr	r0, [sp, #48]
	str	r10, [sp, #4]
	bl	splice(PLT)
	mov	r1, r0
	ldr	r0, .L39+64
.LPIC63:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r9, [sp, #8]
	movs	r2, #63
	mov	r0, r7
	mov	r1, r9
	vstr.64	d8, [sp]	@ int
	bl	pread64(PLT)
	ldr	r1, .L39+68
	mov	r2, r0
	mov	r0, r10
.LPIC64:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r1, .L39+72
	mov	r2, r9
	mov	r0, r10
.LPIC65:
	add	r1, pc
	str	r9, [sp, #8]
	bl	__printf_chk(PLT)
	vldr.64	d7, .L39+8	@ int
	mov	r2, r7
	add	r1, sp, #32
	str	r4, [sp, #4]
	movs	r3, #3
	mov	r0, r6
	str	r3, [sp]
	add	r3, sp, #40
	vstr.64	d7, [sp, #40]	@ int
	mov	r9, r1
	str	r3, [sp, #12]
	vstr.64	d8, [sp, #32]	@ int
	bl	copy_file_range(PLT)
	mov	r1, r0
	ldr	r0, .L39+76
.LPIC66:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r3, [sp, #12]
	ldr	r1, .L39+80
	mov	r0, r10
	ldr	r2, [r9]
	ldr	r3, [r3]
.LPIC67:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r9, [sp, #8]
	mov	r1, r4
	movs	r2, #64
	mov	r0, r9
	bl	memset(PLT)
	mov	r1, r9
	movs	r2, #63
	mov	r0, r7
	vstr.64	d8, [sp]	@ int
	bl	pread64(PLT)
	mov	r0, r9
	bl	puts(PLT)
	add	r1, sp, #64
	mov	r2, r10
	ldr	r0, [sp, #52]
	movs	r3, #3
	add	ip, sp, #84
	str	r3, [r1, #12]
	mov	r3, r4
	str	ip, [r1, #8]
	strd	r9, r10, [r1]
	bl	vmsplice(PLT)
	mov	r1, r0
	ldr	r0, .L39+84
	add	r9, sp, #144
.LPIC68:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r4
	movs	r2, #64
	mov	r0, r9
	bl	memset(PLT)
	movs	r2, #63
	mov	r1, r9
	ldr	r0, [sp, #48]
	bl	read(PLT)
	mov	r0, r9
	bl	puts(PLT)
	mov	r0, r6
	movw	r1, #1034
	add	r9, sp, #336
	bl	__fcntl_time64(PLT)
	mov	r1, r0
	ldr	r0, .L39+88
.LPIC69:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #6
	mov	r0, r6
	movw	r1, #1033
	bl	__fcntl_time64(PLT)
	mov	r1, r0
	ldr	r0, .L39+92
.LPIC70:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #100
	movs	r3, #0
	mov	r0, r6
	bl	ftruncate64(PLT)
	mov	r1, r0
	ldr	r0, .L39+96
.LPIC71:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r3, #0
	movs	r2, #1
	mov	r0, r6
	bl	ftruncate64(PLT)
	mov	r1, r0
	ldr	r0, .L39+100
.LPIC72:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L39+104
	mov	r2, r8
	mov	r0, r6
.LPIC73:
	add	r1, pc
	vstr.64	d8, [sp]	@ int
	bl	pwrite64(PLT)
	mov	r1, r0
	ldr	r0, .L39+108
	add	r6, sp, #208
.LPIC74:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #8
	mov	r0, r7
	movw	r1, #1033
	bl	__fcntl_time64(PLT)
	mov	r1, r0
	ldr	r0, .L39+112
	movs	r7, #128
.LPIC75:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r6
	mov	r2, r7
	mov	r1, r4
	bl	memset(PLT)
	mov	r1, r4
	mov	r2, r7
	mov	r0, r9
	bl	memset(PLT)
	ldr	r0, [sp, #56]
	bl	__fdelt_chk(PLT)
	ldr	r3, [sp, #56]
	ldr	r2, [r6, r0, lsl #2]
	and	r3, r3, #31
	lsl	r3, r8, r3
	orrs	r3, r3, r2
	str	r3, [r6, r0, lsl #2]
	ldr	r0, [sp, #48]
	bl	__fdelt_chk(PLT)
	ldr	r3, [sp, #48]
	ldr	r2, [r6, r0, lsl #2]
	and	r3, r3, #31
	lsl	r3, r8, r3
	orrs	r3, r3, r2
	str	r3, [r6, r0, lsl #2]
	ldr	r0, [sp, #52]
	bl	__fdelt_chk(PLT)
	mov	r7, r0
	add	r3, sp, #464
	ldr	r1, [sp, #52]
	add	r7, r3, r7, lsl #2
	str	r4, [sp]
	and	r1, r1, #31
	mov	r3, r4
	mov	r2, r9
	movs	r0, #64
	ldr	r4, [r7, #-128]
	lsl	r1, r8, r1
	orrs	r1, r1, r4
	str	r1, [r7, #-128]
	mov	r1, r6
	bl	__select64(PLT)
	mov	r1, r0
	ldr	r0, .L39+116
.LPIC76:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r0, [sp, #56]
	bl	__fdelt_chk(PLT)
	ldr	r3, [sp, #56]
	ldr	r2, [r6, r0, lsl #2]
	and	r3, r3, #31
	ldr	r0, [sp, #48]
	lsl	r3, r8, r3
	tst	r3, r2
	ite	ne
	movne	r4, r8
	moveq	r4, #0
	bl	__fdelt_chk(PLT)
	ldr	r3, [sp, #48]
	ldr	r2, [r6, r0, lsl #2]
	and	r3, r3, #31
	ldr	r0, [sp, #52]
	lsl	r3, r8, r3
	tst	r3, r2
	ite	ne
	movne	r6, r8
	moveq	r6, #0
	bl	__fdelt_chk(PLT)
	b	.L40
.L41:
	.align	3
.L39:
	.word	0
	.word	0
	.word	6
	.word	0
	.word	.LC44-(.LPIC51+4)
	.word	.LC45-(.LPIC52+4)
	.word	.LC46-(.LPIC53+4)
	.word	.LC47-(.LPIC54+4)
	.word	.LC48-(.LPIC55+4)
	.word	.LC49-(.LPIC56+4)
	.word	.LC50-(.LPIC57+4)
	.word	.LC51-(.LPIC58+4)
	.word	.LC52-(.LPIC59+4)
	.word	.LC53-(.LPIC60+4)
	.word	.LC54-(.LPIC61+4)
	.word	.LC55-(.LPIC62+4)
	.word	.LC56-(.LPIC63+4)
	.word	.LC57-(.LPIC64+4)
	.word	.LC58-(.LPIC65+4)
	.word	.LC59-(.LPIC66+4)
	.word	.LC60-(.LPIC67+4)
	.word	.LC61-(.LPIC68+4)
	.word	.LC62-(.LPIC69+4)
	.word	.LC63-(.LPIC70+4)
	.word	.LC64-(.LPIC71+4)
	.word	.LC65-(.LPIC72+4)
	.word	.LC66-(.LPIC73+4)
	.word	.LC67-(.LPIC74+4)
	.word	.LC68-(.LPIC75+4)
	.word	.LC69-(.LPIC76+4)
.L40:
	ldr	r1, [sp, #52]
	add	r2, sp, #464
	mov	r3, r6
	add	r0, r2, r0, lsl #2
	and	r1, r1, #31
	mov	r2, r4
	lsl	r8, r8, r1
	ldr	r1, [r0, #-128]
	mov	r0, r10
	tst	r8, r1
	ldr	r1, .L42
	ite	ne
	movne	r4, #1
	moveq	r4, #0
.LPIC77:
	add	r1, pc
	str	r4, [sp]
	bl	__printf_chk(PLT)
	add	sp, sp, #468
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L43:
	.align	2
.L42:
	.word	.LC70-(.LPIC77+4)
	.fnend
	.size	_ZL6copiesv, .-_ZL6copiesv
	.section	.rodata.str1.4
	.align	2
.LC71:
	.ascii	"read\000"
	.align	2
.LC72:
	.ascii	"value %llu\012\000"
	.align	2
.LC73:
	.ascii	"empty\000"
	.align	2
.LC74:
	.ascii	"sum %llx\012\000"
	.align	2
.LC75:
	.ascii	"most\000"
	.align	2
.LC76:
	.ascii	"one more\000"
	.align	2
.LC77:
	.ascii	"invalid\000"
	.align	2
.LC78:
	.ascii	"short\000"
	.align	2
.LC79:
	.ascii	"cloexec %d\012\000"
	.align	2
.LC80:
	.ascii	"semaphore %d %llu\012\000"
	.align	2
.LC81:
	.ascii	"bad flags\000"
	.align	2
.LC82:
	.ascii	"fresh\000"
	.align	2
.LC83:
	.ascii	"hello\000"
	.align	2
.LC84:
	.ascii	"arrived\000"
	.align	2
.LC85:
	.ascii	"half closed\000"
	.align	2
.LC86:
	.ascii	"not set\000"
	.align	2
.LC87:
	.ascii	"set\000"
	.align	2
.LC88:
	.ascii	"left %d every %ld\012\000"
	.align	2
.LC89:
	.ascii	"not yet\000"
	.align	2
.LC90:
	.ascii	"timer\000"
	.align	2
.LC91:
	.ascii	" %d\012\000"
	.align	2
.LC92:
	.ascii	"missed %d\012\000"
	.align	2
.LC93:
	.ascii	"was every %ld\012\000"
	.align	2
.LC94:
	.ascii	"off\000"
	.align	2
.LC95:
	.ascii	"waited %ld\000"
	.align	2
.LC96:
	.ascii	" %llu\012\000"
	.align	2
.LC97:
	.ascii	"past %ld\012\000"
	.align	2
.LC98:
	.ascii	"bad clock\000"
	.align	2
.LC99:
	.ascii	"bad time\000"
	.align	2
.LC100:
	.ascii	"no timer\000"
	.align	2
.LC101:
	.ascii	"write\000"
	.align	2
.LC102:
	.ascii	"pwait2\000"
	.align	2
.LC103:
	.ascii	"a thread\000"
	.align	2
.LC104:
	.ascii	"a process\000"
	.align	2
.LC105:
	.ascii	"from it %llu\012\000"
	.align	2
.LC106:
	.ascii	"a signal\000"
	.align	2
.LC107:
	.ascii	"caught %d %s\012\000"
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
.LFB106:
	@ args = 0, pretend = 0, frame = 240
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r1, #2048
	movt	r1, 8
	.pad #252
	sub	sp, sp, #252
	ldr	r3, .L50+16
	add	r6, sp, #104
	movs	r0, #3
.LPIC117:
	add	r3, pc
	mov	r10, #0
	str	r3, [sp, #8]
	bl	eventfd(PLT)
	mov	r1, r6
	mov	r4, r0
	mov	fp, #0
	strd	r10, [sp, #104]
	bl	eventfd_read(PLT)
	mov	r1, r0
	ldr	r0, .L50+20
	ldr	r7, .L50+24
.LPIC78:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L50+28
	ldrd	r2, [sp, #104]
.LPIC79:
	add	r1, pc
	movs	r0, #2
.LPIC87:
	add	r7, pc
	bl	__printf_chk(PLT)
	mov	r1, r6
	mov	r0, r4
	bl	eventfd_read(PLT)
	mov	r1, r0
	ldr	r0, .L50+32
.LPIC80:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r4
	mov	r2, #-1
	movs	r3, #0
	bl	eventfd_write(PLT)
	movs	r2, #1
	movs	r3, #1
	mov	r0, r4
	bl	eventfd_write(PLT)
	mov	r1, r6
	mov	r0, r4
	bl	eventfd_read(PLT)
	ldr	r1, .L50+36
	ldrd	r2, [sp, #104]
.LPIC81:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mvn	r2, #1
	mov	r3, #-1
	mov	r0, r4
	bl	eventfd_write(PLT)
	mov	r1, r0
	ldr	r0, .L50+40
.LPIC82:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #1
	movs	r3, #0
	mov	r0, r4
	bl	eventfd_write(PLT)
	mov	r1, r0
	ldr	r0, .L50+44
.LPIC83:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, #-1
	mov	r2, #-1
	mov	r0, r4
	bl	eventfd_write(PLT)
	mov	r1, r0
	ldr	r0, .L50+48
.LPIC84:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #4
	mov	r1, r6
	mov	r0, r4
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L50+52
.LPIC85:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r1, #1
	mov	r0, r4
	bl	__fcntl_time64(PLT)
	ldr	r1, .L50+56
	mov	r2, r0
	movs	r0, #2
.LPIC86:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, r4
	bl	close(PLT)
	movs	r0, #2
	movw	r1, #2049
	movs	r4, #3
	bl	eventfd(PLT)
	mov	r5, r0
.L45:
	mov	r1, r6
	mov	r0, r5
	strd	r10, [sp, #104]
	bl	eventfd_read(PLT)
	ldrd	r8, [sp, #104]
	mov	r2, r0
	mov	r1, r7
	movs	r0, #2
	strd	r8, [sp]
	bl	__printf_chk(PLT)
	subs	r4, r4, #1
	bne	.L45
	mov	r0, r5
	add	r7, sp, #72
	bl	close(PLT)
	movs	r1, #16
	mov	r0, r4
	mov	r8, #1
	bl	eventfd(PLT)
	mov	r1, r0
	ldr	r0, .L50+60
	mov	r9, #0
.LPIC88:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	bl	_ZL5pollsv(PLT)
	mov	r0, r4
	bl	epoll_create1(PLT)
	mov	r2, r4
	mov	r5, r0
	mov	r3, r7
	movw	r1, #2049
	movs	r0, #1
	bl	socketpair(PLT)
	ldr	r2, [sp, #72]
	mov	r3, r6
	movs	r1, #1
	mov	r0, r5
	strd	r8, [sp, #112]
	str	r4, [sp, #108]
	movw	ip, #8197
	movt	ip, 32768
	str	ip, [sp, #104]
	bl	epoll_ctl(PLT)
	ldr	r0, .L50+64
	mov	r3, r4
	mov	r1, r5
.LPIC89:
	add	r0, pc
	movs	r2, #8
	bl	_ZL5readyPKciii(PLT)
	ldr	r1, .L50+68
	movs	r2, #5
	ldr	r0, [sp, #76]
.LPIC90:
	add	r1, pc
	add	r9, sp, #16
	bl	write(PLT)
	ldr	r0, .L50+72
	mov	r3, r4
	movs	r2, #8
	mov	r1, r5
.LPIC91:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	movs	r1, #1
	ldr	r0, [sp, #76]
	bl	shutdown(PLT)
	ldr	r0, .L50+76
	mov	r3, r4
	mov	r1, r5
	movs	r2, #8
.LPIC92:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, [sp, #76]
	bl	close(PLT)
	ldr	r0, .L50+80
	mov	r3, r4
	movs	r2, #8
	mov	r1, r5
.LPIC93:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, [sp, #72]
	bl	close(PLT)
	mov	r0, r5
	bl	close(PLT)
	mov	r1, #2048
	movs	r0, #1
	bl	timerfd_create(PLT)
	mov	r5, r0
	mov	r0, r4
	bl	epoll_create1(PLT)
	mov	r1, r4
	mov	r8, r0
	movs	r2, #32
	mov	r0, r7
	bl	memset(PLT)
	movs	r2, #8
	mov	r1, r9
	mov	r0, r5
	strd	r10, [sp, #16]
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L50+84
	mov	r10, #11520
	movt	r10, 305
.LPIC94:
	add	r0, pc
	mov	fp, #1
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r7
	mov	r1, r4
	mov	r0, r5
	str	r10, [sp, #80]
	movw	ip, #50048
	movt	ip, 457
	str	ip, [sp, #96]
	bl	__timerfd_settime64(PLT)
	mov	r1, r0
	ldr	r0, .L50+88
.LPIC95:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r6
	mov	r0, r5
	bl	__timerfd_gettime64(PLT)
	ldr	r2, [sp, #128]
	ldr	r1, .L50+92
	movs	r0, #2
	cmp	r2, #0
	ldr	r3, [sp, #112]
	ite	le
	movle	r2, #0
	movgt	r2, #1
.LPIC96:
	add	r1, pc
	bl	__printf_chk(PLT)
	vldr.64	d7, .L50	@ int
	add	r3, sp, #56
	mov	r1, fp
	mov	r2, r5
	mov	r0, r8
	vstr.64	d7, [sp, #64]	@ int
	str	r4, [sp, #60]
	str	fp, [sp, #56]
	str	r3, [sp, #12]
	bl	epoll_ctl(PLT)
	ldr	r0, .L50+96
	mov	r3, r4
	movs	r2, #8
	mov	r1, r8
.LPIC97:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r0, .L50+100
	mov	r3, #-1
	movs	r2, #8
.LPIC98:
	add	r0, pc
	mov	r1, r8
	bl	_ZL5readyPKciii(PLT)
	movs	r2, #8
	mov	r1, r9
	mov	r0, r5
	bl	read(PLT)
	ldr	r1, .L50+104
	mov	r2, r0
	movs	r0, #2
.LPIC99:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r1, .L50+108
	ldrd	r3, r2, [sp, #16]
.LPIC100:
	add	r1, pc
	movs	r0, #2
	orrs	r3, r3, r2
	ite	ne
	movne	r2, fp
	moveq	r2, #0
	bl	__printf_chk(PLT)
	movw	r0, #4464
	movt	r0, 1
	bl	usleep(PLT)
	movs	r2, #8
	mov	r1, r9
	mov	r0, r5
	bl	read(PLT)
	ldr	r3, [sp, #16]
	ldr	r1, .L50+112
	movs	r0, #2
	cmp	r3, #3
	ldr	r3, [sp, #20]
.LPIC101:
	add	r1, pc
	sbcs	r3, r3, #0
	ite	cs
	movcs	r2, fp
	movcc	r2, #0
	bl	__printf_chk(PLT)
	mov	r1, r4
	movs	r2, #32
	mov	r0, r7
	bl	memset(PLT)
	mov	r3, r6
	mov	r1, r4
	mov	r2, r7
	mov	r0, r5
	bl	__timerfd_settime64(PLT)
	ldr	r1, .L50+116
	ldr	r2, [sp, #112]
	movs	r0, #2
.LPIC102:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r0, .L50+120
	movs	r3, #30
	movs	r2, #8
.LPIC103:
	add	r0, pc
	mov	r1, r8
	bl	_ZL5readyPKciii(PLT)
	mov	r2, r4
	add	r4, sp, #24
	movs	r1, #4
	mov	r0, r5
	bl	__fcntl_time64(PLT)
	mov	r0, fp
	mov	r1, r4
	add	fp, sp, #88
	bl	__clock_gettime64(PLT)
	movw	ip, #51711
	movt	ip, 15258
	ldm	r4, {r0, r1, r2, r3}
	stm	fp, {r0, r1, r2, r3}
	add	r3, r2, r10
	str	r3, [sp, #96]
	cmp	r3, ip
	ble	.L46
	adds	r3, r0, #1
	str	r3, [sp, #88]
	adc	r3, r1, #0
	str	r3, [sp, #92]
	mov	r3, #25344
	movt	r3, 50582
	add	r3, r3, r2
	str	r3, [sp, #96]
.L46:
	movs	r3, #0
	mov	r2, r7
	movs	r1, #1
	mov	r0, r5
	bl	__timerfd_settime64(PLT)
	vldr.64	d7, .L50+8	@ int
	mov	r1, r9
	movs	r2, #8
	mov	r0, r5
	vstr.64	d7, [sp, #16]	@ int
	bl	read(PLT)
	ldr	r1, .L50+124
	mov	r2, r0
	movs	r0, #2
.LPIC104:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r1, .L50+128
	ldrd	r2, [sp, #16]
.LPIC105:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	movs	r1, #0
	mov	r0, r1
	bl	timerfd_create(PLT)
	mov	r1, r4
	mov	r10, r0
	movs	r0, #0
	bl	__clock_gettime64(PLT)
	ldm	r4, {r0, r1, r2, r3}
	stm	fp, {r0, r1, r2, r3}
	movs	r3, #0
	mov	r2, r7
	movs	r1, #1
	mov	r0, r10
	mov	r4, #51712
	movt	r4, 15258
	bl	__timerfd_settime64(PLT)
	mov	r1, r9
	movs	r2, #8
	mov	r0, r10
	mov	fp, #0
	bl	read(PLT)
	ldr	r1, .L50+132
	mov	r2, r0
	movs	r0, #2
.LPIC106:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r1, #0
	movs	r0, #3
	bl	timerfd_create(PLT)
	mov	r1, r0
	ldr	r0, .L50+136
.LPIC107:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r3, #0
	mov	r1, r3
	mov	r2, r7
	mov	r0, r10
	str	r4, [sp, #96]
	bl	__timerfd_settime64(PLT)
	mov	r1, r0
	ldr	r0, .L50+140
	movs	r4, #0
.LPIC108:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r6
	mov	r0, r8
	bl	__timerfd_gettime64(PLT)
	mov	r1, r0
	ldr	r0, .L50+144
.LPIC109:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r9
	movs	r2, #8
	mov	r0, r10
	bl	write(PLT)
	mov	r1, r0
	ldr	r0, .L50+148
.LPIC110:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	add	r3, sp, #40
	ldr	r9, [sp, #12]
	movs	r2, #1
	str	r4, [sp]
	mov	r0, r8
	str	r4, [r3, #4]
	mov	r1, r9
	str	r4, [r3, #12]
	movw	ip, #16960
	movt	ip, 15
	str	r4, [sp, #40]
	str	ip, [sp, #48]
	bl	__epoll_pwait2_time64(PLT)
	mov	r1, r0
	ldr	r0, .L50+152
.LPIC111:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r10
	bl	close(PLT)
	mov	r0, r5
	ldr	r5, .L50+156
	bl	close(PLT)
	mov	r0, r8
	mov	r10, #10
.LPIC112:
	add	r5, pc
	bl	close(PLT)
	mov	r1, r4
	mov	r0, r4
	bl	eventfd(PLT)
	str	r0, [r5, #4]
	mov	r0, r4
	bl	epoll_create1(PLT)
	movs	r1, #1
	ldr	r2, [r5, #4]
	mov	r3, r6
	mov	r8, r0
	str	r1, [sp, #104]
	str	r4, [sp, #108]
	strd	r10, [sp, #112]
	bl	epoll_ctl(PLT)
	ldr	r2, .L50+160
	mov	r3, r4
	mov	r0, r9
	mov	r1, r4
.LPIC114:
	add	r2, pc
	bl	pthread_create(PLT)
	ldr	r0, .L50+164
	mov	r3, #-1
	movs	r2, #8
.LPIC115:
	add	r0, pc
	mov	r1, r8
	bl	_ZL5readyPKciii(PLT)
	mov	r1, r4
	ldr	r0, [sp, #56]
	bl	pthread_join(PLT)
	mov	r1, r7
	ldr	r0, [r5, #4]
	bl	eventfd_read(PLT)
	ldr	r3, .L50+168
	ldr	r2, [sp, #8]
	ldr	r3, [r2, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r9, r0
	cbnz	r0, .L47
	ldr	r0, [r5, #4]
	movs	r2, #11
	movs	r3, #0
	bl	eventfd_write(PLT)
	mov	r0, r9
	bl	_exit(PLT)
.L47:
	ldr	r0, .L50+172
	mov	r3, #-1
	movs	r2, #8
	mov	r1, r8
.LPIC119:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	mov	r0, r4
	bl	wait(PLT)
	mov	r1, r7
	ldr	r0, [r5, #4]
	bl	eventfd_read(PLT)
	ldr	r1, .L50+176
	ldrd	r2, [sp, #72]
.LPIC121:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, r4
	movs	r2, #136
	add	r0, sp, #108
	bl	memset(PLT)
	ldr	r3, .L50+180
	mov	r2, r4
	mov	r1, r6
	movs	r0, #14
.LPIC122:
	add	r3, pc
	str	r3, [sp, #104]
	bl	sigaction(PLT)
	mov	r1, r4
	movw	r0, #10000
	bl	ualarm(PLT)
	ldr	r0, .L50+184
	mov	r1, r8
	mov	r3, #-1
	movs	r2, #8
.LPIC123:
	add	r0, pc
	bl	_ZL5readyPKciii(PLT)
	ldr	r6, [r5]
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L50+188
	mov	r3, r0
	mov	r2, r6
.LPIC125:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r0, [r5, #4]
	bl	close(PLT)
	mov	r0, r8
	bl	close(PLT)
	bl	_ZL6copiesv(PLT)
	mov	r0, r4
	add	sp, sp, #252
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L51:
	.align	3
.L50:
	.word	9
	.word	0
	.word	0
	.word	0
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC117+4)
	.word	.LC71-(.LPIC78+4)
	.word	.LC80-(.LPIC87+4)
	.word	.LC72-(.LPIC79+4)
	.word	.LC73-(.LPIC80+4)
	.word	.LC74-(.LPIC81+4)
	.word	.LC75-(.LPIC82+4)
	.word	.LC76-(.LPIC83+4)
	.word	.LC77-(.LPIC84+4)
	.word	.LC78-(.LPIC85+4)
	.word	.LC79-(.LPIC86+4)
	.word	.LC81-(.LPIC88+4)
	.word	.LC82-(.LPIC89+4)
	.word	.LC83-(.LPIC90+4)
	.word	.LC84-(.LPIC91+4)
	.word	.LC85-(.LPIC92+4)
	.word	.LC10-(.LPIC93+4)
	.word	.LC86-(.LPIC94+4)
	.word	.LC87-(.LPIC95+4)
	.word	.LC88-(.LPIC96+4)
	.word	.LC89-(.LPIC97+4)
	.word	.LC90-(.LPIC98+4)
	.word	.LC57-(.LPIC99+4)
	.word	.LC91-(.LPIC100+4)
	.word	.LC92-(.LPIC101+4)
	.word	.LC93-(.LPIC102+4)
	.word	.LC94-(.LPIC103+4)
	.word	.LC95-(.LPIC104+4)
	.word	.LC96-(.LPIC105+4)
	.word	.LC97-(.LPIC106+4)
	.word	.LC98-(.LPIC107+4)
	.word	.LC99-(.LPIC108+4)
	.word	.LC100-(.LPIC109+4)
	.word	.LC101-(.LPIC110+4)
	.word	.LC102-(.LPIC111+4)
	.word	.LANCHOR0-(.LPIC112+4)
	.word	_ZL5otherPv-(.LPIC114+4)
	.word	.LC103-(.LPIC115+4)
	.word	stdout(GOT)
	.word	.LC104-(.LPIC119+4)
	.word	.LC105-(.LPIC121+4)
	.word	_ZL7handleri-(.LPIC122+4)
	.word	.LC106-(.LPIC123+4)
	.word	.LC107-(.LPIC125+4)
	.fnend
	.size	main, .-main
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZL6caught, %object
	.size	_ZL6caught, 4
_ZL6caught:
	.space	4
	.type	_ZL4wake, %object
	.size	_ZL4wake, 4
_ZL4wake:
	.space	4
	.type	_ZZL5pollsvE5block, %object
	.size	_ZZL5pollsvE5block, 4096
_ZZL5pollsvE5block:
	.space	4096
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
