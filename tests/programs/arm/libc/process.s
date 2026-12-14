# exit: 21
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
	.file	"process.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC13:
	.ascii	"%s: exit %d\012\000"
	.align	2
.LC14:
	.ascii	"%s: signal %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	how, %function
how:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r1
	ldr	r4, .L6
	mov	r1, r0
	ands	r2, r3, #127
.LPIC2:
	add	r4, pc
	bne	.L2
	ldr	r0, .L6+4
	ubfx	r2, r3, #8, #8
.LPIC0:
	add	r0, pc
	bl	printf(PLT)
.L3:
	ldr	r3, .L6+8
	ldr	r3, [r4, r3]
	pop	{r4, lr}
	ldr	r0, [r3]
	b	fflush(PLT)
.L2:
	ldr	r0, .L6+12
.LPIC1:
	add	r0, pc
	bl	printf(PLT)
	b	.L3
.L7:
	.align	2
.L6:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	.LC13-(.LPIC0+4)
	.word	stdout(GOT)
	.word	.LC14-(.LPIC1+4)
	.size	how, .-how
	.section	.rodata.str1.4
	.align	2
.LC15:
	.ascii	"w\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	put, %function
put:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	ldr	r1, .L10
	mov	r6, r2
	mov	r5, r0
.LPIC3:
	add	r1, pc
	bl	fopen(PLT)
	mov	r4, r0
	mov	r1, r4
	mov	r0, r7
	bl	fputs(PLT)
	mov	r0, r4
	bl	fclose(PLT)
	mov	r1, r6
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	chmod(PLT)
.L11:
	.align	2
.L10:
	.word	.LC15-(.LPIC3+4)
	.size	put, .-put
	.section	.rodata.str1.4
	.align	2
.LC16:
	.ascii	"none\000"
	.align	2
.LC17:
	.ascii	"blocked\000"
	.align	2
.LC18:
	.ascii	"open\000"
	.align	2
.LC19:
	.ascii	"ignored\000"
	.align	2
.LC20:
	.ascii	"usual\000"
	.align	2
.LC21:
	.ascii	"ok\000"
	.align	2
.LC22:
	.ascii	"bad\000"
	.align	2
.LC23:
	.ascii	"shut\000"
	.align	2
.LC1:
	.ascii	"again\000"
	.align	2
.LC24:
	.ascii	"again: %d args\000"
	.align	2
.LC25:
	.ascii	" [%s]\000"
	.align	2
.LC26:
	.ascii	"X\000"
	.align	2
.LC27:
	.ascii	", X=%s, %d variables, 10 %s, 12 %s\000"
	.align	2
.LC28:
	.ascii	", usr1 %s, pid %s, fd 9 %s\012\000"
	.align	2
.LC29:
	.ascii	"crash\000"
	.align	2
.LC11:
	.ascii	"pipe\000"
	.align	2
.LC30:
	.ascii	"more\012\000"
	.align	2
.LC2:
	.ascii	"seven\000"
	.align	2
.LC32:
	.ascii	"PATH=/bin:/usr/bin\000"
	.align	2
.LC33:
	.ascii	"X=1\000"
	.align	2
.LC34:
	.ascii	"/bin:/usr/bin\000"
	.align	2
.LC35:
	.ascii	"PATH\000"
	.align	2
.LC36:
	.ascii	"echo script $0 $1 $#\012\000"
	.align	2
.LC37:
	.ascii	"w/script\000"
	.align	2
.LC38:
	.ascii	"#!/bin/sh -e\012echo named $0 $1; false; echo no\012"
	.ascii	"\000"
	.align	2
.LC39:
	.ascii	"w/named\000"
	.align	2
.LC40:
	.ascii	"x\012\000"
	.align	2
.LC41:
	.ascii	"w/plain\000"
	.align	2
.LC42:
	.ascii	"#!/none/sh\012\000"
	.align	2
.LC43:
	.ascii	"w/bad\000"
	.align	2
.LC44:
	.ascii	"#!/bin/echo one two\012\000"
	.align	2
.LC45:
	.ascii	"w/args\000"
	.align	2
.LC46:
	.ascii	"/proc/self/exe\000"
	.align	2
.LC47:
	.ascii	"execv(self, words)\000"
	.align	2
.LC48:
	.ascii	"%s failed: %s\012\000"
	.align	2
.LC49:
	.ascii	"execve(self, words, some)\000"
	.align	2
.LC50:
	.ascii	"execve(self, words, 0)\000"
	.align	2
.LC51:
	.ascii	"a b\000"
	.align	2
.LC0:
	.ascii	"me\000"
	.align	2
.LC52:
	.ascii	"c\000"
	.align	2
.LC53:
	.ascii	"\000"
	.align	2
.LC54:
	.ascii	"execl(self, \"me\", \"again\", \"a b\", \"\", \"c\""
	.ascii	", (char *)0)\000"
	.align	2
.LC55:
	.ascii	"execle(self, \"me\", \"again\", \"crash\", (char *)"
	.ascii	"0, some)\000"
	.align	2
.LC56:
	.ascii	"there\000"
	.align	2
.LC57:
	.ascii	"hello\000"
	.align	2
.LC58:
	.ascii	"echo\000"
	.align	2
.LC59:
	.ascii	"/bin/echo\000"
	.align	2
.LC60:
	.ascii	"execl(\"/bin/echo\", \"echo\", \"hello\", \"there\""
	.ascii	", (char *)0)\000"
	.align	2
.LC61:
	.ascii	"path\000"
	.align	2
.LC62:
	.ascii	"by\000"
	.align	2
.LC63:
	.ascii	"execlp(\"echo\", \"echo\", \"by\", \"path\", (char "
	.ascii	"*)0)\000"
	.align	2
.LC64:
	.ascii	"nothing\000"
	.align	2
.LC65:
	.ascii	"execlp(\"nothing\", \"nothing\", (char *)0)\000"
	.align	2
.LC66:
	.ascii	"p\000"
	.align	2
.LC67:
	.ascii	"s\000"
	.align	2
.LC68:
	.ascii	"execl(\"w/script\", \"s\", \"p\", (char *)0)\000"
	.align	2
.LC69:
	.ascii	"execlp(\"w/script\", \"s\", \"p\", (char *)0)\000"
	.align	2
.LC70:
	.ascii	"execl(\"w/named\", \"s\", \"p\", (char *)0)\000"
	.align	2
.LC71:
	.ascii	"q\000"
	.align	2
.LC72:
	.ascii	"execl(\"w/args\", \"s\", \"p\", \"q\", (char *)0)\000"
	.align	2
.LC73:
	.ascii	"execl(\"w/bad\", \"s\", (char *)0)\000"
	.align	2
.LC74:
	.ascii	"execl(\"w/plain\", \"s\", (char *)0)\000"
	.align	2
