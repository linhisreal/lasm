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
	.file	"raw_more.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4notei, %function
_ZL4notei:
	.fnstart
.LFB86:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
.LPIC0:
	add	r3, pc
	str	r0, [r3]
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.cantunwind
	.fnend
	.size	_ZL4notei, .-_ZL4notei
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC3:
	.ascii	"%s: error %d\012\000"
	.align	2
.LC4:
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
.LFB85:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	subs	r3, r1, #0
	mov	r4, r0
	blt	.L8
	ldr	r1, .L9
	mov	r2, r0
	pop	{r4, lr}
.LPIC2:
	add	r1, pc
	movs	r0, #2
	b	__printf_chk(PLT)
.L8:
	bl	__errno_location(PLT)
	mov	r3, r0
	ldr	r1, .L9+4
	mov	r2, r4
	movs	r0, #2
	pop	{r4, lr}
.LPIC1:
	add	r1, pc
	ldr	r3, [r3]
	b	__printf_chk(PLT)
.L10:
	.align	2
.L9:
	.word	.LC4-(.LPIC2+4)
	.word	.LC3-(.LPIC1+4)
	.cantunwind
	.fnend
	.size	_ZL3sayPKcl, .-_ZL3sayPKcl
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"/tmp/lasm_more\000"
	.align	2
.LC6:
	.ascii	"plain\000"
	.align	2
.LC7:
	.ascii	"mknodat\000"
	.align	2
.LC8:
	.ascii	"device\000"
	.align	2
.LC9:
	.ascii	"fchownat\000"
	.align	2
.LC10:
	.ascii	"gone\000"
	.align	2
.LC11:
	.ascii	"0123456789\000"
	.align	2
.LC12:
	.ascii	"readahead\000"
	.align	2
.LC13:
	.ascii	"fallocate\000"
	.align	2
.LC14:
	.ascii	"size %ld\012\000"
	.align	2
.LC15:
	.ascii	"preadv\000"
	.align	2
.LC16:
	.ascii	"%d %d %.3s %.5s\012\000"
	.align	2
.LC17:
	.ascii	"preadv2\000"
	.align	2
.LC18:
	.ascii	"%.3s at %ld\012\000"
	.align	2
.LC19:
	.ascii	"pwritev2\000"
	.align	2
.LC20:
	.ascii	"at %ld\012\000"
	.align	2
.LC21:
	.ascii	"user.a\000"
	.align	2
.LC22:
	.ascii	"getxattr\000"
	.align	2
.LC23:
	.ascii	"flistxattr\000"
	.align	2
.LC24:
	.ascii	"openat2 %d\012\000"
	.align	2
.LC25:
	.ascii	"openat2\000"
	.align	2
.LC26:
	.ascii	"close_range\000"
	.align	2
.LC27:
	.ascii	"fcntl\000"
	.align	2
.LC28:
	.ascii	"fchmodat2\000"
	.align	2
.LC29:
	.ascii	"mode %o\012\000"
	.align	2
.LC30:
	.ascii	"utimes\000"
	.align	2
.LC31:
	.ascii	"times %ld %ld %ld\012\000"
	.align	2
.LC32:
	.ascii	"futimesat\000"
	.align	2
.LC33:
	.ascii	"now %d\012\000"
	.align	2
.LC34:
	.ascii	".\000"
	.align	2
.LC35:
	.ascii	"getdents %d %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5filesv, %function
_ZL5filesv:
	.fnstart
.LFB91:
	@ args = 0, pretend = 0, frame = 720
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r1, #448
	ldr	r4, .L28+8
	.pad #740
	sub	sp, sp, #740
	ldr	r6, .L28+12
.LPIC3:
	add	r4, pc
	ldr	r5, .L28+16
	mov	r0, r4
.LPIC5:
	add	r6, pc
	bl	mkdir(PLT)
	mov	r0, r4
	bl	chdir(PLT)
	movs	r4, #0
	mov	r2, r6
.LPIC6:
	add	r5, pc
	movw	r3, #33152
	mvn	r1, #99
	mov	r0, #324
	str	r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r5
	mov	r9, #-1
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r6
	movw	r3, #33152
	mvn	r1, #99
	mov	r0, #324
	str	r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r5
	ldr	r7, .L28+20
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, .L28+24
	mov	r3, #8576
	movw	r1, #259
.LPIC9:
	add	r2, pc
	str	r1, [sp]
	mov	r0, #324
	mvn	r1, #99
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r5
	ldr	r5, .L28+28
	bl	_ZL3sayPKcl(PLT)
	mov	r8, #4
	bl	getuid(PLT)
.LPIC12:
	add	r5, pc
	mov	r3, r0
	mov	r2, r6
	mvn	r1, #99
	strd	r9, r4, [sp]
	movw	r0, #325
.LPIC19:
	add	r7, pc
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r5
	mov	r10, #3
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r6
	mov	r3, r4
	mvn	r1, #99
	strd	r4, r4, [sp]
	movw	r0, #325
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r5
	mov	fp, #5
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, .L28+32
	mov	r3, r9
	mvn	r1, #99
