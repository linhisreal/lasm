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
.LC0:
	.ascii	"w\000"
	.align	2
.LC1:
	.ascii	"a script\012\000"
	.align	2
.LC2:
	.ascii	"pclose %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	write_file, %function
write_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldr	r1, .L4
	mov	r5, r0
.LPIC0:
	add	r1, pc
	bl	fopen(PLT)
	mov	r4, r0
	ldr	r0, .L4+4
	mov	r1, r4
.LPIC1:
	add	r0, pc
	bl	fputs(PLT)
	mov	r0, r4
	bl	pclose(PLT)
	mov	r1, r0
	ldr	r0, .L4+8
.LPIC2:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	chmod(PLT)
.L5:
	.align	2
.L4:
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.word	.LC2-(.LPIC2+4)
	.size	write_file, .-write_file
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"x\000"
	.align	2
.LC4:
	.ascii	"r\000"
	.align	2
.LC5:
	.ascii	"ls\000"
	.align	2
.LC6:
	.ascii	"popen(\"ls\", \"r\") != 0\000"
	.align	2
.LC7:
	.ascii	"%s = %d, errno %d\012\000"
	.align	2
.LC8:
	.ascii	"popen(\"ls\", \"w\") != 0\000"
	.align	2
.LC9:
	.ascii	"re\000"
	.align	2
.LC10:
	.ascii	"popen(\"ls\", \"re\") != 0\000"
	.align	2
.LC11:
	.ascii	"rw\000"
	.align	2
.LC12:
	.ascii	"popen(\"ls\", \"rw\") != 0\000"
	.align	2
.LC13:
	.ascii	"\000"
	.align	2
.LC14:
	.ascii	"popen(\"ls\", \"\") != 0\000"
	.align	2
.LC15:
	.ascii	"popen(\"ls\", \"x\") != 0\000"
	.align	2
.LC16:
	.ascii	"system(\"ls\")\000"
	.align	2
.LC17:
	.ascii	"system(0)\000"
	.align	2
.LC18:
	.ascii	"wait(&status)\000"
	.align	2
.LC19:
	.ascii	"waitpid(-1, &status, 1)\000"
	.align	2
.LC20:
	.ascii	"waitpid(1, 0, 0)\000"
	.align	2
.LC21:
	.ascii	"bin\000"
	.align	2
.LC22:
	.ascii	"bin/script\000"
	.align	2
.LC23:
	.ascii	"bin/text\000"
	.align	2
.LC24:
	.ascii	"/bin/x\000"
	.align	2
.LC25:
	.ascii	"execv(\"/bin/x\", words)\000"
	.align	2
.LC26:
	.ascii	"/bin/text\000"
	.align	2
.LC27:
	.ascii	"execv(\"/bin/text\", words)\000"
	.align	2
.LC28:
	.ascii	"/bin/script\000"
	.align	2
.LC29:
	.ascii	"execv(\"/bin/script\", words)\000"
	.align	2
.LC30:
	.ascii	"/bin\000"
	.align	2
.LC31:
	.ascii	"execv(\"/bin\", words)\000"
	.align	2
.LC32:
	.ascii	"/bin/text/x\000"
	.align	2
.LC33:
	.ascii	"execv(\"/bin/text/x\", words)\000"
	.align	2
.LC34:
	.ascii	"execl(\"/bin/x\", \"x\", (char *)0)\000"
	.align	2
.LC35:
	.ascii	"execle(\"/bin/script\", \"x\", (char *)0, environ)\000"
	.align	2
.LC36:
	.ascii	"execvp(\"x\", words)\000"
	.align	2
.LC37:
	.ascii	"text\000"
	.align	2
.LC38:
	.ascii	"execvp(\"text\", words)\000"
	.align	2
.LC39:
	.ascii	"execvp(\"\", words)\000"
	.align	2
.LC40:
	.ascii	"execvp(\"bin/text\", words)\000"
	.align	2
.LC41:
	.ascii	"execvp(\"bin/script\", words)\000"
	.align	2
.LC42:
	.ascii	"script\000"
	.align	2
.LC43:
	.ascii	"execvp(\"script\", words)\000"
	.align	2