.LC75:
	.ascii	"execl(\"w\", \"s\", (char *)0)\000"
	.align	2
.LC76:
	.ascii	"w/script/x\000"
	.align	2
.LC77:
	.ascii	"execl(\"w/script/x\", \"s\", (char *)0)\000"
	.align	2
.LC78:
	.ascii	"execvp(\"\", words)\000"
	.align	2
.LC79:
	.ascii	"/none:w:/bin\000"
	.align	2
.LC9:
	.ascii	"script\000"
	.align	2
.LC80:
	.ascii	"execlp(\"script\", \"s\", \"p\", (char *)0)\000"
	.align	2
.LC81:
	.ascii	"plain\000"
	.align	2
.LC82:
	.ascii	"execlp(\"plain\", \"s\", \"p\", (char *)0)\000"
	.align	2
.LC83:
	.ascii	"echo from the shell; exit 4\000"
	.align	2
.LC84:
	.ascii	"system\000"
	.align	2
.LC85:
	.ascii	"kill -9 $$\000"
	.align	2
.LC86:
	.ascii	"nothing 2>/dev/null\000"
	.align	2
.LC87:
	.ascii	"system(0) = %d\012\000"
	.align	2
.LC88:
	.ascii	"X=5 /proc/self/exe again >/dev/null 2>&1; echo a > "
	.ascii	"w/a; cat w/a; rm w/a; ls w\000"
	.align	2
.LC89:
	.ascii	"r\000"
	.align	2
.LC90:
	.ascii	"echo one; echo two; exit 3\000"
	.align	2
.LC91:
	.ascii	"read %s\000"
	.align	2
.LC92:
	.ascii	"pclose\000"
	.align	2
.LC93:
	.ascii	"sort; exit 2\000"
	.align	2
.LC94:
	.ascii	"c\012a\012b\012\000"
	.align	2
.LC95:
	.ascii	"we\000"
	.align	2
.LC8:
	.ascii	"cat\000"
	.align	2
.LC96:
	.ascii	"first\012\000"
	.align	2
.LC97:
	.ascii	"pclose f\000"
	.align	2
.LC98:
	.ascii	"second\012\000"
	.align	2
.LC99:
	.ascii	"pclose g\000"
	.align	2
.LC100:
	.ascii	"rw\000"
	.align	2
.LC101:
	.ascii	"x\000"
	.align	2
.LC102:
	.ascii	"popen rw: %d %d\012\000"
	.align	2
.LC103:
	.ascii	"popen q: %d %d\012\000"
	.align	2
.LC104:
	.ascii	"while :; do echo y; done\000"
	.align	2
.LC105:
	.ascii	"got %s\000"
	.align	2
.LC106:
	.ascii	"w/out\000"
	.align	2
.LC108:
	.ascii	"/bin/sh\000"
	.align	2
.LC109:
	.ascii	"spawn %d\012\000"
	.align	2
.LC110:
	.ascii	"spawned\000"
	.align	2
.LC111:
	.ascii	"cat w/out\000"
	.align	2
.LC113:
	.ascii	"spawnp %d\012\000"
	.align	2
.LC114:
	.ascii	"missing\000"
	.align	2
.LC115:
	.ascii	"spawnp %d\000"
	.align	2
.LC116:
	.ascii	" id %d\012\000"
	.align	2
.LC117:
	.ascii	"/none\000"
	.align	2
.LC118:
	.ascii	"missing %d, plain %d\012\000"
	.align	2
.LC119:
	.ascii	"script %d\012\000"
	.align	2
.LC120:
	.ascii	"mask\000"
	.align	2
.LC121:
	.ascii	"default\000"
	.align	2
.LC122:
	.ascii	"cloexec %d\012\000"
	.align	2
.LC124:
	.ascii	"broken pipe\000"
	.align	2
.LC125:
	.ascii	"last\012\000"
	.align	2
.LC126:
	.ascii	"rm -rf w; echo replaced $1; exit 21\000"
	.align	2
.LC5:
	.ascii	"-c\000"
	.align	2
.LC4:
	.ascii	"sh\000"
	.align	2
.LC127:
	.ascii	"y\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 1288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	cmp	r0, #1
	ldr	r6, .L101
	subw	sp, sp, #1308
.LPIC19:
	add	r6, pc
	ble	.L13
	mov	r8, r1
	ldr	r1, .L101+4
	mov	r7, r0