.LPIC15:
	add	r2, pc
	strd	r9, r4, [sp]
	movw	r0, #325
	str	r2, [sp, #20]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	_ZL3sayPKcl(PLT)
	movs	r1, #2
	mov	r0, r6
	bl	open64(PLT)
	ldr	r1, .L28+36
	mov	r5, r0
	movs	r2, #10
.LPIC18:
	add	r1, pc
	bl	write(PLT)
	mov	r3, r4
	mov	r2, r4
	mov	r1, r5
	str	r8, [sp, #4]
	movs	r0, #225
	str	r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r4
	movs	r1, #99
	strd	r4, r8, [sp]
	movs	r0, #225
	ldr	r8, .L28+40
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	_ZL3sayPKcl(PLT)
.LPIC21:
	add	r8, pc
	mov	r2, r4
	mov	r1, r5
	movs	r3, #20
	mov	r0, #352
	str	r3, [sp, #4]
	mov	r3, r4
	str	r4, [sp, #8]
	add	r7, sp, #112
	str	r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r7
	mov	r0, r5
	bl	__fstat64_time64(PLT)
	ldr	r1, .L28+44
	ldr	r2, [sp, #152]
	movs	r0, #2
.LPIC22:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r2, r10
	movs	r3, #2
	mov	r1, r5
	str	r10, [sp, #4]
	mov	r0, #352
	str	r4, [sp, #8]
	str	r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #1
	mov	r1, r5
	movs	r3, #50
	mov	r0, #352
	str	r3, [sp, #4]
	str	r4, [sp, #8]
	mov	r3, r4
	str	r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	movs	r2, #2
	mov	r1, r5
	str	fp, [sp, #4]
	mov	r0, #352
	str	r4, [sp, #8]
	str	r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r4
	mov	r1, r5
	mov	r0, #352
	strd	r4, r4, [sp, #4]
	str	r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	add	r8, sp, #56
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r8
	mov	r1, r5
	add	r3, sp, #40
	str	r10, [sp, #60]
	movw	r0, #361
	mov	r10, #1
	str	r3, [sp, #64]
	str	r4, [sp, #4]
	movs	r3, #2
	str	r10, [sp]
	str	fp, [sp, #68]
	add	fp, sp, #36
	strd	r4, r4, [sp, #40]
	str	fp, [sp, #56]
	str	r4, [sp, #36]
	bl	syscall(PLT)
	ldr	r3, .L28+48
	mov	r1, r0
.LPIC27:
	add	r3, pc
	str	r3, [sp, #24]
	mov	r0, r3
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L28+52
	ldrb	r2, [sp, #36]	@ zero_extendqisi2
	add	r3, sp, #41
.LPIC28:
	add	r1, pc
	str	r3, [sp, #4]
	movs	r0, #2
	add	r3, sp, #38
	str	r3, [sp]
	ldrb	r3, [sp, #37]	@ zero_extendqisi2
	bl	__printf_chk(PLT)
	mov	r2, r8
	movs	r3, #2
	mov	r1, r5
	strd	r9, r9, [sp]
	movw	r0, #361
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, [sp, #24]
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r5
	movs	r2, #6
	movs	r3, #0
	str	r4, [sp]
	bl	lseek64(PLT)
	mov	r2, r8
	mov	r3, r10
	mov	r1, r5
	strd	r9, r4, [sp, #4]
	mov	r0, #392
	str	r9, [sp]
	mov	r9, #8
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L28+56
.LPIC30:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r5
	movs	r2, #0
	movs	r3, #0
	str	r10, [sp]
	bl	lseek64(PLT)
	ldr	r1, .L28+60
	mov	r3, r0
	mov	r2, fp
.LPIC31:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r2, r8
	mov	r3, r10
	mov	r1, r5
	strd	r4, r4, [sp, #4]
	movw	r0, #393
	str	r4, [sp]
	mov	ip, #120
	strb	ip, [sp, #36]
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L28+64
	add	r8, sp, #48
.LPIC32:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r3, #0
	mov	r0, r5
	movs	r2, #0
	str	r10, [sp]
	bl	lseek64(PLT)
	ldr	r1, .L28+68
	mov	r2, r0
	movs	r0, #2
.LPIC33:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r2, .L28+72
	mov	r3, r8
	ldr	r1, [sp, #20]
.LPIC34:
	add	r2, pc
	movs	r0, #229
	str	r9, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L28+76
.LPIC36:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r8
	mov	r3, r4
	mov	r1, r5
	movs	r0, #234
	add	r8, sp, #88
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L28+80
.LPIC37:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	vldr.64	d7, .L28	@ int
	mov	r2, r6
	movs	r3, #24
	mvn	r1, #99
	str	r3, [sp]
	movw	r0, #437
	mov	r3, r8
	vstr.64	d7, [sp, #88]	@ int
	vstr.64	d7, [sp, #96]	@ int
	vstr.64	d7, [sp, #104]	@ int
	bl	syscall(PLT)
	ldr	r1, .L28+84
	cmp	r0, r5
	ite	le
	movle	r2, #0
	movgt	r2, #1
.LPIC39:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r2, r6
	mov	r3, r8
	mvn	r1, #99
	str	r9, [sp]
	movw	r0, #437
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L28+88
	ldr	r8, .L28+92
.LPIC41:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r5
	bl	dup(PLT)
	mov	r3, r0
	mov	r0, r5
	mov	r5, r3
.LPIC42:
	add	r8, pc
	bl	dup(PLT)
	mov	r3, r4
	mov	r2, r0
	mov	r1, r5
	mov	r0, #436
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r10
	mov	r0, r5
	add	r5, sp, #72
	bl	__fcntl_time64(PLT)
	mov	r1, r0
	ldr	r0, .L28+96
.LPIC43:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r9
	movs	r1, #9
	mov	r0, #436
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	mov	r8, r4
	bl	_ZL3sayPKcl(PLT)
	mov	r3, #416
	mov	r2, #256
	mvn	r1, #99
	str	r2, [sp]
	mov	r0, #452
	mov	r2, r6
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L28+100
.LPIC46:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r7
	mov	r0, r6
	bl	__stat64_time64(PLT)
	ldr	r1, .L28+104
	ldr	r2, [sp, #128]
	movs	r0, #2
.LPIC48:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r3, .L28+108
.LPIC49:
	add	r3, pc
	ldm	r3, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	mov	r2, r5
	mov	r1, r6
	movw	r0, #269
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L28+112
	add	r5, sp, #224
.LPIC51:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r7
	mov	r0, r6
	bl	__stat64_time64(PLT)
	ldr	r1, .L28+116
	ldr	r2, [sp, #200]
	movs	r0, #2
	ldr	r3, [sp, #192]
.LPIC53:
	add	r1, pc
	str	r2, [sp]
	ldr	r2, [sp, #176]
	bl	__printf_chk(PLT)
	mov	r2, r6
	mov	r3, r4
	mvn	r1, #99
	mov	r0, #326
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L28+120
.LPIC55:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r7
	mov	r0, r6
	bl	__stat64_time64(PLT)
	movw	r2, #16961
	movt	r2, 15
	ldr	r1, .L28+124
	ldrd	r0, r3, [sp, #192]
.LPIC57:
	add	r1, pc
	cmp	r0, r2
	mov	r0, #2
	sbcs	r3, r3, #0
	ite	ge
	movge	r2, r10
	movlt	r2, r4
	bl	__printf_chk(PLT)
	ldr	r0, .L28+128
	mov	r1, #16384
.LPIC58:
	add	r0, pc
	bl	open64(PLT)
	mov	r3, #512
	mov	r1, r0
	mov	r6, r0
	mov	r2, r5
	movs	r0, #141
	bl	syscall(PLT)
	subs	fp, r0, #0
	ble	.L18
	ldr	r2, .L28+132
	mov	r9, r4
	add	r3, sp, #232
	str	r6, [sp, #28]
.LPIC59:
	add	r2, pc
	b	.L17
.L27:
	ldrb	lr, [ip, #1]	@ zero_extendqisi2
	cmp	lr, #0
	bne	.L22
.L14:
	add	r4, r4, r10
	ldrb	r1, [r5, r6]	@ zero_extendqisi2
	adds	r0, r5, r4
	add	r9, r9, r7
	cmp	r1, #46
	ite	ne
	movne	r1, #8
	moveq	r1, #4
	ldrb	r0, [r0, #-1]	@ zero_extendqisi2
	cmp	r0, r1
	it	eq
	addeq	r8, r8, #1
	cmp	r4, fp
	bge	.L26
.L17:
	add	r6, r4, #10
	ldrh	r10, [r3, r4]
	add	ip, r5, r6
	mov	r1, r2
	mov	r0, ip
	movs	r7, #1
	ldrb	lr, [r5, r6]	@ zero_extendqisi2
	cmp	lr, #46
	beq	.L27
.L22:
	ldrb	r7, [r5, r6]	@ zero_extendqisi2
	cmp	r7, #46
	bne	.L23
	ldrb	lr, [ip, #1]	@ zero_extendqisi2
	movs	r7, #1
	cmp	lr, #46
	bne	.L23
	ldrb	ip, [ip, #2]	@ zero_extendqisi2
	cmp	ip, #0
	beq	.L14
.L23:
	strd	r3, r2, [sp, #20]
	bl	strcmp(PLT)
	clz	r7, r0
	ldrd	r3, r2, [sp, #20]
	lsrs	r7, r7, #5
	b	.L14
.L26:
	ldr	r6, [sp, #28]
.L12:
	ldr	r1, .L28+136
	mov	r3, r8
	mov	r2, r9
	movs	r0, #2
.LPIC60:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, r6
	bl	close(PLT)
	ldr	r0, .L28+140
.LPIC61:
	add	r0, pc
	bl	unlink(PLT)
	ldr	r0, .L28+144
.LPIC62:
	add	r0, pc
	bl	rmdir(PLT)
	add	sp, sp, #740
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L18:
	mov	r9, r4
	b	.L12
.L29:
	.align	3
.L28:
	.word	0
	.word	0
	.word	.LC5-(.LPIC3+4)
	.word	.LC6-(.LPIC5+4)
	.word	.LC7-(.LPIC6+4)
	.word	.LC12-(.LPIC19+4)
	.word	.LC8-(.LPIC9+4)
	.word	.LC9-(.LPIC12+4)
	.word	.LC10-(.LPIC15+4)
	.word	.LC11-(.LPIC18+4)
	.word	.LC13-(.LPIC21+4)
	.word	.LC14-(.LPIC22+4)
	.word	.LC15-(.LPIC27+4)
	.word	.LC16-(.LPIC28+4)
	.word	.LC17-(.LPIC30+4)
	.word	.LC18-(.LPIC31+4)
	.word	.LC19-(.LPIC32+4)
	.word	.LC20-(.LPIC33+4)
	.word	.LC21-(.LPIC34+4)
	.word	.LC22-(.LPIC36+4)
	.word	.LC23-(.LPIC37+4)
	.word	.LC24-(.LPIC39+4)
	.word	.LC25-(.LPIC41+4)
	.word	.LC26-(.LPIC42+4)
	.word	.LC27-(.LPIC43+4)
	.word	.LC28-(.LPIC46+4)
	.word	.LC29-(.LPIC48+4)
	.word	.LANCHOR1-(.LPIC49+4)
	.word	.LC30-(.LPIC51+4)
	.word	.LC31-(.LPIC53+4)
	.word	.LC32-(.LPIC55+4)
	.word	.LC33-(.LPIC57+4)
	.word	.LC34-(.LPIC58+4)
	.word	.LC6-(.LPIC59+4)
	.word	.LC35-(.LPIC60+4)
	.word	.LC6-(.LPIC61+4)
	.word	.LC5-(.LPIC62+4)
	.fnend
	.size	_ZL5filesv, .-_ZL5filesv
	.section	.rodata.str1.4
	.align	2
.LC36:
	.ascii	"sendmmsg\000"
	.align	2
.LC37:
	.ascii	"sent %u %u\012\000"
	.align	2
.LC38:
	.ascii	"recvmmsg\000"
	.align	2
.LC39:
	.ascii	"got %u %s %u %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL7lettersv, %function
_ZL7lettersv:
	.fnstart
.LFB92:
	@ args = 0, pretend = 0, frame = 312
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #0
	ldr	r5, .L34
	.pad #324
	sub	sp, sp, #324
	movs	r1, #2
.LPIC63:
	add	r5, pc
	add	r3, sp, #24
	adds	r5, r5, #16
	movs	r0, #1
	str	r3, [sp, #16]
	bl	socketpair(PLT)
	add	r3, sp, #128
	str	r3, [sp, #12]
	ldmia	r5!, {r0, r1, r2, r3}
	add	r4, sp, #32
	mov	r7, r4
	add	r8, sp, #56
	ldr	r10, [sp, #12]
	movs	r6, #0
	mov	fp, r8
	mov	r9, #1
	stmia	r7!, {r0, r1, r2, r3}
	movs	r2, #96
	ldm	r5, {r0, r1}
	stm	r7, {r0, r1}
	mov	r1, r6
	mov	r0, r10
	strd	r6, r6, [r8]
	add	r5, sp, #104
	strd	r6, r6, [r8, #8]
	strd	r6, r6, [r8, #16]
	bl	memset(PLT)
	mov	r1, r6
	add	r6, sp, #80
	add	r3, sp, #224
	movs	r2, #96
	mov	r0, r3
	mov	r7, r3
	str	r3, [sp, #20]
	bl	memset(PLT)
.L31:
	mov	r0, r4
	add	r10, r10, #32
	bl	strlen(PLT)
	strd	r4, r0, [r6]
	adds	r4, r4, #8
	str	fp, [r5]
	str	r5, [r7, #8]
	movs	r3, #7
	str	r6, [r10, #-24]
	add	fp, fp, #8
	str	r3, [r5, #4]
	adds	r6, r6, #8
	str	r9, [r7, #12]
	adds	r5, r5, #8
	str	r9, [r10, #-20]
	adds	r7, r7, #32
	cmp	r4, r8
	bne	.L31
	ldr	r6, [sp, #16]
	movs	r5, #0
	str	r5, [sp]
	movs	r3, #2
	ldr	r2, [sp, #12]
	mov	r0, #374
	ldr	r1, [r6]
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L34+4
.LPIC64:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L34+8
	ldr	r3, [sp, #188]
	movs	r0, #2
	ldr	r2, [sp, #156]
.LPIC65:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r1, [r6, #4]
	ldr	r2, [sp, #20]
	mov	r3, #65536
	movw	r0, #417
	strd	r3, r5, [sp]
	movs	r3, #3
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L34+12
.LPIC66:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L34+16
	ldr	r5, [sp, #284]
	add	r0, sp, #64
	ldr	r2, [sp, #252]
.LPIC67:
	add	r1, pc
	strd	r5, r0, [sp]
	mov	r3, r4
	movs	r0, #2
	bl	__printf_chk(PLT)
	add	sp, sp, #324
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L35:
	.align	2
.L34:
	.word	.LANCHOR1-(.LPIC63+4)
	.word	.LC36-(.LPIC64+4)
	.word	.LC37-(.LPIC65+4)
	.word	.LC38-(.LPIC66+4)
	.word	.LC39-(.LPIC67+4)
	.fnend
	.size	_ZL7lettersv, .-_ZL7lettersv
	.section	.rodata.str1.4
	.align	2
.LC40:
	.ascii	"getresuid\000"
	.align	2
.LC41:
	.ascii	"ids %d %d %d\012\000"
	.align	2
.LC42:
	.ascii	"setreuid\000"
	.align	2
.LC43:
	.ascii	"setresgid\000"
	.align	2
.LC44:
	.ascii	"setresuid\000"
	.align	2
.LC45:
	.ascii	"setfsuid\000"
	.align	2
.LC46:
	.ascii	"getgroups\000"
	.align	2
.LC47:
	.ascii	"setgroups\000"
	.align	2
.LC48:
	.ascii	"capget\000"
	.align	2
.LC49:
	.ascii	"caps %x %x\012\000"
	.align	2
.LC50:
	.ascii	"version %x\012\000"
	.align	2
.LC51:
	.ascii	"getpriority\000"
	.align	2
.LC52:
	.ascii	"setpriority\000"
	.align	2
.LC53:
	.ascii	"sched_getscheduler\000"
	.align	2
.LC54:
	.ascii	"sched_getparam\000"
	.align	2
.LC55:
	.ascii	"priority %d\012\000"
	.align	2
.LC56:
	.ascii	"sched_get_priority_max\000"
	.align	2
.LC57:
	.ascii	"sched_get_priority_min\000"
	.align	2
.LC58:
	.ascii	"sched_setscheduler\000"
	.align	2
.LC59:
	.ascii	"affinity %d %d\012\000"
	.align	2
.LC60:
	.ascii	"sched_setaffinity\000"
	.align	2
.LC61:
	.ascii	"sched_getaffinity\000"
	.align	2
.LC62:
	.ascii	"getcpu\000"
	.align	2
.LC63:
	.ascii	"cpu %d\012\000"
	.align	2
.LC64:
	.ascii	"a name that is far too long\000"
	.align	2
.LC65:
	.ascii	"prctl\000"
	.align	2
.LC66:
	.ascii	"name %s\012\000"
	.align	2
.LC67:
	.ascii	"parent's signal %d\012\000"
	.align	2
.LC68:
	.ascii	"personality\000"
	.align	2
.LC69:
	.ascii	"mincore\000"
	.align	2
.LC70:
	.ascii	"pages %d %d\012\000"
	.align	2
.LC71:
	.ascii	"mlock2\000"
	.align	2
.LC72:
	.ascii	"munlockall\000"
	.align	2
.LC73:
	.ascii	"rt_sigpending\000"
	.align	2
.LC74:
	.ascii	"waiting %llx\012\000"
	.align	2
.LC75:
	.ascii	"waiting %llx, came %d\012\000"
	.align	2
.LC76:
	.ascii	"rt_sigsuspend\000"
	.align	2
.LC77:
	.ascii	"came %d\012\000"
	.align	2
.LC78:
	.ascii	"rt_sigtimedwait\000"
	.align	2
.LC79:
	.ascii	"signal %d from us %d, came %d\012\000"
	.align	2
.LC80:
	.ascii	"sigaltstack\000"
	.align	2
.LC81:
	.ascii	"flags %d\012\000"
	.align	2
.LC82:
	.ascii	"same %d %zu\012\000"
	.align	2
.LC83:
	.ascii	"waitid\000"
	.align	2
.LC84:
	.ascii	"child %d %d %d %d\012\000"
	.align	2
.LC85:
	.ascii	"x\000"
	.align	2
.LC86:
	.ascii	"sethostname\000"
	.align	2
.LC87:
	.ascii	"/\000"
	.align	2
.LC88:
	.ascii	"chroot\000"
	.align	2
.LC89:
	.ascii	"mount\000"
	.align	2
.LC90:
	.ascii	"reboot\000"
	.align	2
.LC91:
	.ascii	"acct\000"
	.align	2
.LC92:
	.ascii	"/x\000"
	.align	2
.LC93:
	.ascii	"swapoff\000"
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
.LFB94:
	@ args = 0, pretend = 0, frame = 208
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r0, #1
	movs	r5, #2
	.pad #228
	sub	sp, sp, #228
	mov	r8, #3
	add	r7, sp, #68
	add	r2, sp, #56
	mov	r3, r7
	mov	fp, #5
	str	r0, [sp, #48]
	add	r0, sp, #48
	mov	r1, r0
	str	r0, [sp, #24]
	movs	r0, #209
	str	r2, [sp, #20]
	str	r8, [sp, #68]
	str	r5, [sp, #56]
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+24
	ldr	r10, .L40+28
.LPIC68:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
.LPIC86:
	add	r10, pc
	bl	getuid(PLT)
	ldr	r4, [sp, #48]
	ldr	r1, [sp, #68]
	ldr	r3, [sp, #56]
	subs	r2, r0, r4
	subs	r1, r1, r4
	clz	r2, r2
	clz	r1, r1
	subs	r3, r3, r4
	clz	r3, r3
	lsrs	r2, r2, #5
	lsrs	r1, r1, #5
	str	r1, [sp]
	ldr	r1, .L40+32
	lsrs	r3, r3, #5
	mov	r0, r5
	ldr	r4, .L40+36
.LPIC69:
	add	r1, pc
	bl	__printf_chk(PLT)
.LPIC76:
	add	r4, pc
	bl	getuid(PLT)
	mov	r1, #-1
	mov	r2, r0
	movs	r0, #70
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+40
	adds	r4, r4, #40
.LPIC70:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	bl	getgid(PLT)
	mov	r2, #-1
	mov	r3, r0
	mov	r1, r2
	movs	r0, #170
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+44
.LPIC71:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	movs	r0, #164
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+48
.LPIC72:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, #-1
	movs	r0, #138
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+52
.LPIC73:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #0
	mov	r1, r2
	movs	r0, #80
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+56
.LPIC74:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #0
	mov	r1, r2
	movs	r0, #81
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+60
.LPIC75:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	add	ip, sp, #96
	adr	r3, .L40+16
	ldrd	r2, [r3]
	strd	r2, [sp, #80]
	ldmia	r4!, {r0, r1, r2, r3}
	mov	r6, ip
	stmia	ip!, {r0, r1, r2, r3}
	add	r3, sp, #80
	mov	r2, r6
	mov	r9, r3
	ldm	r4, {r0, r1}
	stm	ip, {r0, r1}
	ldr	r4, .L40+64
	mov	r1, r3
	movs	r0, #184
.LPIC77:
	add	r4, pc
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+68
	ldrd	r2, r3, [sp, #96]
.LPIC78:
	add	r1, pc
	mov	r0, r5
	bl	__printf_chk(PLT)
	mov	r2, r6
	mov	r1, r9
	movs	r0, #184
	str	r9, [sp, #16]
	str	fp, [sp, #80]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+72
	ldr	r2, [sp, #80]
	mov	r0, r5
.LPIC80:
	add	r1, pc
	ldr	r9, .L40+76
	bl	__printf_chk(PLT)
	movs	r2, #0
	mov	r1, r2
.LPIC81:
	add	r9, pc
	movs	r0, #96
	ldr	r4, .L40+80
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
.LPIC82:
	add	r4, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #0
	mov	r3, r8
	mov	r1, r2
	movs	r0, #97
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #0
	mov	r1, r2
	movs	r0, #96
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	ldr	r9, .L40+84
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #0
	mov	r1, r2
	mvn	r3, #4
	movs	r0, #97
.LPIC93:
	add	r9, pc
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZL3sayPKcl(PLT)
	movs	r3, #0
	mov	r2, r3
	movs	r1, #7
	movs	r0, #97
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	ldr	r4, .L40+88
	bl	_ZL3sayPKcl(PLT)
	movs	r1, #0
	movs	r0, #157
	movs	r3, #9
	str	r3, [sp, #68]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r7
	movs	r1, #0
	movs	r0, #155
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+92
.LPIC89:
	add	r4, pc
.LPIC87:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+96
	ldr	r2, [sp, #68]
	mov	r0, r5
.LPIC88:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r1, #1
	movs	r0, #159
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r5
	movs	r0, #160
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+100
.LPIC90:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r1, #0
	movs	r0, #159
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZL3sayPKcl(PLT)
	movs	r1, #77
	movs	r0, #159
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	movs	r4, #0
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #0
	mov	r1, r2
	mov	r3, r7
	movs	r0, #156
	str	fp, [sp, #68]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r7
	movs	r2, #1
	movs	r1, #0
	movs	r0, #156
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r7
	mov	r2, r8
	mov	r1, r4
	movs	r0, #156
	str	r4, [sp, #68]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	ldr	r9, .L40+104
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r4
	movs	r0, #157
.LPIC98:
	add	r9, pc
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #64
	mov	r1, r4
	mov	r0, r6
	bl	memset(PLT)
	movs	r2, #64
	mov	r3, r6
	mov	r1, r4
	movs	r0, #242
	bl	syscall(PLT)
	ldr	r3, [sp, #96]
	cmp	r0, r4
	ldr	r1, .L40+108
	ite	le
	movle	r2, #0
	movgt	r2, #1
	subs	r3, r3, r4
.LPIC97:
	add	r1, pc
	it	ne
	movne	r3, #1
	mov	r0, r5
	bl	__printf_chk(PLT)
	mov	r3, r6
	movs	r2, #64
	mov	r1, r4
	movs	r0, #241
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	movs	r2, #64
	mov	r1, r4
	mov	r0, r6
	bl	memset(PLT)
	mov	r3, r6
	movs	r2, #64
	mov	r1, r4
	movs	r0, #241
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	ldr	r9, .L40+112
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r8
	mov	r3, r6
	mov	r1, r4
	movs	r0, #242
.LPIC104:
	add	r9, pc
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+116
.LPIC100:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r10, [sp, #16]
	mov	r3, r4
	mov	r2, r4
	mov	r1, r10
	movw	r0, #345
	movw	ip, #65535
	str	ip, [sp, #80]
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+120
.LPIC101:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, [sp, #80]
	ldr	r1, .L40+124
	movw	r3, #65534
	cmp	r2, r3
	mov	r0, r5
	ite	hi
	movhi	r2, #0
	movls	r2, #1
.LPIC102:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r2, .L40+128
	strd	r4, r4, [sp]
	mov	r3, r4
	str	r4, [sp, #96]
.LPIC103:
	add	r2, pc
	movs	r1, #15
	movs	r0, #172
	strd	r4, r4, [r6, #4]
	str	r4, [r6, #12]
	strb	r4, [r6, #16]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r6
	movs	r1, #16
	movs	r0, #172
	strd	r4, r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+132
	mov	r2, r6
	mov	r0, r5
.LPIC106:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r3, r4
	movs	r2, #10
	movs	r1, #1
	movs	r0, #172
	strd	r4, r4, [sp]
	str	fp, [sp, #80]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r10
	mov	r1, r5
	movs	r0, #172
	strd	r4, r4, [sp]
	str	r10, [sp, #16]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+136
	ldr	r2, [sp, #80]
	mov	r0, r5
.LPIC109:
	add	r1, pc
	mov	r10, #0
	bl	__printf_chk(PLT)
	mov	r3, r4
	movs	r2, #1
	movs	r1, #38
	movs	r0, #172
	strd	r4, r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	mov	fp, #0
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r4
	movs	r1, #39
	movs	r0, #172
	strd	r4, r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r4
	movs	r1, #30
	movs	r0, #172
	strd	r4, r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r4
	movw	r1, #9999
	movs	r0, #172
	strd	r4, r4, [sp]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	ldr	r9, .L40+140
	bl	_ZL3sayPKcl(PLT)
	mov	r1, #-1
	movs	r0, #136
.LPIC115:
	add	r9, pc
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+144
.LPIC114:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r8
	strd	r10, [sp, #8]
	mov	r3, #-1
	mov	r1, #8192
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #34
	bl	mmap64(PLT)
	add	r2, r0, #4096
	mov	ip, #1
	mov	r8, r0
	mov	r3, r7
	mov	r1, r0
	strb	ip, [r2]
	mov	r2, #8192
	strb	ip, [r0]
	movs	r0, #219
	strh	r4, [sp, #68]	@ movhi
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	ldrb	r3, [sp, #69]	@ zero_extendqisi2
	ldrb	r2, [sp, #68]	@ zero_extendqisi2
	mov	r0, r5
	ldr	r1, .L40+148
	and	r3, r3, #1
	and	r2, r2, #1
.LPIC116:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r3, r7
	mov	r2, #4096
	add	r1, r8, #1
	movs	r0, #219
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, #4096
	mov	r1, r8
	mov	r0, #390
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+152
.LPIC118:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	movs	r0, #153
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+156
.LPIC119:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r8
	mov	r1, #8192
	mov	r8, #8
	bl	munmap(PLT)
	ldr	r1, .L40+160
	movs	r0, #10
.LPIC120:
	add	r1, pc
	bl	signal(PLT)
	vldr.64	d7, .L40	@ int
	strd	r10, [sp, #40]
	add	r10, sp, #32
	mov	r3, r4
	mov	r2, r10
	vstr.64	d7, [sp, #32]	@ int
	mov	r1, r4
	vldr.64	d7, .L40+8	@ int
	movs	r0, #175
	str	r8, [sp]
	ldr	fp, .L40+164
	vstr.64	d7, [sp, #48]	@ int
	bl	syscall(PLT)
	ldr	r9, [sp, #24]
	mov	r2, r8
	movs	r0, #176
.LPIC129:
	add	fp, pc
	mov	r1, r9
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+168
.LPIC121:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+172
	ldrd	r2, [sp, #48]
.LPIC122:
	add	r1, pc
	mov	r0, r5
	bl	__printf_chk(PLT)
	bl	getpid(PLT)
	movs	r2, #10
	mov	r1, r0
	movs	r0, #37
	bl	syscall(PLT)
	mov	r1, r9
	ldr	r9, .L40+176
	mov	r2, r8
	movs	r0, #176
.LPIC123:
	add	r9, pc
	bl	syscall(PLT)
	ldr	r1, .L40+180
	mov	r0, r5
	ldr	r3, [r9]
.LPIC124:
	add	r1, pc
	str	r3, [sp]
	ldrd	r2, [sp, #48]
	bl	__printf_chk(PLT)
	mov	r2, r8
	add	r1, sp, #40
	movs	r0, #179
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+184
.LPIC125:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+188
	ldr	r2, [r9]
	mov	r0, r5
.LPIC127:
	add	r1, pc
	bl	__printf_chk(PLT)
	str	r4, [r9]
	bl	getpid(PLT)
	movs	r2, #10
	mov	r1, r0
	movs	r0, #37
	bl	syscall(PLT)
	movs	r2, #128
	mov	r1, r4
	mov	r0, r6
	bl	memset(PLT)
	ldr	r3, [sp, #16]
	str	r8, [sp]
	mov	r2, r6
	str	r4, [sp, #80]
	mov	r1, r10
	strd	r4, r4, [r3, #4]
	movw	r0, #421
	str	r4, [r3, #12]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, fp
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, [sp, #96]
	ldr	r3, [sp, #108]
	str	r2, [sp, #28]
	str	r3, [sp, #24]
	bl	getpid(PLT)
	ldr	r3, [sp, #24]
	ldr	r1, [r9]
	subs	r3, r3, r0
	str	r1, [sp]
	clz	r3, r3
	ldr	r1, .L40+192
	ldr	r2, [sp, #28]
	mov	r0, r5
	lsrs	r3, r3, #5
.LPIC131:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r9, .L40+196
	ldr	r3, [sp, #16]
	mov	r2, r6
	mov	r1, r10
	str	r8, [sp]
	movw	r0, #421
	ldr	r8, .L40+200
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, fp
.LPIC134:
	add	r9, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r2, r7
	ldr	r1, [sp, #20]
	movs	r0, #186
	mov	r3, #65536
.LPIC133:
	add	r8, pc
	str	r3, [sp, #64]
	str	r4, [sp, #60]
	strd	r4, r4, [sp, #68]
	str	r4, [sp, #76]
	str	r8, [sp, #56]
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+204
	ldr	r2, [sp, #72]
	mov	r0, r5
.LPIC135:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r2, r7
	mov	r1, r4
	movs	r0, #186
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	_ZL3sayPKcl(PLT)
	ldr	r2, [sp, #68]
	ldr	r1, .L40+208
	mov	r0, r5
	sub	r2, r2, r8
	ldr	r3, [sp, #76]
	clz	r2, r2
.LPIC138:
	add	r1, pc
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L39
	ldr	r8, .L40+212
	mov	r3, r6
	mov	r2, r0
	mov	r7, r0
	mov	r9, #4
.LPIC139:
	add	r8, pc
	movs	r1, #1
	str	r4, [sp, #4]
	str	r9, [sp]
	mov	r0, #280
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	_ZL3sayPKcl(PLT)
	ldr	r3, [sp, #108]
	ldr	r1, .L40+216
	mov	r0, r5
	subs	r3, r3, r7
	ldr	r2, [sp, #96]
	clz	r3, r3
.LPIC140:
	add	r1, pc
	ldr	r5, .L40+220
	lsrs	r3, r3, #5
	str	r3, [sp]
	ldr	r3, [sp, #116]
.LPIC144:
	add	r5, pc
	str	r3, [sp, #4]
	ldr	r3, [sp, #104]
	bl	__printf_chk(PLT)
	mov	r3, r6
	mov	r2, r4
	mov	r1, r4
	strd	r9, r4, [sp]
	mov	r0, #280
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	_ZL3sayPKcl(PLT)
	bl	_ZL5filesv(PLT)
	bl	_ZL7lettersv(PLT)
	ldr	r1, .L40+224
	movs	r2, #1
	movs	r0, #74
.LPIC142:
	add	r1, pc
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+228
.LPIC143:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r5
	movs	r0, #61
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+232
.LPIC145:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r5
	mov	r1, r4
	strd	r4, r4, [sp]
	movs	r0, #21
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+236
.LPIC147:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r3, r4
	mov	r2, r4
	mov	r1, r4
	str	r4, [sp]
	movs	r0, #88
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+240
.LPIC148:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r1, r4
	movs	r0, #51
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+244
.LPIC149:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	ldr	r1, .L40+248
	movs	r0, #115
.LPIC150:
	add	r1, pc
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L40+252
.LPIC151:
	add	r0, pc
	bl	_ZL3sayPKcl(PLT)
	mov	r0, r4
	add	sp, sp, #228
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L39:
	movs	r0, #7
	bl	_exit(PLT)
.L41:
	.align	3
.L40:
	.word	512
	.word	0
	.word	9
	.word	0
	.word	537396514
	.word	0
	.word	.LC40-(.LPIC68+4)
	.word	.LC53-(.LPIC86+4)
	.word	.LC41-(.LPIC69+4)
	.word	.LANCHOR1-(.LPIC76+4)
	.word	.LC42-(.LPIC70+4)
	.word	.LC43-(.LPIC71+4)
	.word	.LC44-(.LPIC72+4)
	.word	.LC45-(.LPIC73+4)
	.word	.LC46-(.LPIC74+4)
	.word	.LC47-(.LPIC75+4)
	.word	.LC48-(.LPIC77+4)
	.word	.LC49-(.LPIC78+4)
	.word	.LC50-(.LPIC80+4)
	.word	.LC51-(.LPIC81+4)
	.word	.LC52-(.LPIC82+4)
	.word	.LC58-(.LPIC93+4)
	.word	.LC56-(.LPIC89+4)
	.word	.LC54-(.LPIC87+4)
	.word	.LC55-(.LPIC88+4)
	.word	.LC57-(.LPIC90+4)
	.word	.LC60-(.LPIC98+4)
	.word	.LC59-(.LPIC97+4)
	.word	.LC65-(.LPIC104+4)
	.word	.LC61-(.LPIC100+4)
	.word	.LC62-(.LPIC101+4)
	.word	.LC63-(.LPIC102+4)
	.word	.LC64-(.LPIC103+4)
	.word	.LC66-(.LPIC106+4)
	.word	.LC67-(.LPIC109+4)
	.word	.LC69-(.LPIC115+4)
	.word	.LC68-(.LPIC114+4)
	.word	.LC70-(.LPIC116+4)
	.word	.LC71-(.LPIC118+4)
	.word	.LC72-(.LPIC119+4)
	.word	_ZL4notei-(.LPIC120+4)
	.word	.LC78-(.LPIC129+4)
	.word	.LC73-(.LPIC121+4)
	.word	.LC74-(.LPIC122+4)
	.word	.LANCHOR0-(.LPIC123+4)
	.word	.LC75-(.LPIC124+4)
	.word	.LC76-(.LPIC125+4)
	.word	.LC77-(.LPIC127+4)
	.word	.LC79-(.LPIC131+4)
	.word	.LC80-(.LPIC134+4)
	.word	_ZZL8arrivalsvE4room-(.LPIC133+4)
	.word	.LC81-(.LPIC135+4)
	.word	.LC82-(.LPIC138+4)
	.word	.LC83-(.LPIC139+4)
	.word	.LC84-(.LPIC140+4)
	.word	.LC87-(.LPIC144+4)
	.word	.LC85-(.LPIC142+4)
	.word	.LC86-(.LPIC143+4)
	.word	.LC88-(.LPIC145+4)
	.word	.LC89-(.LPIC147+4)
	.word	.LC90-(.LPIC148+4)
	.word	.LC91-(.LPIC149+4)
	.word	.LC92-(.LPIC150+4)
	.word	.LC93-(.LPIC151+4)
	.fnend
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
.LC1:
	.word	100
	.word	5
	.word	200
	.word	7
.LC2:
	.ascii	"one\000"
	.space	4
	.ascii	"three\000"
	.space	2
	.ascii	"\000"
	.space	7
.LC0:
	.word	9
	.word	9
	.word	9
	.word	9
	.word	9
	.word	9
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZL4came, %object
	.size	_ZL4came, 4
_ZL4came:
	.space	4
	.type	_ZZL8arrivalsvE4room, %object
	.size	_ZZL8arrivalsvE4room, 65536
_ZZL8arrivalsvE4room:
	.space	65536
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
