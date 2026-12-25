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
	.file	"folders.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	plain, %function
plain:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #19]	@ zero_extendqisi2
	subs	r0, r0, #46
	it	ne
	movne	r0, #1
	bx	lr
	.size	plain, .-plain
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	late, %function
late:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #11]	@ zero_extendqisi2
	cmp	r0, #97
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	bx	lr
	.size	late, .-late
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"w\000"
	.align	2
.LC1:
	.ascii	"%s\000"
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
	push	{r4, lr}
	mov	r4, r1
	ldr	r1, .L6
.LPIC0:
	add	r1, pc
	bl	fopen(PLT)
	ldr	r1, .L6+4
	mov	r2, r4
	mov	r4, r0
.LPIC1:
	add	r1, pc
	bl	fprintf(PLT)
	mov	r0, r4
	pop	{r4, lr}
	b	fclose(PLT)
.L7:
	.align	2
.L6:
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.size	put, .-put
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"/\000"
	.align	2
.LC3:
	.ascii	"\000"
	.align	2
.LC4:
	.ascii	"%s has %d:\000"
	.align	2
.LC5:
	.ascii	" %s%s\000"
	.align	2
.LC6:
	.ascii	"\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	list, %function
list:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L15
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r1, .L15+4
.LPIC4:
	add	r3, pc
	sub	sp, sp, #20
	ldr	r2, .L15+8