.LPIC15:
	add	r1, pc
	ldr	r0, [r8, #4]
	bl	strcmp(PLT)
	mov	r4, r0
	cmp	r0, #0
	beq	.L72
.L13:
	ldr	r3, .L101+8
	add	r4, sp, #104
	ldr	r2, .L101+12
	add	r7, sp, #80
.LPIC26:
	add	r3, pc
	ldr	r5, .L101+16
.LPIC27:
	add	r2, pc
	str	r2, [sp, #80]
	ldr	r2, .L101+20
	str	r4, [sp, #20]
.LPIC28:
	add	r2, pc
	str	r2, [sp, #84]
	ldm	r3, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	movs	r4, #0
	str	r7, [sp, #32]
	add	r3, sp, #60
	str	r4, [sp, #88]
	str	r4, [sp, #60]
	ldr	r1, .L101+24
	ldr	r2, [r6, r5]
	add	r5, sp, #792
	ldr	r0, .L101+28
.LPIC29:
	add	r1, pc
	str	r2, [sp, #24]
	str	r3, [r2]
.LPIC30:
	add	r0, pc
	movs	r2, #1
	ldr	r8, .L101+32
	bl	setenv(PLT)
	ldr	r0, .L101+36
	movw	r1, #493
.LPIC33:
	add	r8, pc
.LPIC31:
	add	r0, pc
	bl	mkdir(PLT)
	ldr	r1, .L101+40
	mov	r0, r8
	movw	r2, #493
.LPIC32:
	add	r1, pc
	bl	put(PLT)
	ldr	r1, .L101+44
	ldr	r0, .L101+48
	movw	r2, #493
.LPIC34:
	add	r1, pc
.LPIC35:
	add	r0, pc
	bl	put(PLT)
	ldr	r1, .L101+52
	ldr	r0, .L101+56
	mov	r2, #420
.LPIC36:
	add	r1, pc
.LPIC37:
	add	r0, pc
	bl	put(PLT)
	ldr	r1, .L101+60
	ldr	r0, .L101+64
	movw	r2, #493
.LPIC38:
	add	r1, pc
.LPIC39:
	add	r0, pc
	bl	put(PLT)
	ldr	r1, .L101+68
	ldr	r0, .L101+72
	movw	r2, #493
.LPIC40:
	add	r1, pc
.LPIC41:
	add	r0, pc
	bl	put(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L73
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+76
	ldr	r1, [r5]
.LPIC45:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L74
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+80
	ldr	r1, [r5]
.LPIC49:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L75
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+84
	ldr	r1, [r5]
.LPIC53:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L76
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+88
	ldr	r1, [r5]
.LPIC62:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L77
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+92
	ldr	r1, [r5]
.LPIC69:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L78
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+96
	ldr	r1, [r5]
.LPIC76:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L79
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+100
	ldr	r1, [r5]
.LPIC83:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L80
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+104
	ldr	r1, [r5]
.LPIC88:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L81
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+108
	ldr	r1, [r5]
.LPIC94:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L82
	movs	r2, #0
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+112
	ldr	r1, [r5]
	movs	r4, #0
.LPIC100:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L83
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+116
	ldr	r1, [r5]
.LPIC106:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L84
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+120
	ldr	r1, [r5]
.LPIC113:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L85
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+124
	ldr	r1, [r5]
.LPIC118:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L86
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+128
	ldr	r1, [r5]
.LPIC123:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L87
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+132
	ldr	r1, [r5]
.LPIC128:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L88
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+136
	ldr	r1, [r5]
.LPIC133:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L89
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+140
	ldr	r1, [r5]
.LPIC137:
	add	r0, pc
	ldr	r8, .L101+144
	bl	how(PLT)
	ldr	r1, .L101+148
.LPIC139:
	add	r8, pc
	movs	r2, #1
.LPIC138:
	add	r1, pc
	mov	r0, r8
	bl	setenv(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L90
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+152
	ldr	r1, [r5]
.LPIC145:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r7, r0
	cmp	r0, #0
	beq	.L91
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r0, .L101+156
	ldr	r1, [r5]
.LPIC151:
	add	r0, pc
	ldr	r7, .L101+160
	bl	how(PLT)
	ldr	r1, .L101+164
	movs	r2, #1
	mov	r0, r8
.LPIC152:
	add	r1, pc
.LPIC155:
	add	r7, pc
	bl	setenv(PLT)
	ldr	r0, .L101+168
.LPIC154:
	add	r0, pc
	bl	system(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	how(PLT)
	ldr	r0, .L101+172
.LPIC156:
	add	r0, pc
	bl	system(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	how(PLT)
	ldr	r0, .L101+176
.LPIC158:
	add	r0, pc
	bl	system(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	how(PLT)
	mov	r0, r4
	bl	system(PLT)
	subs	r1, r0, #0
	ldr	r0, .L101+180
	it	ne
	movne	r1, #1
.LPIC160:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L101+184
	ldr	r3, [r6, r3]
	add	r6, sp, #536
	str	r3, [sp, #28]
	ldr	r0, [r3]
	bl	fflush(PLT)
	ldr	r0, .L101+188
.LPIC161:
	add	r0, pc
	bl	system(PLT)
	mov	r1, r0
	mov	r0, r7
	ldr	r7, .L101+192
	bl	how(PLT)
	ldr	r1, .L101+196
	ldr	r0, .L101+200
.LPIC165:
	add	r7, pc
.LPIC163:
	add	r1, pc
.LPIC164:
	add	r0, pc
	bl	popen(PLT)
	mov	r8, r0
	b	.L48
.L49:
	mov	r1, r6
	mov	r0, r7
	bl	printf(PLT)
.L48:
	mov	r2, r8
	mov	r1, #256
	mov	r0, r6
	bl	fgets(PLT)
	cmp	r0, #0
	bne	.L49
	ldr	r10, .L101+204
	mov	r4, r0
	mov	r0, r8
	ldr	r9, .L101+208
.LPIC166:
	add	r10, pc
	bl	pclose(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	how(PLT)
	ldr	r0, .L101+212
.LPIC167:
	add	r9, pc
	add	fp, sp, #68
	mov	r1, r9
.LPIC168:
	add	r0, pc
	bl	popen(PLT)
	mov	r7, r0
	ldr	r0, .L101+216
	mov	r1, r7
.LPIC169:
	add	r0, pc
	bl	fputs(PLT)
	mov	r0, r7
	bl	fflush(PLT)
	mov	r0, r7
	bl	pclose(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	how(PLT)
	ldr	r3, .L101+220
	ldr	r1, .L101+224
.LPIC172:
	add	r3, pc
	mov	r7, r3
	mov	r0, r3
.LPIC171:
	add	r1, pc
	bl	popen(PLT)
	mov	r1, r9
	mov	r8, r0
	mov	r0, r7
	str	r7, [sp, #36]
	bl	popen(PLT)
	mov	r7, r0
	ldr	r0, .L101+228
	mov	r1, r8
.LPIC175:
	add	r0, pc
	bl	fputs(PLT)
	mov	r0, r8
	bl	pclose(PLT)
	mov	r1, r0
	ldr	r0, .L101+232
.LPIC176:
	add	r0, pc
	bl	how(PLT)
	ldr	r0, .L101+236
	mov	r1, r7
.LPIC177:
	add	r0, pc
	bl	fputs(PLT)
	mov	r0, r7
	bl	pclose(PLT)
	mov	r1, r0
	ldr	r0, .L101+240
.LPIC178:
	add	r0, pc
	bl	how(PLT)
	bl	__errno_location(PLT)
	ldr	r3, .L101+244
	ldr	r1, .L101+248
.LPIC180:
	add	r3, pc
	str	r4, [r0]
.LPIC179:
	add	r1, pc
	mov	r0, r3
	mov	r8, r3
	str	r3, [sp, #52]
	bl	popen(PLT)
	mov	r7, r0
	bl	__errno_location(PLT)
	ldr	r2, [r0]
	ldr	r0, .L101+252
	subs	r1, r7, #0
	it	ne
	movne	r1, #1
.LPIC181:
	add	r0, pc
	bl	printf(PLT)
	bl	__errno_location(PLT)
	ldr	r1, .L101+256
	str	r4, [r0]
	mov	r0, r8
.LPIC182:
	add	r1, pc
	add	r8, sp, #280
	bl	popen(PLT)
	mov	r7, r0
	bl	__errno_location(PLT)
	ldr	r2, [r0]
	ldr	r0, .L101+260
	subs	r1, r7, #0
	it	ne
	movne	r1, #1
.LPIC184:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, [sp, #28]
	ldr	r0, [r3]
	bl	fflush(PLT)
	ldr	r1, .L101+264
	ldr	r0, .L101+268
.LPIC185:
	add	r1, pc
.LPIC186:
	add	r0, pc
	bl	popen(PLT)
	movs	r1, #9
	mov	r7, r0
	mov	r2, r0
	mov	r0, r6
	bl	fgets(PLT)
	ldr	r0, .L101+272
	mov	r1, r6
.LPIC187:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r7
	add	r7, sp, #64
	bl	pclose(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	how(PLT)
	mov	r0, r8
	movs	r2, #5
	str	r2, [r7]
	bl	posix_spawn_file_actions_init(PLT)
	ldr	r2, .L101+276
	mov	r3, #420
	movs	r1, #1
.LPIC189:
	add	r2, pc
	mov	r0, r8
	str	r3, [sp]
	movw	r3, #577
	bl	posix_spawn_file_actions_addopen(PLT)
	movs	r2, #2
	movs	r1, #1
	mov	r0, r8
	bl	posix_spawn_file_actions_adddup2(PLT)
	ldr	r3, .L101+280
	ldr	r2, .L101+284
	add	ip, sp, #120
.LPIC190:
	add	r3, pc
	str	ip, [sp]
.LPIC191:
	add	r2, pc
	str	r2, [sp, #44]
	ldr	r2, [sp, #24]
	str	r3, [sp, #40]
	adds	r3, r3, #16
	ldr	r2, [r2]
	str	r2, [sp, #4]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	mov	r3, r4
	mov	r2, r8
	ldr	r1, [sp, #44]
	mov	r0, r7
	bl	posix_spawn(PLT)
	mov	r2, r4
	mov	r10, r0
	mov	r1, fp
	ldr	r0, [r7]
	bl	waitpid(PLT)
	mov	r1, r10
	ldr	r0, .L101+288
	ldr	r10, .L101+292
.LPIC192:
	add	r0, pc
.LPIC193:
	add	r10, pc
	bl	printf(PLT)
	ldr	r1, [fp]
	mov	r0, r10
	bl	how(PLT)
	ldr	r0, .L101+296
.LPIC194:
	add	r0, pc
	bl	system(PLT)
	mov	r0, r8
	bl	posix_spawn_file_actions_destroy(PLT)
	mov	r0, r8
	bl	posix_spawn_file_actions_init(PLT)
	mov	r1, r9
	mov	r0, r8
	add	r9, sp, #92
	bl	posix_spawn_file_actions_addchdir_np(PLT)
	ldr	r3, [sp, #40]
	str	r9, [sp]
	add	r2, r3, #32
	ldr	r3, [sp, #24]
	ldm	r2, {r0, r1, r2}
	ldr	r3, [r3]
	str	r3, [sp, #4]
	mov	r3, r4
	stm	r9, {r0, r1, r2}
	mov	r2, r8
	ldr	r1, [sp, #36]
	mov	r0, r7
	bl	posix_spawnp(PLT)
	mov	r2, r4
	mov	r1, fp
	str	r0, [sp, #48]
	ldr	r0, [r7]
	bl	waitpid(PLT)
	ldr	r0, .L101+300
	ldr	r1, [sp, #48]
.LPIC198:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, [fp]
	mov	r0, r10
	bl	how(PLT)
	ldr	r2, .L101+304
	mov	r3, r4
	mov	r1, r4
.LPIC200:
	add	r2, pc
	mov	r0, r8
	str	r4, [sp]
	bl	posix_spawn_file_actions_addopen(PLT)
	ldr	r3, [sp, #24]
	str	r9, [sp]
	movs	r2, #5
	ldr	r1, [sp, #36]
	mov	r0, r7
	ldr	r3, [r3]
	str	r3, [sp, #4]
	mov	r3, r4
	str	r2, [r7]
	mov	r2, r8
	bl	posix_spawnp(PLT)
	mov	r1, r0
	ldr	r0, .L101+308
	ldr	r9, .L101+312
.LPIC202:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L101+316
	ldr	r1, [r7]
.LPIC209:
	add	r9, pc
.LPIC203:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r8
	bl	posix_spawn_file_actions_destroy(PLT)
	ldr	r1, .L101+320
	ldr	r3, [sp, #20]
	mov	r2, r4
.LPIC204:
	add	r1, pc
	str	r3, [sp]
	mov	r0, r7
	mov	r3, r4
	str	r4, [sp, #4]
	bl	posix_spawn(PLT)
	mov	r8, r0
	ldr	r0, .L101+324
	mov	r2, r4
	ldr	r3, [sp, #20]
.LPIC205:
	add	r0, pc
	str	r3, [sp]
	mov	r1, r0
	mov	r3, r4
	str	r0, [sp, #24]
	mov	r0, r7
	str	r4, [sp, #4]
	bl	posix_spawnp(PLT)
	mov	r2, r0
	ldr	r0, .L101+328
	mov	r1, r8
	add	r8, sp, #152
.LPIC206:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L101+332
	ldr	r3, [sp, #20]
	mov	r2, r4
.LPIC207:
	add	r1, pc
	str	r3, [sp]
	mov	r0, r7
	mov	r3, r4
	str	r4, [sp, #4]
	bl	posix_spawnp(PLT)
	mov	r1, r0
	ldr	r0, .L101+336
.LPIC208:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, [sp, #28]
	ldr	r0, [r1]
	bl	fflush(PLT)
	mov	r0, r5
	bl	posix_spawnattr_init(PLT)
	mov	r0, r8
	bl	sigemptyset(PLT)
	movs	r1, #10
	mov	r0, r8
	bl	sigaddset(PLT)
	mov	r0, r5
	mov	r1, r8
	bl	posix_spawnattr_setsigmask(PLT)
	mov	r0, r5
	movs	r1, #8
	bl	posix_spawnattr_setflags(PLT)
	movs	r1, #1
	movs	r0, #10
	bl	signal(PLT)
	ldr	r1, [sp, #32]
	ldr	r3, [sp, #20]
	mov	r2, r4
	str	r1, [sp, #4]
	mov	r0, r7
	mov	r1, r9
	str	r3, [sp]
	mov	r3, r5
	bl	posix_spawn(PLT)
	mov	r2, r4
	mov	r1, fp
	ldr	r0, [r7]
	bl	waitpid(PLT)
	ldr	r0, .L101+340
	ldr	r1, [fp]
.LPIC210:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r5
	mov	r1, r8
	bl	posix_spawnattr_setsigdefault(PLT)
	mov	r0, r5
	movs	r1, #12
	bl	posix_spawnattr_setflags(PLT)
	ldr	r1, [sp, #32]
	ldr	r2, [sp, #20]
	mov	r3, r5
	str	r1, [sp, #4]
	mov	r0, r7
	mov	r1, r9
	str	r2, [sp]
	mov	r2, r4
	add	r5, sp, #136
	bl	posix_spawn(PLT)
	mov	r2, r4
	mov	r1, fp
	ldr	r0, [r7]
	bl	waitpid(PLT)
	ldr	r0, .L101+344
	ldr	r1, [fp]
.LPIC212:
	add	r0, pc
	bl	how(PLT)
	mov	r0, r8
	bl	sigemptyset(PLT)
	movs	r1, #12
	mov	r0, r8
	bl	sigaddset(PLT)
	mov	r2, r4
	mov	r1, r8
	mov	r0, r4
	bl	sigprocmask(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L92
	ldr	r10, .L101+348
	mov	r2, r4
	mov	r1, r5
.LPIC216:
	add	r10, pc
	bl	waitpid(PLT)
	ldr	r1, [r5]
	mov	r0, r10
	bl	how(PLT)
	mov	r2, r4
	mov	r1, r8
	movs	r0, #1
	bl	sigprocmask(PLT)
	mov	r1, r4
	movs	r0, #10
	bl	signal(PLT)
	mov	r1, r4
	ldr	r0, [sp, #24]
	bl	open(PLT)
	movs	r1, #9
	bl	dup2(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L93
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r1, [r5]
	mov	r0, r10
	bl	how(PLT)
	movs	r2, #1
	movs	r1, #2
	movs	r0, #9
	bl	fcntl(PLT)
	movs	r1, #1
	movs	r0, #9
	bl	fcntl(PLT)
	mov	r1, r0
	ldr	r0, .L101+352
.LPIC222:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	str	r4, [r5]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L94
	mov	r2, r4
	mov	r1, r5
	bl	waitpid(PLT)
	ldr	r1, [r5]
	mov	r0, r10
	add	r8, sp, #72
	bl	how(PLT)
	ldr	r3, [sp, #40]
	adds	r3, r3, #44
	ldm	r3, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	mov	r0, r8
	bl	pipe(PLT)
	bl	fork(PLT)
	str	r0, [r7]
	cmp	r0, #0
	beq	.L95
	ldr	r0, [r8, #4]
	bl	close(PLT)
	movs	r2, #5
	mov	r1, r6
	ldr	r0, [r8]
	bl	read(PLT)
	ldr	r0, [r8]
	bl	close(PLT)
	mov	r2, r4
	mov	r1, fp
	ldr	r0, [r7]
	bl	waitpid(PLT)
	ldr	r0, .L101+356
	ldr	r1, [fp]
.LPIC229:
	add	r0, pc
	bl	how(PLT)
	ldr	r0, .L101+360
.LPIC230:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, [sp, #28]
	ldr	r0, [r3]
	bl	fflush(PLT)
	ldr	r2, .L101+364
	ldr	r3, .L101+368
.LPIC235:
	add	r2, pc
	strd	r2, r4, [sp, #4]
	ldr	r2, [sp, #52]
.LPIC231:
	add	r3, pc
	ldr	r1, .L101+372
	str	r2, [sp]
	ldr	r2, .L101+376
.LPIC233:
	add	r1, pc
	ldr	r0, [sp, #44]
.LPIC232:
	add	r2, pc
	bl	execl(PLT)
.L12:
	mov	r0, r4
	addw	sp, sp, #1308
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L72:
	add	r5, sp, #792
	mov	r1, r0
	movs	r2, #128
	ldr	fp, .L101+380
	mov	r0, r5
	mov	r10, r8
	bl	memset(PLT)
	mov	r2, r5
	mov	r1, r4
	mov	r0, r4
	bl	sigprocmask(PLT)
.LPIC17:
	add	fp, pc
	ldr	r0, .L101+384
	mov	r9, #1
	mov	r1, r7
.LPIC16:
	add	r0, pc
	bl	printf(PLT)
.L14:
	ldr	r1, [r10, #4]!
	mov	r0, fp
	add	r9, r9, #1
	bl	printf(PLT)
	cmp	r7, r9
	bne	.L14
	ldr	r0, .L101+388
.LPIC18:
	add	r0, pc
	bl	getenv(PLT)
	ldr	r3, .L101+16
	mov	r7, r0
	ldr	r3, [r6, r3]
	ldr	r3, [r3]
	ldr	r2, [r3]
	cmp	r2, #0
	beq	.L54
	mov	r10, #0
.L16:
	ldr	r2, [r3, #4]!
	add	r10, r10, #1
	cmp	r2, #0
	bne	.L16
.L15:
	cmp	r7, #0
	beq	.L96
.L17:
	movs	r1, #10
	mov	r0, r5
	bl	sigismember(PLT)
	cmp	r0, #0
	beq	.L56
	ldr	fp, .L101+392
.LPIC5:
	add	fp, pc
.L18:
	mov	r0, r5
	movs	r1, #12
	bl	sigismember(PLT)
	cmp	r0, #0
	beq	.L57
	ldr	r3, .L101+396
.LPIC7:
	add	r3, pc
.L19:
	ldr	r0, .L101+400
	mov	r2, r10
	mov	r1, r7
	str	r3, [sp]
.LPIC20:
	add	r0, pc
	mov	r3, fp
	bl	printf(PLT)
	movs	r1, #0
	movs	r0, #10
	bl	signal(PLT)
	cmp	r0, #1
	beq	.L97
	ldr	r5, .L101+404
.LPIC10:
	add	r5, pc
.L20:
	bl	getpid(PLT)
	cmp	r0, #1
	ble	.L59
	ldr	r7, .L101+408
.LPIC11:
	add	r7, pc
.L21:
	movs	r1, #1
	movs	r0, #9
	bl	fcntl(PLT)
	cmp	r0, #0
	blt	.L98
	ldr	r3, .L101+412
.LPIC14:
	add	r3, pc
.L22:
	ldr	r0, .L101+416
	mov	r2, r7
	mov	r1, r5
.LPIC21:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L101+184
	ldr	r3, [r6, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	cmp	r9, #2
	beq	.L12
	ldr	r1, .L101+420
	ldr	r0, [r8, #8]
.LPIC22:
	add	r1, pc
	bl	strcmp(PLT)
	cbz	r0, .L99
.L24:
	ldr	r1, .L101+424
	ldr	r0, [r8, #8]
.LPIC23:
	add	r1, pc
	bl	strcmp(PLT)
	cbz	r0, .L100
	ldr	r1, .L101+428
	ldr	r0, [r8, #8]
.LPIC25:
	add	r1, pc
	bl	strcmp(PLT)
	cmp	r0, #0
	it	eq
	moveq	r4, #7
	b	.L12
.L56:
	ldr	fp, .L101+432
.LPIC6:
	add	fp, pc
	b	.L18
.L57:
	ldr	r3, .L101+436
.LPIC8:
	add	r3, pc
	b	.L19
.L98:
	ldr	r3, .L101+440
.LPIC13:
	add	r3, pc
	b	.L22
.L59:
	ldr	r7, .L101+444
.LPIC12:
	add	r7, pc
	b	.L21
.L97:
	ldr	r5, .L101+448
.LPIC9:
	add	r5, pc
	b	.L20
.L96:
	ldr	r7, .L101+452
.LPIC4:
	add	r7, pc
	b	.L17
.L54:
	mov	r10, r2
	b	.L15
.L99:
	movs	r0, #11
	bl	raise(PLT)
	b	.L24
.L100:
	ldr	r4, .L101+456
.LPIC24:
	add	r4, pc
.L27:
	movs	r2, #5
	mov	r1, r4
	movs	r0, #1
	bl	write(PLT)
	cmp	r0, #0
	bge	.L27
	movs	r4, #77
	b	.L12
.L95:
	movs	r1, #1
	ldr	r0, [r8, #4]
	bl	dup2(PLT)
	ldr	r0, [r8]
	bl	close(PLT)
	ldr	r0, [r8, #4]
	bl	close(PLT)
	mov	r1, r5
	mov	r0, r9
	bl	execv(PLT)
	movs	r0, #1
	bl	_exit(PLT)
.L94:
	ldr	r1, [sp, #20]
	mov	r0, r9
	bl	execv(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	mov	r2, r0
	ldr	r0, .L101+460
	mov	r1, r10
.LPIC225:
	add	r0, pc
.L71:
	bl	printf(PLT)
	movs	r0, #0
	bl	fflush(PLT)
	movs	r0, #9
	bl	_exit(PLT)
.L93:
	ldr	r1, [sp, #20]
	mov	r0, r9
	bl	execv(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	mov	r2, r0
	ldr	r0, .L101+464
	mov	r1, r10
.LPIC220:
	add	r0, pc
	b	.L71
.L92:
	ldr	r1, [sp, #20]
	mov	r0, r9
	bl	execv(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+468
	mov	r2, r0
	ldr	r0, .L101+472
.LPIC214:
	add	r1, pc
.LPIC215:
	add	r0, pc
	b	.L71
.L91:
	ldr	r2, .L101+476
	mov	r3, r7
	ldr	r1, .L101+480
	ldr	r0, .L101+484
.LPIC146:
	add	r2, pc
.LPIC147:
	add	r1, pc
.LPIC148:
	add	r0, pc
	bl	execlp(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+488
	mov	r2, r0
	ldr	r0, .L101+492
.LPIC149:
	add	r1, pc
.LPIC150:
	add	r0, pc
	b	.L71
.L90:
	ldr	r2, .L101+496
	mov	r3, r7
	ldr	r1, .L101+500
	ldr	r0, .L101+504
.LPIC140:
	add	r2, pc
.LPIC141:
	add	r1, pc
.LPIC142:
	add	r0, pc
	bl	execlp(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+508
	mov	r2, r0
	ldr	r0, .L101+512
.LPIC143:
	add	r1, pc
.LPIC144:
	add	r0, pc
	b	.L71
.L89:
	ldr	r0, .L101+516
	ldr	r1, [sp, #20]
.LPIC134:
	add	r0, pc
	bl	execvp(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+520
	mov	r2, r0
	ldr	r0, .L101+524
.LPIC135:
	add	r1, pc
.LPIC136:
	add	r0, pc
	b	.L71
.L88:
	ldr	r1, .L101+528
	mov	r2, r7
	ldr	r0, .L101+532
.LPIC129:
	add	r1, pc
.LPIC130:
	add	r0, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+536
	mov	r2, r0
	ldr	r0, .L101+540
.LPIC131:
	add	r1, pc
.LPIC132:
	add	r0, pc
	b	.L71
.L87:
	ldr	r1, .L101+544
	mov	r2, r7
	ldr	r0, .L101+548
.LPIC124:
	add	r1, pc
.LPIC125:
	add	r0, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+552
	mov	r2, r0
	ldr	r0, .L101+556
.LPIC126:
	add	r1, pc
.LPIC127:
	add	r0, pc
	b	.L71
.L86:
	ldr	r1, .L101+560
	mov	r2, r7
	ldr	r0, .L101+564
.LPIC119:
	add	r1, pc
.LPIC120:
	add	r0, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+568
	mov	r2, r0
	ldr	r0, .L101+572
.LPIC121:
	add	r1, pc
.LPIC122:
	add	r0, pc
	b	.L71
.L85:
	ldr	r1, .L101+576
	mov	r2, r7
	ldr	r0, .L101+580
.LPIC114:
	add	r1, pc
.LPIC115:
	add	r0, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+584
	mov	r2, r0
	ldr	r0, .L101+588
.LPIC116:
	add	r1, pc
.LPIC117:
	add	r0, pc
	b	.L71
.L84:
	ldr	r3, .L101+592
	ldr	r2, .L101+596
	ldr	r1, .L101+600
.LPIC107:
	add	r3, pc
	ldr	r0, .L101+604
.LPIC108:
	add	r2, pc
.LPIC109:
	add	r1, pc
	str	r7, [sp]
.LPIC110:
	add	r0, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+608
	mov	r2, r0
	ldr	r0, .L101+612
.LPIC111:
	add	r1, pc
.LPIC112:
	add	r0, pc
	b	.L71
.L83:
	ldr	r2, .L101+616
	mov	r3, r7
	ldr	r1, .L101+620
	ldr	r0, .L101+624
.LPIC101:
	add	r2, pc
.LPIC102:
	add	r1, pc
.LPIC103:
	add	r0, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+628
	mov	r2, r0
	ldr	r0, .L101+632
.LPIC104:
	add	r1, pc
.LPIC105:
	add	r0, pc
	b	.L71
.L82:
	ldr	r2, .L101+636
	movs	r3, #0
	ldr	r1, .L101+640
	ldr	r0, .L101+644
.LPIC95:
	add	r2, pc
.LPIC96:
	add	r1, pc
.LPIC97:
	add	r0, pc
	bl	execlp(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+648
	mov	r2, r0
	ldr	r0, .L101+652
.LPIC98:
	add	r1, pc
.LPIC99:
	add	r0, pc
	b	.L71
.L81:
	ldr	r2, .L101+656
	mov	r3, r0
	ldr	r1, .L101+660
	mov	r0, r8
.LPIC89:
	add	r2, pc
.LPIC90:
	add	r1, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+664
	mov	r2, r0
	ldr	r0, .L101+668
.LPIC92:
	add	r1, pc
.LPIC93:
	add	r0, pc
	b	.L71
.L80:
	ldr	r1, .L101+672
	mov	r2, r0
.LPIC84:
	add	r1, pc
	mov	r0, r1
	bl	execlp(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+676
	mov	r2, r0
	ldr	r0, .L101+680
.LPIC86:
	add	r1, pc
.LPIC87:
	add	r0, pc
	b	.L71
.L79:
	ldr	r1, .L101+684
	ldr	r3, .L101+688
	ldr	r2, .L101+692
.LPIC79:
	add	r1, pc
.LPIC77:
	add	r3, pc
	str	r0, [sp]
.LPIC78:
	add	r2, pc
	mov	r0, r1
	bl	execlp(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L101+696
	mov	r2, r0
	ldr	r0, .L101+700
.LPIC81:
	add	r1, pc
.LPIC82:
	add	r0, pc
	b	.L71
.L102:
	.align	2
.L101:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC19+4)
	.word	.LC1-(.LPIC15+4)
	.word	.LANCHOR0-(.LPIC26+4)
	.word	.LC32-(.LPIC27+4)
	.word	environ(GOT)
	.word	.LC33-(.LPIC28+4)
	.word	.LC34-(.LPIC29+4)
	.word	.LC35-(.LPIC30+4)
	.word	.LC37-(.LPIC33+4)
	.word	.LC15-(.LPIC31+4)
	.word	.LC36-(.LPIC32+4)
	.word	.LC38-(.LPIC34+4)
	.word	.LC39-(.LPIC35+4)
	.word	.LC40-(.LPIC36+4)
	.word	.LC41-(.LPIC37+4)
	.word	.LC42-(.LPIC38+4)
	.word	.LC43-(.LPIC39+4)
	.word	.LC44-(.LPIC40+4)
	.word	.LC45-(.LPIC41+4)
	.word	.LC47-(.LPIC45+4)
	.word	.LC49-(.LPIC49+4)
	.word	.LC50-(.LPIC53+4)
	.word	.LC54-(.LPIC62+4)
	.word	.LC55-(.LPIC69+4)
	.word	.LC60-(.LPIC76+4)
	.word	.LC63-(.LPIC83+4)
	.word	.LC65-(.LPIC88+4)
	.word	.LC68-(.LPIC94+4)
	.word	.LC69-(.LPIC100+4)
	.word	.LC70-(.LPIC106+4)
	.word	.LC72-(.LPIC113+4)
	.word	.LC73-(.LPIC118+4)
	.word	.LC74-(.LPIC123+4)
	.word	.LC75-(.LPIC128+4)
	.word	.LC77-(.LPIC133+4)
	.word	.LC78-(.LPIC137+4)
	.word	.LC35-(.LPIC139+4)
	.word	.LC79-(.LPIC138+4)
	.word	.LC80-(.LPIC145+4)
	.word	.LC82-(.LPIC151+4)
	.word	.LC84-(.LPIC155+4)
	.word	.LC34-(.LPIC152+4)
	.word	.LC83-(.LPIC154+4)
	.word	.LC85-(.LPIC156+4)
	.word	.LC86-(.LPIC158+4)
	.word	.LC87-(.LPIC160+4)
	.word	stdout(GOT)
	.word	.LC88-(.LPIC161+4)
	.word	.LC91-(.LPIC165+4)
	.word	.LC89-(.LPIC163+4)
	.word	.LC90-(.LPIC164+4)
	.word	.LC92-(.LPIC166+4)
	.word	.LC15-(.LPIC167+4)
	.word	.LC93-(.LPIC168+4)
	.word	.LC94-(.LPIC169+4)
	.word	.LC8-(.LPIC172+4)
	.word	.LC95-(.LPIC171+4)
	.word	.LC96-(.LPIC175+4)
	.word	.LC97-(.LPIC176+4)
	.word	.LC98-(.LPIC177+4)
	.word	.LC99-(.LPIC178+4)
	.word	.LC101-(.LPIC180+4)
	.word	.LC100-(.LPIC179+4)
	.word	.LC102-(.LPIC181+4)
	.word	.LC71-(.LPIC182+4)
	.word	.LC103-(.LPIC184+4)
	.word	.LC89-(.LPIC185+4)
	.word	.LC104-(.LPIC186+4)
	.word	.LC105-(.LPIC187+4)
	.word	.LC106-(.LPIC189+4)
	.word	.LANCHOR0-(.LPIC190+4)
	.word	.LC108-(.LPIC191+4)
	.word	.LC109-(.LPIC192+4)
	.word	.LC110-(.LPIC193+4)
	.word	.LC111-(.LPIC194+4)
	.word	.LC113-(.LPIC198+4)
	.word	.LC114-(.LPIC200+4)
	.word	.LC115-(.LPIC202+4)
	.word	.LC46-(.LPIC209+4)
	.word	.LC116-(.LPIC203+4)
	.word	.LC117-(.LPIC204+4)
	.word	.LC41-(.LPIC205+4)
	.word	.LC118-(.LPIC206+4)
	.word	.LC37-(.LPIC207+4)
	.word	.LC119-(.LPIC208+4)
	.word	.LC120-(.LPIC210+4)
	.word	.LC121-(.LPIC212+4)
	.word	.LC47-(.LPIC216+4)
	.word	.LC122-(.LPIC222+4)
	.word	.LC124-(.LPIC229+4)
	.word	.LC125-(.LPIC230+4)
	.word	.LC127-(.LPIC235+4)
	.word	.LC126-(.LPIC231+4)
	.word	.LC4-(.LPIC233+4)
	.word	.LC5-(.LPIC232+4)
	.word	.LC25-(.LPIC17+4)
	.word	.LC24-(.LPIC16+4)
	.word	.LC26-(.LPIC18+4)
	.word	.LC17-(.LPIC5+4)
	.word	.LC17-(.LPIC7+4)
	.word	.LC27-(.LPIC20+4)
	.word	.LC20-(.LPIC10+4)
	.word	.LC21-(.LPIC11+4)
	.word	.LC18-(.LPIC14+4)
	.word	.LC28-(.LPIC21+4)
	.word	.LC29-(.LPIC22+4)
	.word	.LC11-(.LPIC23+4)
	.word	.LC2-(.LPIC25+4)
	.word	.LC18-(.LPIC6+4)
	.word	.LC18-(.LPIC8+4)
	.word	.LC23-(.LPIC13+4)
	.word	.LC22-(.LPIC12+4)
	.word	.LC19-(.LPIC9+4)
	.word	.LC16-(.LPIC4+4)
	.word	.LC30-(.LPIC24+4)
	.word	.LC48-(.LPIC225+4)
	.word	.LC48-(.LPIC220+4)
	.word	.LC47-(.LPIC214+4)
	.word	.LC48-(.LPIC215+4)
	.word	.LC66-(.LPIC146+4)
	.word	.LC67-(.LPIC147+4)
	.word	.LC81-(.LPIC148+4)
	.word	.LC82-(.LPIC149+4)
	.word	.LC48-(.LPIC150+4)
	.word	.LC66-(.LPIC140+4)
	.word	.LC67-(.LPIC141+4)
	.word	.LC9-(.LPIC142+4)
	.word	.LC80-(.LPIC143+4)
	.word	.LC48-(.LPIC144+4)
	.word	.LC53-(.LPIC134+4)
	.word	.LC78-(.LPIC135+4)
	.word	.LC48-(.LPIC136+4)
	.word	.LC67-(.LPIC129+4)
	.word	.LC76-(.LPIC130+4)
	.word	.LC77-(.LPIC131+4)
	.word	.LC48-(.LPIC132+4)
	.word	.LC67-(.LPIC124+4)
	.word	.LC15-(.LPIC125+4)
	.word	.LC75-(.LPIC126+4)
	.word	.LC48-(.LPIC127+4)
	.word	.LC67-(.LPIC119+4)
	.word	.LC41-(.LPIC120+4)
	.word	.LC74-(.LPIC121+4)
	.word	.LC48-(.LPIC122+4)
	.word	.LC67-(.LPIC114+4)
	.word	.LC43-(.LPIC115+4)
	.word	.LC73-(.LPIC116+4)
	.word	.LC48-(.LPIC117+4)
	.word	.LC71-(.LPIC107+4)
	.word	.LC66-(.LPIC108+4)
	.word	.LC67-(.LPIC109+4)
	.word	.LC45-(.LPIC110+4)
	.word	.LC72-(.LPIC111+4)
	.word	.LC48-(.LPIC112+4)
	.word	.LC66-(.LPIC101+4)
	.word	.LC67-(.LPIC102+4)
	.word	.LC39-(.LPIC103+4)
	.word	.LC70-(.LPIC104+4)
	.word	.LC48-(.LPIC105+4)
	.word	.LC66-(.LPIC95+4)
	.word	.LC67-(.LPIC96+4)
	.word	.LC37-(.LPIC97+4)
	.word	.LC69-(.LPIC98+4)
	.word	.LC48-(.LPIC99+4)
	.word	.LC66-(.LPIC89+4)
	.word	.LC67-(.LPIC90+4)
	.word	.LC68-(.LPIC92+4)
	.word	.LC48-(.LPIC93+4)
	.word	.LC64-(.LPIC84+4)
	.word	.LC65-(.LPIC86+4)
	.word	.LC48-(.LPIC87+4)
	.word	.LC58-(.LPIC79+4)
	.word	.LC61-(.LPIC77+4)
	.word	.LC62-(.LPIC78+4)
	.word	.LC63-(.LPIC81+4)
	.word	.LC48-(.LPIC82+4)
.L78:
	ldr	r3, .L103
	ldr	r2, .L103+4
	ldr	r1, .L103+8
.LPIC70:
	add	r3, pc
	ldr	r0, .L103+12
.LPIC71:
	add	r2, pc
.LPIC72:
	add	r1, pc
	str	r7, [sp]
.LPIC73:
	add	r0, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L103+16
	mov	r2, r0
	ldr	r0, .L103+20
.LPIC74:
	add	r1, pc
.LPIC75:
	add	r0, pc
	b	.L71
.L77:
	ldr	r0, [sp, #32]
	strd	r7, r0, [sp]
	ldr	r3, .L103+24
	ldr	r2, .L103+28
	ldr	r1, .L103+32
.LPIC63:
	add	r3, pc
	ldr	r0, .L103+36
.LPIC64:
	add	r2, pc
.LPIC65:
	add	r1, pc
.LPIC66:
	add	r0, pc
	bl	execle(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L103+40
	mov	r2, r0
	ldr	r0, .L103+44
.LPIC67:
	add	r1, pc
.LPIC68:
	add	r0, pc
	b	.L71
.L76:
	ldr	r0, .L103+48
	ldr	r1, .L103+52
.LPIC58:
	add	r0, pc
	ldr	r3, .L103+56
.LPIC59:
	add	r1, pc
	strd	r0, r7, [sp, #4]
	str	r1, [sp]
.LPIC54:
	add	r3, pc
	ldr	r2, .L103+60
	ldr	r1, .L103+64
	ldr	r0, .L103+68
.LPIC55:
	add	r2, pc
.LPIC56:
	add	r1, pc
.LPIC57:
	add	r0, pc
	bl	execl(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L103+72
	mov	r2, r0
	ldr	r0, .L103+76
.LPIC60:
	add	r1, pc
.LPIC61:
	add	r0, pc
	b	.L71
.L75:
	ldr	r0, .L103+80
	mov	r2, r7
	ldr	r1, [sp, #20]
.LPIC50:
	add	r0, pc
	bl	execve(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L103+84
	mov	r2, r0
	ldr	r0, .L103+88
.LPIC51:
	add	r1, pc
.LPIC52:
	add	r0, pc
	b	.L71
.L74:
	ldr	r0, .L103+92
	ldr	r2, [sp, #32]
	ldr	r1, [sp, #20]
.LPIC46:
	add	r0, pc
	bl	execve(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L103+96
	mov	r2, r0
	ldr	r0, .L103+100
.LPIC47:
	add	r1, pc
.LPIC48:
	add	r0, pc
	b	.L71
.L73:
	ldr	r0, .L103+104
	ldr	r1, [sp, #20]
.LPIC42:
	add	r0, pc
	bl	execv(PLT)
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L103+108
	mov	r2, r0
	ldr	r0, .L103+112
.LPIC43:
	add	r1, pc
.LPIC44:
	add	r0, pc
	b	.L71
.L104:
	.align	2
.L103:
	.word	.LC56-(.LPIC70+4)
	.word	.LC57-(.LPIC71+4)
	.word	.LC58-(.LPIC72+4)
	.word	.LC59-(.LPIC73+4)
	.word	.LC60-(.LPIC74+4)
	.word	.LC48-(.LPIC75+4)
	.word	.LC29-(.LPIC63+4)
	.word	.LC1-(.LPIC64+4)
	.word	.LC0-(.LPIC65+4)
	.word	.LC46-(.LPIC66+4)
	.word	.LC55-(.LPIC67+4)
	.word	.LC48-(.LPIC68+4)
	.word	.LC52-(.LPIC58+4)
	.word	.LC53-(.LPIC59+4)
	.word	.LC51-(.LPIC54+4)
	.word	.LC1-(.LPIC55+4)
	.word	.LC0-(.LPIC56+4)
	.word	.LC46-(.LPIC57+4)
	.word	.LC54-(.LPIC60+4)
	.word	.LC48-(.LPIC61+4)
	.word	.LC46-(.LPIC50+4)
	.word	.LC50-(.LPIC51+4)
	.word	.LC48-(.LPIC52+4)
	.word	.LC46-(.LPIC46+4)
	.word	.LC49-(.LPIC47+4)
	.word	.LC48-(.LPIC48+4)
	.word	.LC46-(.LPIC42+4)
	.word	.LC47-(.LPIC43+4)
	.word	.LC48-(.LPIC44+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"echo to a file; echo and err >&2; exit 6\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
.LC31:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	0
.LC107:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	0
.LC112:
	.word	.LC8
	.word	.LC9
	.word	0
.LC123:
	.word	.LC0
	.word	.LC1
	.word	.LC11
	.word	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
