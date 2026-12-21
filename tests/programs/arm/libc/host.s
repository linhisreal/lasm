# exit: 6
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
	.file	"host.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%s: \000"
	.align	2
.LC1:
	.ascii	"[%s] %d-%d-%d %d:%d:%d %d %d\012\000"
	.align	2
.LC2:
	.ascii	"no\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	show, %function
show:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L6
	push	{r4, r5, lr}
	mov	r5, r1
.LPIC0:
	add	r3, pc
	sub	sp, sp, #76
	movs	r4, #0
	add	r2, sp, #24
	ldr	r3, [r3]
	strd	r4, r4, [sp, #60]
	strd	r3, r3, [sp, #24]
	strd	r3, r3, [sp, #32]
	strd	r3, r3, [sp, #40]
	strd	r3, r3, [sp, #48]
	str	r3, [sp, #56]
	bl	strptime(PLT)
	mov	r4, r0
	ldr	r0, .L6+4
	mov	r1, r5
.LPIC1:
	add	r0, pc
	bl	printf(PLT)
	cbz	r4, .L2
	ldrd	r0, r5, [sp, #48]
	mov	r1, r4
	strd	r0, r5, [sp, #16]
	ldrd	r4, r0, [sp, #32]
	strd	r0, r4, [sp]
	ldr	r0, .L6+8
	ldrd	r2, r3, [sp, #24]
	strd	r3, r2, [sp, #8]
.LPIC2:
	add	r0, pc
	ldrd	r3, r2, [sp, #40]
	bl	printf(PLT)
.L1:
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, pc}
.L2:
	ldr	r0, .L6+12
.LPIC3:
	add	r0, pc
	bl	printf(PLT)
	b	.L1
.L7:
	.align	2
.L6:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC0-(.LPIC1+4)
	.word	.LC1-(.LPIC2+4)
	.word	.LC2-(.LPIC3+4)
	.size	show, .-show
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"%Y-%m-%d %H:%M:%S\000"
	.align	2
.LC4:
	.ascii	"2024-02-29 23:59:58 rest\000"
	.align	2
.LC5:
	.ascii	"%FT%R\000"
	.align	2
.LC6:
	.ascii	"2024-02-29T01:02\000"
	.align	2
.LC7:
	.ascii	"%a, %d %b %Y %T\000"
	.align	2
.LC8:
	.ascii	"Tue, 05 Mar 2019 07:08:09\000"
	.align	2
.LC9:
	.ascii	"%A %B %d %y\000"
	.align	2
.LC10:
	.ascii	"Wednesday December 31 99\000"
	.align	2
.LC11:
	.ascii	"%I:%M:%S %p\000"
	.align	2
.LC12:
	.ascii	"12:30:15 AM\000"
	.align	2
.LC13:
	.ascii	"%I %p\000"
	.align	2
.LC14:
	.ascii	"11 pm\000"
	.align	2
.LC15:
	.ascii	"%j %Y\000"
	.align	2
.LC16:
	.ascii	"60 2023\000"
	.align	2
.LC17:
	.ascii	"%D\000"
	.align	2
.LC18:
	.ascii	"03/04/05\000"
	.align	2
.LC19:
	.ascii	" %e%% %k\000"
	.align	2
.LC20:
	.ascii	"  7%  8\000"
	.align	2
.LC21:
	.ascii	"%c\000"
	.align	2
.LC22:
	.ascii	"Thu Jan  1 00:00:00 1970\000"
	.align	2
.LC23:
	.ascii	"%m\000"
	.align	2
.LC24:
	.ascii	"13\000"
	.align	2
.LC25:
	.ascii	"%Y/%d\000"
	.align	2
.LC26:
	.ascii	"2024/x\000"
	.align	2
.LC27:
	.ascii	"%C %y\000"
	.align	2
.LC28:
	.ascii	"20 69\000"
	.align	2
.LC29:
	.ascii	"%h%n%d\000"
	.align	2
.LC30:
	.ascii	"May 9\000"
	.align	2
.LC31:
	.ascii	"%e\000"
	.align	2
.LC32:
	.ascii	"7\000"
	.align	2
.LC33:
	.ascii	"%U %Y\000"
	.align	2
.LC34:
	.ascii	"30 1999\000"
	.align	2
.LC35:
	.ascii	"%y\000"
	.align	2
.LC36:
	.ascii	"31\000"
	.align	2
.LC37:
	.ascii	"%Y %W %u\000"
	.align	2
.LC38:
	.ascii	"2020 10 3\000"
	.align	2
.LC39:
	.ascii	"%d %s\012\000"
	.align	2
.LC40:
	.ascii	"%u %u %u\012\000"
	.align	2
.LC41:
	.ascii	"%x %x\012\000"
	.align	2
.LC42:
	.ascii	"/dev/null\000"
	.align	2
.LC43:
	.ascii	"%d %d\012\000"
	.align	2
.LC44:
	.ascii	"/tmp/lasm-host\000"
	.align	2
.LC45:
	.ascii	"0123456789\000"
	.align	2
.LC46:
	.ascii	"%d \000"
	.align	2
.LC47:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC48:
	.ascii	"%d\012\000"
	.align	2
.LC49:
	.ascii	"w\000"
	.align	2
.LC50:
	.ascii	"/dev/full\000"
	.align	2
.LC51:
	.ascii	"%d\000"
	.align	2
.LC52:
	.ascii	"file\000"
	.align	2
.LC53:
	.ascii	"done\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 424
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r5, #0
	ldr	r1, .L16
	ldr	r0, .L16+4
	sub	sp, sp, #436
.LPIC4:
	add	r1, pc
	ldr	r6, .L16+8
.LPIC5:
	add	r0, pc
	ldr	r4, .L16+12
	bl	show(PLT)
	ldr	r1, .L16+16
	ldr	r0, .L16+20
.LPIC30:
	add	r6, pc
.LPIC6:
	add	r1, pc
.LPIC31:
	add	r4, pc
.LPIC7:
	add	r0, pc
	ldr	r8, .L16+24
	bl	show(PLT)
	ldr	r1, .L16+28
	ldr	r0, .L16+32
.LPIC47:
	add	r8, pc
.LPIC8:
	add	r1, pc
	mov	r10, #20
.LPIC9:
	add	r0, pc
	ldr	r9, .L16+36
	bl	show(PLT)
	ldr	r1, .L16+40
	ldr	r0, .L16+44
.LPIC59:
	add	r9, pc
.LPIC10:
	add	r1, pc
.LPIC11:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+48
	ldr	r0, .L16+52
.LPIC12:
	add	r1, pc
.LPIC13:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+56
	ldr	r0, .L16+60
.LPIC14:
	add	r1, pc
.LPIC15:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+64
	ldr	r0, .L16+68
.LPIC16:
	add	r1, pc
.LPIC17:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+72
	ldr	r0, .L16+76
.LPIC18:
	add	r1, pc
.LPIC19:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+80
	ldr	r0, .L16+84
.LPIC20:
	add	r1, pc
.LPIC21:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+88
	ldr	r0, .L16+92
.LPIC22:
	add	r1, pc
.LPIC23:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+96
	ldr	r0, .L16+100
.LPIC24:
	add	r1, pc
.LPIC25:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+104
	ldr	r0, .L16+108
.LPIC26:
	add	r1, pc
.LPIC27:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+112
	ldr	r0, .L16+116
.LPIC28:
	add	r1, pc
.LPIC29:
	add	r0, pc
	bl	show(PLT)
	mov	r1, r6
	mov	r0, r4
	bl	show(PLT)
	ldr	r3, .L16+120
	ldr	r1, .L16+124
.LPIC32:
	add	r3, pc
	ldr	r0, .L16+128
.LPIC33:
	add	r1, pc
.LPIC34:
	add	r0, pc
	str	r5, [r3]
	bl	show(PLT)
	mov	r1, r6
	mov	r0, r4
	bl	show(PLT)
	ldr	r1, .L16+132
	ldr	r0, .L16+136
	add	r4, sp, #40
.LPIC37:
	add	r1, pc
.LPIC38:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+140
	ldr	r0, .L16+144
.LPIC39:
	add	r1, pc
.LPIC40:
	add	r0, pc
	bl	show(PLT)
	ldr	r1, .L16+148
	ldr	r0, .L16+152
.LPIC41:
	add	r1, pc
.LPIC42:
	add	r0, pc
	bl	show(PLT)
	mov	r0, r4
	bl	uname(PLT)
	mov	r1, r0
	ldr	r0, .L16+156
	mov	r2, r4
.LPIC43:
	add	r0, pc
	bl	printf(PLT)
	bl	getuid(PLT)
	mov	r4, r0
	bl	geteuid(PLT)
	mov	r6, r0
	bl	getgid(PLT)
	mov	r3, r0
	ldr	r0, .L16+160
	mov	r2, r6
	mov	r1, r4
	ldr	r6, .L16+164
.LPIC44:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, #772
	movt	r0, 258
.LPIC48:
	add	r6, pc
	bl	htonl(PLT)
	mov	r4, r0
	movw	r0, #4660
	bl	ntohs(PLT)
	mov	r2, r0
	ldr	r0, .L16+168
	mov	r1, r4
.LPIC45:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L16+172
	movs	r1, #2
.LPIC46:
	add	r0, pc
	bl	open(PLT)
	bl	isatty(PLT)
	mov	r4, r0
	bl	__errno_location(PLT)
	mov	r1, r4
	ldr	r2, [r0]
	mov	r0, r8
	bl	printf(PLT)
	mov	r2, #384
	movs	r1, #66
	mov	r0, r6
	bl	open(PLT)
	ldr	r1, .L16+176
	movs	r2, #10
	mov	r7, r0
.LPIC49:
	add	r1, pc
	add	r4, sp, #20
	bl	write(PLT)
	mov	r1, r0
	ldr	r0, .L16+180
.LPIC50:
	add	r0, pc
	bl	printf(PLT)
	movs	r3, #3
	movs	r2, #4
	mov	r1, r4
	mov	r0, r7
	str	r10, [sp]
	strd	r5, r5, [sp, #20]
	strd	r5, r5, [sp, #28]
	str	r5, [sp, #36]
	bl	__pread_chk(PLT)
	mov	fp, r0
	mov	r0, r7
	bl	fsync(PLT)
	movs	r1, #2
	str	r0, [sp, #12]
	mov	r0, r7
	bl	flock(PLT)
	mov	r3, r0
	ldr	r0, .L16+184
	mov	r1, fp
	ldr	r2, [sp, #12]
.LPIC51:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	puts(PLT)
	mov	r0, r7
	bl	close(PLT)
	movs	r1, #4
	mov	r0, r6
	bl	truncate(PLT)
	mov	r1, r5
	mov	r0, r6
	bl	__open_2(PLT)
	mov	r3, r5
	mov	r2, r10
	mov	r1, r4
	mov	r4, r0
	bl	pread(PLT)
	mov	r1, r0
	ldr	r0, .L16+188
.LPIC54:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	close(PLT)
	mov	r0, r6
	bl	unlink(PLT)
	ldr	r1, .L16+192
	ldr	r0, .L16+196
.LPIC56:
	add	r1, pc
.LPIC57:
	add	r0, pc
	bl	fopen(PLT)
	mov	r4, r0
	bl	fileno(PLT)
	bl	isatty(PLT)
	subs	r1, r4, r5
	mov	r2, r0
	it	ne
	movne	r1, #1
	mov	r0, r8
	bl	printf(PLT)
	mov	r0, r4
	bl	fclose(PLT)
	ldr	r3, .L16+200
	ldr	r3, [r9, r3]
	ldr	r0, [r3]
	cbz	r0, .L9
	ldr	r3, .L16+204
	ldr	r3, [r9, r3]
	ldr	r1, [r3]
	bl	strcmp(PLT)
	cbz	r0, .L11
.L9:
	movs	r1, #0
.L10:
	ldr	r0, .L16+208
.LPIC60:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #0
	bl	fflush(PLT)
	ldr	r0, .L16+212
	movs	r1, #5
.LPIC61:
	add	r0, pc
	bl	warnx(PLT)
	bl	__errno_location(PLT)
	mov	r3, r0
	ldr	r0, .L16+216
	movs	r2, #2
.LPIC62:
	add	r0, pc
	str	r2, [r3]
	bl	warn(PLT)
	ldr	r1, .L16+220
	movs	r0, #6
.LPIC63:
	add	r1, pc
	bl	errx(PLT)
.L11:
	movs	r1, #1
	b	.L10
.L17:
	.align	2
.L16:
	.word	.LC3-(.LPIC4+4)
	.word	.LC4-(.LPIC5+4)
	.word	.LC29-(.LPIC30+4)
	.word	.LC30-(.LPIC31+4)
	.word	.LC5-(.LPIC6+4)
	.word	.LC6-(.LPIC7+4)
	.word	.LC43-(.LPIC47+4)
	.word	.LC7-(.LPIC8+4)
	.word	.LC8-(.LPIC9+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC59+4)
	.word	.LC9-(.LPIC10+4)
	.word	.LC10-(.LPIC11+4)
	.word	.LC11-(.LPIC12+4)
	.word	.LC12-(.LPIC13+4)
	.word	.LC13-(.LPIC14+4)
	.word	.LC14-(.LPIC15+4)
	.word	.LC15-(.LPIC16+4)
	.word	.LC16-(.LPIC17+4)
	.word	.LC17-(.LPIC18+4)
	.word	.LC18-(.LPIC19+4)
	.word	.LC19-(.LPIC20+4)
	.word	.LC20-(.LPIC21+4)
	.word	.LC21-(.LPIC22+4)
	.word	.LC22-(.LPIC23+4)
	.word	.LC23-(.LPIC24+4)
	.word	.LC24-(.LPIC25+4)
	.word	.LC25-(.LPIC26+4)
	.word	.LC26-(.LPIC27+4)
	.word	.LC27-(.LPIC28+4)
	.word	.LC28-(.LPIC29+4)
	.word	.LANCHOR0-(.LPIC32+4)
	.word	.LC31-(.LPIC33+4)
	.word	.LC32-(.LPIC34+4)
	.word	.LC33-(.LPIC37+4)
	.word	.LC34-(.LPIC38+4)
	.word	.LC35-(.LPIC39+4)
	.word	.LC36-(.LPIC40+4)
	.word	.LC37-(.LPIC41+4)
	.word	.LC38-(.LPIC42+4)
	.word	.LC39-(.LPIC43+4)
	.word	.LC40-(.LPIC44+4)
	.word	.LC44-(.LPIC48+4)
	.word	.LC41-(.LPIC45+4)
	.word	.LC42-(.LPIC46+4)
	.word	.LC45-(.LPIC49+4)
	.word	.LC46-(.LPIC50+4)
	.word	.LC47-(.LPIC51+4)
	.word	.LC48-(.LPIC54+4)
	.word	.LC49-(.LPIC56+4)
	.word	.LC50-(.LPIC57+4)
	.word	program_invocation_short_name(GOT)
	.word	__progname(GOT)
	.word	.LC48-(.LPIC60+4)
	.word	.LC51-(.LPIC61+4)
	.word	.LC52-(.LPIC62+4)
	.word	.LC53-(.LPIC63+4)
	.size	main, .-main
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	unset, %object
	.size	unset, 4
unset:
	.word	-1
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