.LPIC5:
	add	r2, pc
	ldr	r3, [r3, r1]
	add	r1, sp, #12
	str	r3, [sp, #4]
	bl	scandir64(PLT)
	mov	r6, r0
	ldr	r0, .L15+12
	mov	r2, r6
	mov	r1, r4
.LPIC6:
	add	r0, pc
	bl	printf(PLT)
	cmp	r6, #0
	ble	.L9
	ldr	r9, .L15+16
	movs	r4, #0
	ldr	r8, .L15+20
	ldr	r7, .L15+24
.LPIC3:
	add	r9, pc
.LPIC2:
	add	r8, pc
.LPIC7:
	add	r7, pc
.L11:
	ldr	r3, [sp, #12]
	mov	r0, r7
	lsls	r5, r4, #2
	ldr	r3, [r3, r4, lsl #2]
	adds	r4, r4, #1
	add	r1, r3, #19
	ldrb	r3, [r3, #18]	@ zero_extendqisi2
	cmp	r3, #4
	ite	ne
	movne	r2, r9
	moveq	r2, r8
	bl	printf(PLT)
	ldr	r3, [sp, #12]
	ldr	r0, [r3, r5]
	bl	free(PLT)
	cmp	r6, r4
	bne	.L11
.L9:
	ldr	r0, .L15+28
.LPIC8:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, [sp, #12]
	bl	free(PLT)
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L16:
	.align	2
.L15:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC4+4)
	.word	alphasort64(GOT)
	.word	plain-(.LPIC5+4)
	.word	.LC4-(.LPIC6+4)
	.word	.LC3-(.LPIC3+4)
	.word	.LC2-(.LPIC2+4)
	.word	.LC5-(.LPIC7+4)
	.word	.LC6-(.LPIC8+4)
	.size	list, .-list
	.section	.rodata.str1.4
	.align	2
.LC7:
	.ascii	" \000"
	.align	2
.LC8:
	.ascii	"%s %ld\000"
	.align	2
.LC9:
	.ascii	"%s%s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	said, %function
said:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	ldr	r0, .L22
	mov	r2, r4
.LPIC12:
	add	r0, pc
	bl	printf(PLT)
	cmp	r4, #0
	blt	.L21
	ldr	r1, .L22+4
.LPIC10:
	add	r1, pc
	mov	r2, r1
.L18:
	ldr	r0, .L22+8
	pop	{r4, lr}
.LPIC13:
	add	r0, pc
	b	printf(PLT)
.L21:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L22+12
	mov	r2, r0
.LPIC9:
	add	r1, pc
	b	.L18
.L23:
	.align	2
.L22:
	.word	.LC8-(.LPIC12+4)
	.word	.LC3-(.LPIC10+4)
	.word	.LC9-(.LPIC13+4)
	.word	.LC7-(.LPIC9+4)
	.size	said, .-said
	.section	.rodata.str1.4
	.align	2
.LC10:
	.ascii	"%s %o %d %ld\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	show, %function
show:
	@ args = 0, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #100
	add	r1, sp, #8
	bl	stat(PLT)
	subs	r1, r0, #0
	blt	.L30
	ldrd	r2, r3, [sp, #24]
	mov	r1, r4
	ldr	r0, .L31
	ands	r5, r2, #32768
.LPIC14:
	add	r0, pc
	it	ne
	ldrne	r5, [sp, #52]
	str	r5, [sp]
	bl	printf(PLT)
.L24:
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, pc}
.L30:
	mov	r0, r4
	bl	said(PLT)
	b	.L24
.L32:
	.align	2
.L31:
	.word	.LC10-(.LPIC14+4)
	.size	show, .-show
	.section	.rodata.str1.4
	.align	2
.LC11:
	.ascii	"a\000"
	.align	2
.LC12:
	.ascii	"mkdir\000"
	.align	2
.LC13:
	.ascii	"again\000"
	.align	2
.LC14:
	.ascii	"x/y\000"
	.align	2
.LC15:
	.ascii	"no parent\000"
	.align	2
.LC16:
	.ascii	"a/b\000"
	.align	2
.LC17:
	.ascii	"inside\000"
	.align	2
.LC18:
	.ascii	"1\000"
	.align	2
.LC19:
	.ascii	"a/one\000"
	.align	2
.LC20:
	.ascii	"22\000"
	.align	2
.LC21:
	.ascii	"a/two\000"
	.align	2
.LC22:
	.ascii	"a/one/c\000"
	.align	2
.LC23:
	.ascii	"in a file\000"
	.align	2
.LC24:
	.ascii	"%s has %d late:\000"
	.align	2
.LC25:
	.ascii	"a/./b/../one\000"
	.align	2
.LC26:
	.ascii	"a/three\000"
	.align	2
.LC27:
	.ascii	"a/one/\000"
	.align	2
.LC28:
	.ascii	"not empty\000"
	.align	2
.LC29:
	.ascii	"a file\000"
	.align	2
.LC30:
	.ascii	"a folder\000"
	.align	2
.LC31:
	.ascii	"a/.\000"
	.align	2
.LC32:
	.ascii	"dot\000"
	.align	2
.LC33:
	.ascii	"read a folder\000"
	.align	2
.LC34:
	.ascii	"write to one\000"
	.align	2
.LC35:
	.ascii	"one\000"
	.align	2
.LC36:
	.ascii	"openat\000"
	.align	2
.LC37:
	.ascii	"c\000"
	.align	2
.LC38:
	.ascii	"mkdirat\000"
	.align	2
.LC39:
	.ascii	"unlinkat\000"
	.align	2
.LC40:
	.ascii	"at a file\000"
	.align	2
.LC41:
	.ascii	"no such\000"
	.align	2
.LC42:
	.ascii	"entries\000"
	.align	2
.LC43:
	.ascii	"closedir\000"
	.align	2
.LC44:
	.ascii	"opendir\000"
	.align	2
.LC45:
	.ascii	"chdir\000"
	.align	2
.LC46:
	.ascii	"/a/b\000"
	.align	2
.LC47:
	.ascii	"%s\012\000"
	.align	2
.LC48:
	.ascii	"short\000"
	.align	2
.LC49:
	.ascii	"333\000"
	.align	2
.LC50:
	.ascii	"three\000"
	.align	2
.LC51:
	.ascii	"../b/three\000"
	.align	2
.LC52:
	.ascii	"../..\000"
	.align	2
.LC53:
	.ascii	"up\000"
	.align	2
.LC54:
	.ascii	"nowhere\000"
	.align	2
.LC55:
	.ascii	"a/b/a\000"
	.align	2
.LC56:
	.ascii	"into itself\000"
	.align	2
.LC57:
	.ascii	"file to folder\000"
	.align	2
.LC58:
	.ascii	"folder to file\000"
	.align	2
.LC59:
	.ascii	"moved\000"
	.align	2
.LC60:
	.ascii	"move\000"
	.align	2
.LC61:
	.ascii	"moved/three\000"
	.align	2
.LC62:
	.ascii	"remove\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	folders, %function
folders:
	@ args = 0, pretend = 0, frame = 272
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	movw	r1, #511
	ldr	r4, .L44
	sub	sp, sp, #272
	ldr	r5, .L44+4
.LPIC17:
	add	r4, pc
	add	r7, sp, #16
	mov	r0, r4
.LPIC32:
	add	r5, pc
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+8
.LPIC18:
	add	r0, pc
	bl	said(PLT)
	movw	r1, #511
	mov	r0, r4
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+12
.LPIC20:
	add	r0, pc
	bl	said(PLT)
	ldr	r0, .L44+16
	movw	r1, #511
.LPIC21:
	add	r0, pc
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+20
.LPIC22:
	add	r0, pc
	bl	said(PLT)
	ldr	r0, .L44+24
	mov	r1, #488
.LPIC23:
	add	r0, pc
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+28
.LPIC24:
	add	r0, pc
	bl	said(PLT)
	ldr	r1, .L44+32
	ldr	r0, .L44+36
.LPIC25:
	add	r1, pc
.LPIC26:
	add	r0, pc
	bl	put(PLT)
	ldr	r1, .L44+40
	ldr	r0, .L44+44
.LPIC27:
	add	r1, pc
.LPIC28:
	add	r0, pc
	bl	put(PLT)
	ldr	r0, .L44+48
	movw	r1, #511
.LPIC29:
	add	r0, pc
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+52
.LPIC30:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r4
	bl	list(PLT)
	ldr	r3, .L44+56
	ldr	r2, .L44+60
	mov	r1, r7
	mov	r0, r4
.LPIC33:
	add	r2, pc
	ldr	r3, [r5, r3]
	str	r3, [sp, #4]
	bl	scandir(PLT)
	mov	r6, r0
	ldr	r0, .L44+64
	mov	r2, r6
	mov	r1, r4
.LPIC36:
	add	r0, pc
	bl	printf(PLT)
	cmp	r6, #0
	ble	.L34
	ldr	r10, .L44+68
	movs	r4, #0
	ldr	r9, .L44+72
	ldr	r8, .L44+76
.LPIC16:
	add	r10, pc
.LPIC15:
	add	r9, pc
.LPIC37:
	add	r8, pc
.L36:
	ldr	r3, [r7]
	mov	r0, r8
	lsls	r5, r4, #2
	ldr	r3, [r3, r4, lsl #2]
	adds	r4, r4, #1
	add	r1, r3, #11
	ldrb	r3, [r3, #10]	@ zero_extendqisi2
	cmp	r3, #4
	ite	ne
	movne	r2, r10
	moveq	r2, r9
	bl	printf(PLT)
	ldr	r3, [r7]
	ldr	r0, [r3, r5]
	bl	free(PLT)
	cmp	r6, r4
	bne	.L36
.L34:
	ldr	r0, .L44+80
	add	r9, sp, #15
	ldr	r5, .L44+84
	ldr	r4, .L44+88
.LPIC38:
	add	r0, pc
.LPIC39:
	add	r5, pc
	bl	printf(PLT)
	ldr	r0, [r7]
.LPIC40:
	add	r4, pc
	bl	free(PLT)
	mov	r0, r5
	bl	show(PLT)
	mov	r0, r4
	bl	show(PLT)
	ldr	r0, .L44+92
	ldr	r6, .L44+96
.LPIC41:
	add	r0, pc
	bl	show(PLT)
	ldr	r0, .L44+100
.LPIC57:
	add	r6, pc
.LPIC42:
	add	r0, pc
	bl	show(PLT)
	ldr	r0, .L44+104
.LPIC43:
	add	r0, pc
	bl	show(PLT)
	ldr	r0, .L44+108
.LPIC44:
	add	r0, pc
	bl	show(PLT)
	mov	r0, r5
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+112
.LPIC46:
	add	r0, pc
	bl	said(PLT)
	ldr	r0, .L44+116
.LPIC47:
	add	r0, pc
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+120
.LPIC48:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r4
	bl	unlink(PLT)
	mov	r1, r0
	ldr	r0, .L44+124
	lsrs	r1, r1, #31
.LPIC50:
	add	r0, pc
	bl	said(PLT)
	ldr	r0, .L44+128
.LPIC51:
	add	r0, pc
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+132
.LPIC52:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #0
	mov	r0, r5
	bl	open(PLT)
	movs	r2, #1
	mov	r1, r9
	mov	r4, r0
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L44+136
.LPIC54:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #1
	mov	r0, r5
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L44+140
.LPIC56:
	add	r0, pc
	bl	said(PLT)
	mov	r1, r6
	movs	r2, #0
	mov	r0, r4
	bl	openat(PLT)
	mov	r1, r9
	movs	r2, #1
	mov	r8, r0
	ldr	r9, .L44+144
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L44+148
.LPIC59:
	add	r9, pc
.LPIC58:
	add	r0, pc
	bl	said(PLT)
	movw	r2, #511
	mov	r1, r9
	mov	r0, r4
	bl	mkdirat(PLT)
	mov	r1, r0
	ldr	r0, .L44+152
.LPIC60:
	add	r0, pc
	bl	said(PLT)
	mov	r2, #512
	mov	r1, r9
	mov	r0, r4
	bl	unlinkat(PLT)
	mov	r1, r0
	ldr	r0, .L44+156
.LPIC62:
	add	r0, pc
	bl	said(PLT)
	movs	r2, #0
	mov	r1, r6
	mov	r0, r8
	bl	openat(PLT)
	mov	r1, r0
	ldr	r0, .L44+160
.LPIC64:
	add	r0, pc
	bl	said(PLT)
	movs	r2, #0
	mov	r1, r6
	movs	r0, #99
	bl	openat(PLT)
	mov	r1, r0
	ldr	r0, .L44+164
.LPIC66:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r8
	bl	close(PLT)
	mov	r0, r4
	bl	close(PLT)
	mov	r0, r5
	bl	opendir(PLT)
	movs	r5, #0
	mov	r6, r0
	b	.L37
.L38:
	adds	r5, r5, #1
.L37:
	mov	r0, r6
	bl	readdir64(PLT)
	cmp	r0, #0
	bne	.L38
	mov	r0, r6
	bl	rewinddir(PLT)
	b	.L39
.L40:
	adds	r5, r5, #1
.L39:
	mov	r0, r6
	bl	readdir64(PLT)
	mov	r4, r0
	cmp	r0, #0
	bne	.L40
	ldr	r0, .L44+168
	mov	r1, r5
	ldr	r5, .L44+172
.LPIC68:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r6
	bl	closedir(PLT)
	mov	r1, r0
	ldr	r0, .L44+176
.LPIC70:
	add	r5, pc
.LPIC69:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r5
	bl	opendir(PLT)
	clz	r1, r0
	ldr	r0, .L44+180
	lsrs	r1, r1, #5
.LPIC71:
	add	r0, pc
	rsbs	r1, r1, #0
	bl	said(PLT)
	mov	r1, r4
	mov	r0, r4
	ldr	r4, .L44+184
	bl	getcwd(PLT)
	mov	r6, r0
.LPIC72:
	add	r4, pc
	mov	r0, r4
	bl	chdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+188
.LPIC73:
	add	r0, pc
	bl	said(PLT)
	mov	r1, #256
	mov	r0, r7
	bl	getcwd(PLT)
	ldr	r1, .L44+192
	mov	r0, r7
.LPIC74:
	add	r1, pc
	bl	strstr(PLT)
	mov	r1, r0
	ldr	r0, .L44+196
.LPIC75:
	add	r0, pc
	bl	printf(PLT)
	movs	r1, #3
	mov	r0, r7
	ldr	r7, .L44+200
	bl	getcwd(PLT)
	clz	r1, r0
	ldr	r0, .L44+204
.LPIC82:
	add	r7, pc
	lsrs	r1, r1, #5
.LPIC76:
	add	r0, pc
	rsbs	r1, r1, #0
	bl	said(PLT)
	ldr	r1, .L44+208
	ldr	r0, .L44+212
.LPIC77:
	add	r1, pc
.LPIC78:
	add	r0, pc
	bl	put(PLT)
	ldr	r0, .L44+216
.LPIC79:
	add	r0, pc
	bl	show(PLT)
	ldr	r0, .L44+220
.LPIC80:
	add	r0, pc
	bl	chdir(PLT)
	mov	r1, r0
	ldr	r0, .L44+224
.LPIC81:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r7
	bl	chdir(PLT)
	mov	r1, r0
	mov	r0, r7
	ldr	r7, .L44+228
	bl	said(PLT)
	mov	r0, r4
	bl	list(PLT)
	ldr	r1, .L44+232
.LPIC86:
	add	r7, pc
.LPIC85:
	add	r1, pc
	mov	r0, r7
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L44+236
.LPIC87:
	add	r0, pc
	bl	said(PLT)
	mov	r1, r4
	mov	r0, r5
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L44+240
.LPIC90:
	add	r0, pc
	bl	said(PLT)
	mov	r1, r5
	mov	r0, r4
	ldr	r5, .L44+244
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L44+248
.LPIC100:
	add	r5, pc
.LPIC93:
	add	r0, pc
	bl	said(PLT)
	ldr	r3, .L44+252
	mov	r0, r4
.LPIC94:
	add	r3, pc
	mov	r1, r3
	mov	r4, r3
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L44+256
.LPIC96:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r7
	bl	list(PLT)
	mov	r0, r4
	bl	list(PLT)
	ldr	r0, .L44+260
.LPIC99:
	add	r0, pc
	bl	remove(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	said(PLT)
	mov	r0, r4
	bl	remove(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	said(PLT)
	mov	r0, r6
	bl	free(PLT)
	add	sp, sp, #272
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L45:
	.align	2
.L44:
	.word	.LC11-(.LPIC17+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC32+4)
	.word	.LC12-(.LPIC18+4)
	.word	.LC13-(.LPIC20+4)
	.word	.LC14-(.LPIC21+4)
	.word	.LC15-(.LPIC22+4)
	.word	.LC16-(.LPIC23+4)
	.word	.LC17-(.LPIC24+4)
	.word	.LC18-(.LPIC25+4)
	.word	.LC19-(.LPIC26+4)
	.word	.LC20-(.LPIC27+4)
	.word	.LC21-(.LPIC28+4)
	.word	.LC22-(.LPIC29+4)
	.word	.LC23-(.LPIC30+4)
	.word	alphasort(GOT)
	.word	late-(.LPIC33+4)
	.word	.LC24-(.LPIC36+4)
	.word	.LC3-(.LPIC16+4)
	.word	.LC2-(.LPIC15+4)
	.word	.LC5-(.LPIC37+4)
	.word	.LC6-(.LPIC38+4)
	.word	.LC11-(.LPIC39+4)
	.word	.LC16-(.LPIC40+4)
	.word	.LC21-(.LPIC41+4)
	.word	.LC35-(.LPIC57+4)
	.word	.LC25-(.LPIC42+4)
	.word	.LC26-(.LPIC43+4)
	.word	.LC27-(.LPIC44+4)
	.word	.LC28-(.LPIC46+4)
	.word	.LC19-(.LPIC47+4)
	.word	.LC29-(.LPIC48+4)
	.word	.LC30-(.LPIC50+4)
	.word	.LC31-(.LPIC51+4)
	.word	.LC32-(.LPIC52+4)
	.word	.LC33-(.LPIC54+4)
	.word	.LC34-(.LPIC56+4)
	.word	.LC37-(.LPIC59+4)
	.word	.LC36-(.LPIC58+4)
	.word	.LC38-(.LPIC60+4)
	.word	.LC39-(.LPIC62+4)
	.word	.LC40-(.LPIC64+4)
	.word	.LC41-(.LPIC66+4)
	.word	.LC42-(.LPIC68+4)
	.word	.LC19-(.LPIC70+4)
	.word	.LC43-(.LPIC69+4)
	.word	.LC44-(.LPIC71+4)
	.word	.LC16-(.LPIC72+4)
	.word	.LC45-(.LPIC73+4)
	.word	.LC46-(.LPIC74+4)
	.word	.LC47-(.LPIC75+4)
	.word	.LC54-(.LPIC82+4)
	.word	.LC48-(.LPIC76+4)
	.word	.LC49-(.LPIC77+4)
	.word	.LC50-(.LPIC78+4)
	.word	.LC51-(.LPIC79+4)
	.word	.LC52-(.LPIC80+4)
	.word	.LC53-(.LPIC81+4)
	.word	.LC11-(.LPIC86+4)
	.word	.LC55-(.LPIC85+4)
	.word	.LC56-(.LPIC87+4)
	.word	.LC57-(.LPIC90+4)
	.word	.LC62-(.LPIC100+4)
	.word	.LC58-(.LPIC93+4)
	.word	.LC59-(.LPIC94+4)
	.word	.LC60-(.LPIC96+4)
	.word	.LC61-(.LPIC99+4)
	.size	folders, .-folders
	.section	.rodata.str1.4
	.align	2
.LC63:
	.ascii	"cba\000"
	.align	2
.LC64:
	.ascii	"missing\000"
	.align	2
.LC65:
	.ascii	"text\000"
	.align	2
.LC66:
	.ascii	"locked\000"
	.align	2
.LC67:
	.ascii	"chmod\000"
	.align	2
.LC68:
	.ascii	"write\000"
	.align	2
.LC69:
	.ascii	"read\000"
	.align	2
.LC70:
	.ascii	"access\000"
	.align	2
.LC71:
	.ascii	"shut\000"
	.align	2
.LC72:
	.ascii	"a/new\000"
	.align	2
.LC73:
	.ascii	"create\000"
	.align	2
.LC74:
	.ascii	"unlink\000"
	.align	2
.LC75:
	.ascii	"%o\000"
	.align	2
.LC76:
	.ascii	"mine\000"
	.align	2
.LC77:
	.ascii	" %o\012\000"
	.align	2
.LC78:
	.ascii	"rmdir\000"
	.align	2
.LC82:
	.ascii	"scratch\000"
	.align	2
.LC83:
	.ascii	"%s %ld\012\000"
	.align	2
.LC84:
	.ascii	"%ld\000"
	.align	2
.LC85:
	.ascii	" %c\000"
	.align	2
.LC86:
	.ascii	"%c\000"
	.align	2
.LC87:
	.ascii	" %d\012\000"
	.align	2
.LC79:
	.ascii	"tXXXXXX\000"
	.align	2
.LC88:
	.ascii	"%o %d\012\000"
	.align	2
.LC89:
	.ascii	"0123456789\000"
	.align	2
.LC90:
	.ascii	"shorter\000"
	.align	2
.LC91:
	.ascii	"longer\000"
	.align	2
.LC92:
	.ascii	"z\000"
	.align	2
.LC93:
	.ascii	"%d\000"
	.align	2
.LC94:
	.ascii	"still open\000"
	.align	2
.LC95:
	.ascii	"closed\000"
	.align	2
.LC96:
	.ascii	"by name\000"
	.align	2
.LC97:
	.ascii	"folder\000"
	.align	2
.LC98:
	.ascii	"bad name\000"
	.align	2
.LC80:
	.ascii	"dXXXXXX\000"
	.align	2
.LC81:
	.ascii	"tXXXXX\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L52
	sub	sp, sp, #128
	ldr	r5, .L52+4
	bl	folders(PLT)
	ldr	r1, .L52+8
.LPIC106:
	add	r4, pc
.LPIC114:
	add	r5, pc
	mov	r0, r4
.LPIC105:
	add	r1, pc
	bl	put(PLT)
	mov	r1, #292
	mov	r0, r4
	ldr	r7, .L52+12
	bl	chmod(PLT)
	mov	r1, r0
	ldr	r0, .L52+16
.LPIC123:
	add	r7, pc
	ldr	r6, .L52+20
.LPIC108:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #1
	mov	r0, r4
.LPIC130:
	add	r6, pc
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L52+24
.LPIC110:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #0
	mov	r0, r4
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L52+28
	lsrs	r1, r1, #31
.LPIC112:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #4
	mov	r0, r4
	bl	access(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	said(PLT)
	movs	r1, #2
	mov	r0, r4
	bl	access(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	said(PLT)
	ldr	r0, .L52+32
	movs	r1, #0
.LPIC117:
	add	r0, pc
	bl	access(PLT)
	mov	r1, r0
	mov	r0, r5
	ldr	r5, .L52+36
	bl	said(PLT)
	mov	r1, #320
.LPIC119:
	add	r5, pc
	mov	r0, r5
	bl	chmod(PLT)
	mov	r1, r0
	ldr	r0, .L52+40
.LPIC120:
	add	r0, pc
	bl	said(PLT)
	ldr	r0, .L52+44
	mov	r2, #384
	movs	r1, #65
.LPIC121:
	add	r0, pc
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L52+48
.LPIC122:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r7
	bl	unlink(PLT)
	mov	r1, r0
	ldr	r0, .L52+52
.LPIC124:
	add	r0, pc
	bl	said(PLT)
	mov	r1, #384
	mov	r0, r5
	bl	chmod(PLT)
	movs	r1, #0
	mov	r0, r7
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L52+56
.LPIC127:
	add	r0, pc
	bl	said(PLT)
	mov	r1, #448
	mov	r0, r5
	bl	chmod(PLT)
	movs	r0, #63
	bl	umask(PLT)
	mov	r1, r0
	ldr	r0, .L52+60
.LPIC129:
	add	r0, pc
	bl	printf(PLT)
	mov	r2, #438
	movs	r1, #65
	mov	r0, r6
	bl	open(PLT)
	bl	close(PLT)
	movs	r0, #18
	bl	umask(PLT)
	mov	r1, r0
	ldr	r0, .L52+64
.LPIC131:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	show(PLT)
	mov	r0, r6
	bl	unlink(PLT)
	mov	r0, r4
	bl	unlink(PLT)
	ldr	r0, .L52+68
	add	r6, sp, #8
.LPIC135:
	add	r0, pc
	bl	unlink(PLT)
	mov	r0, r7
	bl	unlink(PLT)
	mov	r0, r5
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L52+72
	add	r7, sp, #16
	add	r5, sp, #24
.LPIC138:
	add	r0, pc
	bl	said(PLT)
	ldr	r1, .L52+76
	ldr	r2, .L52+80
	ldr	r3, .L52+84
.LPIC139:
	add	r1, pc
.LPIC140:
	add	r2, pc
.LPIC141:
	add	r3, pc
	ldm	r1, {r0, r1}
	stm	r6, {r0, r1}
	ldm	r2, {r0, r1}
	stm	r7, {r0, r1}
	ldm	r3, {r0, r1}
	strh	r1, [sp, #4]	@ movhi
	movs	r3, #0
	str	r0, [sp]
	str	r3, [sp, #24]
	strd	r3, r3, [sp, #28]
	lsrs	r1, r1, #16
	str	r3, [sp, #36]
	strb	r1, [sp, #6]
	bl	tmpfile(PLT)
	ldr	r1, .L52+88
	mov	r4, r0
.LPIC142:
	add	r1, pc
	bl	fprintf(PLT)
	mov	r0, r4
	bl	rewind(PLT)
	mov	r2, r4
	movs	r1, #16
	mov	r0, r5
	bl	fgets(PLT)
	mov	r0, r4
	bl	ftell(PLT)
	mov	r2, r0
	ldr	r0, .L52+92
	mov	r1, r5
	ldr	r5, .L52+96
.LPIC143:
	add	r0, pc
	bl	printf(PLT)
.LPIC103:
	add	r5, pc
	movs	r0, #99
.L47:
	mov	r1, r4
	bl	ungetc(PLT)
	ldrb	r0, [r5, #1]!	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L47
	mov	r0, r4
	ldr	r5, .L52+100
	bl	ftell(PLT)
	mov	r1, r0
	ldr	r0, .L52+104
.LPIC146:
	add	r5, pc
.LPIC144:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fgetc(PLT)
	mov	r1, r0
	ldr	r0, .L52+108
.LPIC145:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fgetc(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fgetc(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	fgetc(PLT)
	mov	r1, r0
	ldr	r0, .L52+112
.LPIC148:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fclose(PLT)
	mov	r0, r6
	bl	mkstemp(PLT)
	ldr	r1, .L52+116
	mov	r4, r0
	mov	r0, r6
.LPIC149:
	add	r1, pc
	bl	strcmp(PLT)
	cmp	r0, #0
	bne	.L49
	mov	r0, r6
.L48:
	add	r8, sp, #40
	bl	show(PLT)
	mov	r1, r8
	mov	r0, r4
	bl	fstat(PLT)
	ldr	r0, .L52+120
	ldr	r2, [sp, #84]
	ldr	r1, [sp, #56]
.LPIC150:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L52+124
	movs	r2, #10
	mov	r0, r4
.LPIC151:
	add	r1, pc
	bl	write(PLT)
	movs	r1, #4
	mov	r0, r4
	bl	ftruncate(PLT)
	mov	r1, r0
	ldr	r0, .L52+128
.LPIC152:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #6
	mov	r0, r4
	bl	ftruncate(PLT)
	mov	r1, r0
	ldr	r0, .L52+132
.LPIC153:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r4
	bl	dup(PLT)
	ldr	r1, .L52+136
	movs	r2, #1
	mov	r5, r0
.LPIC154:
	add	r1, pc
	bl	write(PLT)
	mov	r1, r8
	mov	r0, r4
	bl	fstat(PLT)
	ldr	r0, .L52+140
	ldr	r1, [sp, #84]
.LPIC155:
	add	r0, pc
	bl	printf(PLT)
	movs	r1, #20
	mov	r0, r4
	bl	dup2(PLT)
	mov	r1, r0
	ldr	r0, .L52+144
.LPIC156:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	close(PLT)
	mov	r0, r5
	bl	close(PLT)
	movs	r1, #2
	movs	r0, #20
	bl	ftruncate(PLT)
	mov	r1, r0
	ldr	r0, .L52+148
.LPIC157:
	add	r0, pc
	bl	said(PLT)
	movs	r0, #20
	bl	close(PLT)
	movs	r1, #2
	movs	r0, #20
	bl	ftruncate(PLT)
	mov	r1, r0
	ldr	r0, .L52+152
.LPIC158:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #1
	mov	r0, r6
	bl	truncate(PLT)
	mov	r1, r0
	ldr	r0, .L52+156
.LPIC159:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r6
	bl	unlink(PLT)
	mov	r0, r7
	bl	mkdtemp(PLT)
	clz	r1, r0
	ldr	r0, .L52+160
	lsrs	r1, r1, #5
	rsbs	r1, r1, #0
.LPIC160:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r7
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L52+164
.LPIC161:
	add	r0, pc
	bl	said(PLT)
	mov	r0, sp
	bl	mkstemp(PLT)
	mov	r1, r0
	ldr	r0, .L52+168
.LPIC162:
	add	r0, pc
	bl	said(PLT)
	movs	r0, #0
	add	sp, sp, #128
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L49:
	ldr	r0, .L52+172
.LPIC104:
	add	r0, pc
	b	.L48
.L53:
	.align	2
.L52:
	.word	.LC66-(.LPIC106+4)
	.word	.LC70-(.LPIC114+4)
	.word	.LC65-(.LPIC105+4)
	.word	.LC21-(.LPIC123+4)
	.word	.LC67-(.LPIC108+4)
	.word	.LC76-(.LPIC130+4)
	.word	.LC68-(.LPIC110+4)
	.word	.LC69-(.LPIC112+4)
	.word	.LC64-(.LPIC117+4)
	.word	.LC11-(.LPIC119+4)
	.word	.LC71-(.LPIC120+4)
	.word	.LC72-(.LPIC121+4)
	.word	.LC73-(.LPIC122+4)
	.word	.LC74-(.LPIC124+4)
	.word	.LC17-(.LPIC127+4)
	.word	.LC75-(.LPIC129+4)
	.word	.LC77-(.LPIC131+4)
	.word	.LC19-(.LPIC135+4)
	.word	.LC78-(.LPIC138+4)
	.word	.LC79-(.LPIC139+4)
	.word	.LC80-(.LPIC140+4)
	.word	.LC81-(.LPIC141+4)
	.word	.LC82-(.LPIC142+4)
	.word	.LC83-(.LPIC143+4)
	.word	.LC63-(.LPIC103+4)
	.word	.LC86-(.LPIC146+4)
	.word	.LC84-(.LPIC144+4)
	.word	.LC85-(.LPIC145+4)
	.word	.LC87-(.LPIC148+4)
	.word	.LC79-(.LPIC149+4)
	.word	.LC88-(.LPIC150+4)
	.word	.LC89-(.LPIC151+4)
	.word	.LC90-(.LPIC152+4)
	.word	.LC91-(.LPIC153+4)
	.word	.LC92-(.LPIC154+4)
	.word	.LC93-(.LPIC155+4)
	.word	.LC87-(.LPIC156+4)
	.word	.LC94-(.LPIC157+4)
	.word	.LC95-(.LPIC158+4)
	.word	.LC96-(.LPIC159+4)
	.word	.LC97-(.LPIC160+4)
	.word	.LC78-(.LPIC161+4)
	.word	.LC98-(.LPIC162+4)
	.word	.LC64-(.LPIC104+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