.LC44:
	.ascii	"./x\000"
	.align	2
.LC45:
	.ascii	"execlp(\"./x\", \"x\", (char *)0)\000"
	.align	2
.LC46:
	.ascii	"posix_spawn(&id, \"/bin/x\", 0, 0, words, environ)\000"
	.align	2
.LC47:
	.ascii	"posix_spawn(&id, \"/bin/script\", 0, 0, words, envi"
	.ascii	"ron)\000"
	.align	2
.LC48:
	.ascii	"posix_spawnp(&id, \"x\", 0, 0, words, environ)\000"
	.align	2
.LC49:
	.ascii	"posix_spawnp(&id, \"script\", 0, 0, words, environ)"
	.ascii	"\000"
	.align	2
.LC50:
	.ascii	"/none::bin/\000"
	.align	2
.LC51:
	.ascii	"PATH\000"
	.align	2
.LC52:
	.ascii	"%d %d\012\000"
	.align	2
.LC53:
	.ascii	"fork()\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #5
	ldr	r7, .L8
	sub	sp, sp, #52
	ldr	r6, .L8+4
	movs	r4, #0
.LPIC3:
	add	r7, pc
	movs	r3, #7
.LPIC5:
	add	r6, pc
	strd	r2, r3, [sp, #32]
	strd	r7, r4, [sp, #40]
	bl	__errno_location(PLT)
	ldr	r1, .L8+8
	str	r4, [r0]
	mov	r0, r6
.LPIC4:
	add	r1, pc
	ldr	r9, .L8+12
	bl	popen(PLT)
	mov	r5, r0
	bl	__errno_location(PLT)
	subs	r2, r5, r4
	ldr	r5, .L8+16
	it	ne
	movne	r2, #1
	ldr	r1, .L8+20
.LPIC40:
	add	r9, pc
.LPIC7:
	add	r5, pc
	ldr	r3, [r0]
.LPIC6:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	ldr	fp, .L8+24
	bl	__errno_location(PLT)
	ldr	r1, .L8+28
	str	r4, [r0]
	mov	r0, r6
.LPIC8:
	add	r1, pc
.LPIC41:
	add	fp, pc
	bl	popen(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+32
	subs	r2, r8, r4
	ldr	r3, [r0]
	it	ne
	movne	r2, #1
.LPIC10:
	add	r1, pc
	mov	r0, r5
	ldr	r10, .L8+36
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
.LPIC61:
	add	r10, pc
	bl	__errno_location(PLT)
	ldr	r1, .L8+40
	str	r4, [r0]
	mov	r0, r6
.LPIC12:
	add	r1, pc
	bl	popen(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+44
	subs	r2, r8, r4
	ldr	r3, [r0]
	it	ne
	movne	r2, #1
.LPIC14:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	ldr	r1, .L8+48
	str	r4, [r0]
	mov	r0, r6
.LPIC16:
	add	r1, pc
	bl	popen(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+52
	subs	r2, r8, r4
	ldr	r3, [r0]
	it	ne
	movne	r2, #1
.LPIC18:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	ldr	r3, .L8+56
	str	r4, [r0]
	mov	r0, r6
.LPIC20:
	add	r3, pc
	str	r3, [sp, #12]
	mov	r1, r3
	bl	popen(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+60
	subs	r2, r8, r4
	ldr	r3, [r0]
	it	ne
	movne	r2, #1
.LPIC22:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r1, r7
	str	r4, [r0]
	mov	r0, r6
	bl	popen(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+64
	subs	r2, r8, r4
	ldr	r3, [r0]
	it	ne
	movne	r2, #1
.LPIC26:
	add	r1, pc
	mov	r0, r5
	add	r8, sp, #32
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r3, r0
	mov	r0, r6
	str	r4, [r3]
	bl	system(PLT)
	mov	r6, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+68
	ldr	r3, [r0]
	mov	r2, r6
.LPIC29:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	mov	r0, r4
	bl	system(PLT)
	mov	r6, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+72
	ldr	r3, [r0]
	mov	r2, r6
.LPIC31:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	mov	r0, r8
	bl	wait(PLT)
	mov	r6, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+76
	ldr	r3, [r0]
	mov	r2, r6
.LPIC33:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r1, r8
	movs	r2, #1
	str	r4, [r0]
	mov	r0, #-1
	ldr	r8, .L8+80
	bl	waitpid(PLT)
	mov	r6, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+84
	ldr	r3, [r0]
	mov	r2, r6
.LPIC35:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
.LPIC42:
	add	r8, pc
	bl	__errno_location(PLT)
	mov	r2, r4
	mov	r1, r4
	str	r4, [r0]
	movs	r0, #1
	bl	waitpid(PLT)
	mov	r6, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+88
	ldr	r3, [r0]
	mov	r2, r6
.LPIC37:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	ldr	r0, .L8+92
	movw	r1, #493
	add	r6, sp, #40
.LPIC39:
	add	r0, pc
	bl	mkdir(PLT)
	mov	r0, r9
	movw	r1, #493
	bl	write_file(PLT)
	mov	r1, #420
	mov	r0, fp
	bl	write_file(PLT)
	bl	__errno_location(PLT)
	mov	r1, r6
	str	r4, [r0]
	mov	r0, r8
	bl	execv(PLT)
	str	r0, [sp, #16]
	bl	__errno_location(PLT)
	ldr	r1, .L8+96
	ldr	r2, [sp, #16]
	ldr	r3, [r0]
.LPIC43:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	ldr	r0, .L8+100
	mov	r1, r6
.LPIC45:
	add	r0, pc
	bl	execv(PLT)
	str	r0, [sp, #16]
	bl	__errno_location(PLT)
	ldr	r1, .L8+104
	ldr	r2, [sp, #16]
	ldr	r3, [r0]
.LPIC46:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	ldr	r3, .L8+108
	mov	r1, r6
	str	r4, [r0]
.LPIC48:
	add	r3, pc
	str	r3, [sp, #16]
	mov	r0, r3
	bl	execv(PLT)
	str	r0, [sp, #20]
	bl	__errno_location(PLT)
	ldr	r1, .L8+112
	ldr	r2, [sp, #20]
	ldr	r3, [r0]
.LPIC49:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	ldr	r0, .L8+116
	mov	r1, r6
.LPIC51:
	add	r0, pc
	bl	execv(PLT)
	str	r0, [sp, #20]
	bl	__errno_location(PLT)
	ldr	r1, .L8+120
	ldr	r2, [sp, #20]
	ldr	r3, [r0]
.LPIC52:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	ldr	r0, .L8+124
	mov	r1, r6
.LPIC54:
	add	r0, pc
	bl	execv(PLT)
	str	r0, [sp, #20]
	bl	__errno_location(PLT)
	ldr	r1, .L8+128
	ldr	r3, [r0]
	mov	r0, r5
	ldr	r2, [sp, #20]
.LPIC55:
	add	r1, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r2, r4
	mov	r1, r7
	str	r4, [r0]
	mov	r0, r8
	bl	execl(PLT)
	str	r0, [sp, #20]
	bl	__errno_location(PLT)
	ldr	r1, .L8+132
	ldr	r2, [sp, #20]
	ldr	r3, [r0]
.LPIC59:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	ldr	r3, .L8+136
	str	r4, [r0]
	mov	r2, r4
	mov	r1, r7
	ldr	r0, [sp, #16]
	ldr	r10, [r10, r3]
	ldr	r3, [r10]
	bl	execle(PLT)
	str	r0, [sp, #20]
	bl	__errno_location(PLT)
	ldr	r1, .L8+140
	ldr	r2, [sp, #20]
	ldr	r3, [r0]
.LPIC64:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r1, r6
	str	r4, [r0]
	mov	r0, r7
	bl	execvp(PLT)
	str	r0, [sp, #20]
	bl	__errno_location(PLT)
	ldr	r1, .L8+144
	ldr	r2, [sp, #20]
	ldr	r3, [r0]
.LPIC67:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	ldr	r3, .L8+148
	mov	r1, r6
	str	r4, [r0]
.LPIC69:
	add	r3, pc
	str	r3, [sp, #20]
	mov	r0, r3
	bl	execvp(PLT)
	str	r0, [sp, #24]
	bl	__errno_location(PLT)
	ldr	r1, .L8+152
	ldr	r2, [sp, #24]
	ldr	r3, [r0]
.LPIC70:
	add	r1, pc
	mov	r0, r5
	str	r1, [sp, #24]
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r1, r6
	str	r4, [r0]
	ldr	r0, [sp, #12]
	bl	execvp(PLT)
	str	r0, [sp, #28]
	bl	__errno_location(PLT)
	ldr	r1, .L8+156
	ldr	r2, [sp, #28]
	ldr	r3, [r0]
.LPIC73:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r3, r0
	mov	r1, r6
	mov	r0, fp
	str	r4, [r3]
	bl	execvp(PLT)
	mov	fp, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+160
	mov	r2, fp
	ldr	r3, [r0]
.LPIC76:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r3, r0
	mov	r1, r6
	mov	r0, r9
	str	r4, [r3]
	bl	execvp(PLT)
	mov	r9, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+164
	mov	r2, r9
	ldr	r9, .L8+168
	ldr	r3, [r0]
.LPIC79:
	add	r1, pc
	mov	r0, r5
.LPIC81:
	add	r9, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r1, r6
	str	r4, [r0]
	mov	r0, r9
	bl	execvp(PLT)
	mov	fp, r0
	bl	__errno_location(PLT)
	mov	r2, fp
	ldr	fp, .L8+172
	ldr	r3, [r0]
	mov	r0, r5
.LPIC82:
	add	fp, pc
	mov	r1, fp
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	ldr	r0, .L8+176
	mov	r2, r4
	mov	r1, r7
.LPIC85:
	add	r0, pc
	bl	execlp(PLT)
	str	r0, [sp, #28]
	bl	__errno_location(PLT)
	ldr	r1, .L8+180
	ldr	r2, [sp, #28]
	ldr	r3, [r0]
.LPIC86:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	str	r6, [sp]
	mov	r1, r8
	add	r8, sp, #36
	mov	r2, r4
	ldr	r3, [r10]
	mov	r0, r8
	str	r3, [sp, #4]
	mov	r3, r4
	bl	posix_spawn(PLT)
	str	r0, [sp, #28]
	bl	__errno_location(PLT)
	ldr	r1, .L8+184
	ldr	r2, [sp, #28]
	ldr	r3, [r0]
.LPIC89:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	str	r6, [sp]
	mov	r2, r4
	ldr	r1, [sp, #16]
	mov	r0, r8
	ldr	r3, [r10]
	str	r3, [sp, #4]
	mov	r3, r4
	bl	posix_spawn(PLT)
	str	r0, [sp, #16]
	bl	__errno_location(PLT)
	ldr	r1, .L8+188
	ldr	r2, [sp, #16]
	ldr	r3, [r0]
.LPIC92:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	str	r6, [sp]
	mov	r1, r7
	mov	r2, r4
	mov	r0, r8
	ldr	r3, [r10]
	str	r3, [sp, #4]
	mov	r3, r4
	bl	posix_spawnp(PLT)
	mov	r7, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+192
	ldr	r3, [r0]
	mov	r2, r7
.LPIC95:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	ldr	r3, [r10]
	mov	r2, r4
	str	r4, [r0]
	mov	r1, r9
	str	r3, [sp, #4]
	str	r6, [sp]
	mov	r3, r4
	mov	r0, r8
	bl	posix_spawnp(PLT)
	mov	r7, r0
	bl	__errno_location(PLT)
	ldr	r1, .L8+196
	ldr	r3, [r0]
	mov	r2, r7
.LPIC98:
	add	r1, pc
	mov	r0, r5
	bl	printf(PLT)
	ldr	r7, .L8+200
	mov	r0, r4
	bl	fflush(PLT)
	ldr	r1, .L8+204
.LPIC101:
	add	r7, pc
	movs	r2, #1
.LPIC100:
	add	r1, pc
	mov	r0, r7
	bl	setenv(PLT)
	bl	__errno_location(PLT)
	mov	r1, r6
	str	r4, [r0]
	ldr	r0, [sp, #20]
	bl	execvp(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	ldr	r10, [sp, #24]
	mov	r2, r8
	ldr	r3, [r0]
	mov	r1, r10
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	bl	__errno_location(PLT)
	mov	r3, r0
	mov	r1, r6
	mov	r0, r9
	str	r4, [r3]
	bl	execvp(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	mov	r2, r8
	ldr	r3, [r0]
	mov	r1, fp
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	movs	r2, #1
	ldr	r1, [sp, #12]
	mov	r0, r7
	bl	setenv(PLT)
	bl	__errno_location(PLT)
	mov	r1, r6
	str	r4, [r0]
	ldr	r0, [sp, #20]
	bl	execvp(PLT)
	mov	r6, r0
	bl	__errno_location(PLT)
	mov	r2, r6
	ldr	r3, [r0]
	mov	r1, r10
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	ldr	r0, .L8+208
	ldrd	r1, r2, [sp, #32]
.LPIC113:
	add	r0, pc
	bl	printf(PLT)
	bl	__errno_location(PLT)
	str	r4, [r0]
	bl	fork(PLT)
	mov	r6, r0
	bl	__errno_location(PLT)
	mov	r3, r0
	ldr	r1, .L8+212
	mov	r2, r6
	mov	r0, r5
	ldr	r3, [r3]
.LPIC114:
	add	r1, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L9:
	.align	2
.L8:
	.word	.LC3-(.LPIC3+4)
	.word	.LC5-(.LPIC5+4)
	.word	.LC4-(.LPIC4+4)
	.word	.LC22-(.LPIC40+4)
	.word	.LC7-(.LPIC7+4)
	.word	.LC6-(.LPIC6+4)
	.word	.LC23-(.LPIC41+4)
	.word	.LC0-(.LPIC8+4)
	.word	.LC8-(.LPIC10+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC61+4)
	.word	.LC9-(.LPIC12+4)
	.word	.LC10-(.LPIC14+4)
	.word	.LC11-(.LPIC16+4)
	.word	.LC12-(.LPIC18+4)
	.word	.LC13-(.LPIC20+4)
	.word	.LC14-(.LPIC22+4)
	.word	.LC15-(.LPIC26+4)
	.word	.LC16-(.LPIC29+4)
	.word	.LC17-(.LPIC31+4)
	.word	.LC18-(.LPIC33+4)
	.word	.LC24-(.LPIC42+4)
	.word	.LC19-(.LPIC35+4)
	.word	.LC20-(.LPIC37+4)
	.word	.LC21-(.LPIC39+4)
	.word	.LC25-(.LPIC43+4)
	.word	.LC26-(.LPIC45+4)
	.word	.LC27-(.LPIC46+4)
	.word	.LC28-(.LPIC48+4)
	.word	.LC29-(.LPIC49+4)
	.word	.LC30-(.LPIC51+4)
	.word	.LC31-(.LPIC52+4)
	.word	.LC32-(.LPIC54+4)
	.word	.LC33-(.LPIC55+4)
	.word	.LC34-(.LPIC59+4)
	.word	environ(GOT)
	.word	.LC35-(.LPIC64+4)
	.word	.LC36-(.LPIC67+4)
	.word	.LC37-(.LPIC69+4)
	.word	.LC38-(.LPIC70+4)
	.word	.LC39-(.LPIC73+4)
	.word	.LC40-(.LPIC76+4)
	.word	.LC41-(.LPIC79+4)
	.word	.LC42-(.LPIC81+4)
	.word	.LC43-(.LPIC82+4)
	.word	.LC44-(.LPIC85+4)
	.word	.LC45-(.LPIC86+4)
	.word	.LC46-(.LPIC89+4)
	.word	.LC47-(.LPIC92+4)
	.word	.LC48-(.LPIC95+4)
	.word	.LC49-(.LPIC98+4)
	.word	.LC51-(.LPIC101+4)
	.word	.LC50-(.LPIC100+4)
	.word	.LC52-(.LPIC113+4)
	.word	.LC53-(.LPIC114+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
