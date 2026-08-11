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
	ldr	r1, .L5
.LPIC0:
	add	r1, pc
	bl	fopen(PLT)
	ldr	r1, .L5+4
	mov	r2, r4
	mov	r4, r0
.LPIC1:
	add	r1, pc
	bl	fprintf(PLT)
	mov	r0, r4
	pop	{r4, lr}
	b	fclose(PLT)
.L6:
	.align	2
.L5:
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
	ldr	r3, .L14
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r1, .L14+4
.LPIC4:
	add	r3, pc
	sub	sp, sp, #20
	ldr	r2, .L14+8
.LPIC5:
	add	r2, pc
	ldr	r3, [r3, r1]
	add	r1, sp, #12
	str	r3, [sp, #4]
	bl	scandir64(PLT)
	mov	r6, r0
	ldr	r0, .L14+12
	mov	r2, r6
	mov	r1, r4
.LPIC6:
	add	r0, pc
	bl	printf(PLT)
	cmp	r6, #0
	ble	.L8
	ldr	r9, .L14+16
	movs	r4, #0
	ldr	r8, .L14+20
	ldr	r7, .L14+24
.LPIC3:
	add	r9, pc
.LPIC2:
	add	r8, pc
.LPIC7:
	add	r7, pc
.L10:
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
	bne	.L10
.L8:
	ldr	r0, .L14+28
.LPIC8:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, [sp, #12]
	bl	free(PLT)
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L15:
	.align	2
.L14:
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
	ldr	r0, .L21
	mov	r2, r4
.LPIC12:
	add	r0, pc
	bl	printf(PLT)
	cmp	r4, #0
	blt	.L20
	ldr	r1, .L21+4
.LPIC10:
	add	r1, pc
	mov	r2, r1
.L17:
	ldr	r0, .L21+8
	pop	{r4, lr}
.LPIC13:
	add	r0, pc
	b	printf(PLT)
.L20:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	ldr	r1, .L21+12
	mov	r2, r0
.LPIC9:
	add	r1, pc
	b	.L17
.L22:
	.align	2
.L21:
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
	blt	.L29
	ldrd	r2, r3, [sp, #24]
	mov	r1, r4
	ldr	r0, .L30
	ands	r5, r2, #32768
.LPIC14:
	add	r0, pc
	it	ne
	ldrne	r5, [sp, #52]
	str	r5, [sp]
	bl	printf(PLT)
.L23:
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, pc}
.L29:
	mov	r0, r4
	bl	said(PLT)
	b	.L23
.L31:
	.align	2
.L30:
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
	.ascii	"a/./b/../one\000"
	.align	2
.LC25:
	.ascii	"a/three\000"
	.align	2
.LC26:
	.ascii	"a/one/\000"
	.align	2
.LC27:
	.ascii	"not empty\000"
	.align	2
.LC28:
	.ascii	"a file\000"
	.align	2
.LC29:
	.ascii	"a folder\000"
	.align	2
.LC30:
	.ascii	"a/.\000"
	.align	2
.LC31:
	.ascii	"dot\000"
	.align	2
.LC32:
	.ascii	"read a folder\000"
	.align	2
.LC33:
	.ascii	"write to one\000"
	.align	2
.LC34:
	.ascii	"one\000"
	.align	2
.LC35:
	.ascii	"openat\000"
	.align	2
.LC36:
	.ascii	"c\000"
	.align	2
.LC37:
	.ascii	"mkdirat\000"
	.align	2
.LC38:
	.ascii	"unlinkat\000"
	.align	2
.LC39:
	.ascii	"at a file\000"
	.align	2
.LC40:
	.ascii	"no such\000"
	.align	2
.LC41:
	.ascii	"entries\000"
	.align	2
.LC42:
	.ascii	"closedir\000"
	.align	2
.LC43:
	.ascii	"opendir\000"
	.align	2
.LC44:
	.ascii	"chdir\000"
	.align	2
.LC45:
	.ascii	"/a/b\000"
	.align	2
.LC46:
	.ascii	"%s\012\000"
	.align	2
.LC47:
	.ascii	"short\000"
	.align	2
.LC48:
	.ascii	"333\000"
	.align	2
.LC49:
	.ascii	"three\000"
	.align	2
.LC50:
	.ascii	"../b/three\000"
	.align	2
.LC51:
	.ascii	"../..\000"
	.align	2
.LC52:
	.ascii	"up\000"
	.align	2
.LC53:
	.ascii	"nowhere\000"
	.align	2
.LC54:
	.ascii	"a/b/a\000"
	.align	2
.LC55:
	.ascii	"into itself\000"
	.align	2
.LC56:
	.ascii	"file to folder\000"
	.align	2
.LC57:
	.ascii	"folder to file\000"
	.align	2
.LC58:
	.ascii	"moved\000"
	.align	2
.LC59:
	.ascii	"move\000"
	.align	2
.LC60:
	.ascii	"moved/three\000"
	.align	2
.LC61:
	.ascii	"remove\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	folders, %function
folders:
	@ args = 0, pretend = 0, frame = 264
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movw	r1, #511
	ldr	r4, .L38
	sub	sp, sp, #264
	ldr	r5, .L38+4
.LPIC15:
	add	r4, pc
	ldr	r6, .L38+8
	mov	r0, r4
.LPIC21:
	add	r5, pc
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+12
.LPIC24:
	add	r6, pc
	ldr	r7, .L38+16
	add	r8, sp, #7
.LPIC16:
	add	r0, pc
	bl	said(PLT)
	movw	r1, #511
	mov	r0, r4
.LPIC26:
	add	r7, pc
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+20
.LPIC18:
	add	r0, pc
	bl	said(PLT)
	ldr	r0, .L38+24
	movw	r1, #511
.LPIC19:
	add	r0, pc
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+28
.LPIC20:
	add	r0, pc
	bl	said(PLT)
	mov	r1, #488
	mov	r0, r5
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+32
.LPIC22:
	add	r0, pc
	bl	said(PLT)
	ldr	r1, .L38+36
	mov	r0, r6
.LPIC23:
	add	r1, pc
	bl	put(PLT)
	ldr	r1, .L38+40
	mov	r0, r7
.LPIC25:
	add	r1, pc
	bl	put(PLT)
	ldr	r0, .L38+44
	movw	r1, #511
.LPIC27:
	add	r0, pc
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+48
.LPIC28:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r4
	bl	list(PLT)
	mov	r0, r4
	bl	show(PLT)
	mov	r0, r5
	bl	show(PLT)
	mov	r0, r7
	bl	show(PLT)
	ldr	r0, .L38+52
.LPIC33:
	add	r0, pc
	bl	show(PLT)
	ldr	r0, .L38+56
.LPIC34:
	add	r0, pc
	bl	show(PLT)
	ldr	r0, .L38+60
.LPIC35:
	add	r0, pc
	bl	show(PLT)
	mov	r0, r4
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+64
.LPIC37:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r6
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+68
	ldr	r6, .L38+72
.LPIC39:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r5
	bl	unlink(PLT)
	mov	r1, r0
	ldr	r0, .L38+76
.LPIC48:
	add	r6, pc
	lsrs	r1, r1, #31
.LPIC41:
	add	r0, pc
	bl	said(PLT)
	ldr	r0, .L38+80
.LPIC42:
	add	r0, pc
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+84
.LPIC43:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #0
	mov	r0, r4
	bl	open(PLT)
	movs	r2, #1
	mov	r1, r8
	mov	r5, r0
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L38+88
.LPIC45:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #1
	mov	r0, r4
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L38+92
.LPIC47:
	add	r0, pc
	bl	said(PLT)
	mov	r1, r6
	movs	r2, #0
	mov	r0, r5
	bl	openat(PLT)
	mov	r1, r8
	movs	r2, #1
	mov	r7, r0
	ldr	r8, .L38+96
	bl	read(PLT)
	mov	r1, r0
	ldr	r0, .L38+100
.LPIC50:
	add	r8, pc
.LPIC49:
	add	r0, pc
	bl	said(PLT)
	movw	r2, #511
	mov	r0, r5
	mov	r1, r8
	bl	mkdirat(PLT)
	mov	r1, r0
	ldr	r0, .L38+104
.LPIC51:
	add	r0, pc
	bl	said(PLT)
	mov	r2, #512
	mov	r1, r8
	mov	r0, r5
	bl	unlinkat(PLT)
	mov	r1, r0
	ldr	r0, .L38+108
.LPIC53:
	add	r0, pc
	bl	said(PLT)
	movs	r2, #0
	mov	r1, r6
	mov	r0, r7
	bl	openat(PLT)
	mov	r1, r0
	ldr	r0, .L38+112
.LPIC55:
	add	r0, pc
	bl	said(PLT)
	movs	r2, #0
	mov	r1, r6
	movs	r0, #99
	bl	openat(PLT)
	mov	r1, r0
	ldr	r0, .L38+116
.LPIC57:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r7
	bl	close(PLT)
	mov	r0, r5
	bl	close(PLT)
	mov	r0, r4
	bl	opendir(PLT)
	movs	r5, #0
	mov	r6, r0
	b	.L33
.L34:
	adds	r5, r5, #1
.L33:
	mov	r0, r6
	bl	readdir64(PLT)
	cmp	r0, #0
	bne	.L34
	mov	r0, r6
	bl	rewinddir(PLT)
	b	.L35
.L36:
	adds	r5, r5, #1
.L35:
	mov	r0, r6
	bl	readdir64(PLT)
	mov	r4, r0
	cmp	r0, #0
	bne	.L36
	ldr	r0, .L38+120
	mov	r1, r5
	add	r5, sp, #8
.LPIC59:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r6
	bl	closedir(PLT)
	ldr	r6, .L38+124
	mov	r1, r0
	ldr	r0, .L38+128
.LPIC61:
	add	r6, pc
.LPIC60:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r6
	bl	opendir(PLT)
	clz	r1, r0
	ldr	r0, .L38+132
	lsrs	r1, r1, #5
.LPIC62:
	add	r0, pc
	rsbs	r1, r1, #0
	bl	said(PLT)
	mov	r1, r4
	mov	r0, r4
	ldr	r4, .L38+136
	bl	getcwd(PLT)
	mov	r7, r0
.LPIC63:
	add	r4, pc
	mov	r0, r4
	bl	chdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+140
.LPIC64:
	add	r0, pc
	bl	said(PLT)
	mov	r1, #256
	mov	r0, r5
	bl	getcwd(PLT)
	ldr	r1, .L38+144
	mov	r0, r5
.LPIC65:
	add	r1, pc
	bl	strstr(PLT)
	mov	r1, r0
	ldr	r0, .L38+148
.LPIC66:
	add	r0, pc
	bl	printf(PLT)
	movs	r1, #3
	mov	r0, r5
	ldr	r5, .L38+152
	bl	getcwd(PLT)
	clz	r1, r0
	ldr	r0, .L38+156
.LPIC73:
	add	r5, pc
	lsrs	r1, r1, #5
.LPIC67:
	add	r0, pc
	rsbs	r1, r1, #0
	bl	said(PLT)
	ldr	r1, .L38+160
	ldr	r0, .L38+164
.LPIC68:
	add	r1, pc
.LPIC69:
	add	r0, pc
	bl	put(PLT)
	ldr	r0, .L38+168
.LPIC70:
	add	r0, pc
	bl	show(PLT)
	ldr	r0, .L38+172
.LPIC71:
	add	r0, pc
	bl	chdir(PLT)
	mov	r1, r0
	ldr	r0, .L38+176
.LPIC72:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r5
	bl	chdir(PLT)
	mov	r1, r0
	mov	r0, r5
	ldr	r5, .L38+180
	bl	said(PLT)
	mov	r0, r4
	bl	list(PLT)
	ldr	r1, .L38+184
.LPIC77:
	add	r5, pc
.LPIC76:
	add	r1, pc
	mov	r0, r5
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L38+188
.LPIC78:
	add	r0, pc
	bl	said(PLT)
	mov	r1, r4
	mov	r0, r6
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L38+192
.LPIC81:
	add	r0, pc
	bl	said(PLT)
	mov	r1, r6
	mov	r0, r4
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L38+196
.LPIC84:
	add	r0, pc
	bl	said(PLT)
	ldr	r3, .L38+200
	mov	r0, r4
.LPIC85:
	add	r3, pc
	mov	r1, r3
	mov	r4, r3
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L38+204
.LPIC87:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r5
	bl	list(PLT)
	mov	r0, r4
	bl	list(PLT)
	ldr	r5, .L38+208
	ldr	r0, .L38+212
.LPIC91:
	add	r5, pc
.LPIC90:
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
	mov	r0, r7
	bl	free(PLT)
	add	sp, sp, #264
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L39:
	.align	2
.L38:
	.word	.LC11-(.LPIC15+4)
	.word	.LC16-(.LPIC21+4)
	.word	.LC19-(.LPIC24+4)
	.word	.LC12-(.LPIC16+4)
	.word	.LC21-(.LPIC26+4)
	.word	.LC13-(.LPIC18+4)
	.word	.LC14-(.LPIC19+4)
	.word	.LC15-(.LPIC20+4)
	.word	.LC17-(.LPIC22+4)
	.word	.LC18-(.LPIC23+4)
	.word	.LC20-(.LPIC25+4)
	.word	.LC22-(.LPIC27+4)
	.word	.LC23-(.LPIC28+4)
	.word	.LC24-(.LPIC33+4)
	.word	.LC25-(.LPIC34+4)
	.word	.LC26-(.LPIC35+4)
	.word	.LC27-(.LPIC37+4)
	.word	.LC28-(.LPIC39+4)
	.word	.LC34-(.LPIC48+4)
	.word	.LC29-(.LPIC41+4)
	.word	.LC30-(.LPIC42+4)
	.word	.LC31-(.LPIC43+4)
	.word	.LC32-(.LPIC45+4)
	.word	.LC33-(.LPIC47+4)
	.word	.LC36-(.LPIC50+4)
	.word	.LC35-(.LPIC49+4)
	.word	.LC37-(.LPIC51+4)
	.word	.LC38-(.LPIC53+4)
	.word	.LC39-(.LPIC55+4)
	.word	.LC40-(.LPIC57+4)
	.word	.LC41-(.LPIC59+4)
	.word	.LC19-(.LPIC61+4)
	.word	.LC42-(.LPIC60+4)
	.word	.LC43-(.LPIC62+4)
	.word	.LC16-(.LPIC63+4)
	.word	.LC44-(.LPIC64+4)
	.word	.LC45-(.LPIC65+4)
	.word	.LC46-(.LPIC66+4)
	.word	.LC53-(.LPIC73+4)
	.word	.LC47-(.LPIC67+4)
	.word	.LC48-(.LPIC68+4)
	.word	.LC49-(.LPIC69+4)
	.word	.LC50-(.LPIC70+4)
	.word	.LC51-(.LPIC71+4)
	.word	.LC52-(.LPIC72+4)
	.word	.LC11-(.LPIC77+4)
	.word	.LC54-(.LPIC76+4)
	.word	.LC55-(.LPIC78+4)
	.word	.LC56-(.LPIC81+4)
	.word	.LC57-(.LPIC84+4)
	.word	.LC58-(.LPIC85+4)
	.word	.LC59-(.LPIC87+4)
	.word	.LC61-(.LPIC91+4)
	.word	.LC60-(.LPIC90+4)
	.size	folders, .-folders
	.section	.rodata.str1.4
	.align	2
.LC62:
	.ascii	"cba\000"
	.align	2
.LC63:
	.ascii	"missing\000"
	.align	2
.LC64:
	.ascii	"text\000"
	.align	2
.LC65:
	.ascii	"locked\000"
	.align	2
.LC66:
	.ascii	"chmod\000"
	.align	2
.LC67:
	.ascii	"write\000"
	.align	2
.LC68:
	.ascii	"read\000"
	.align	2
.LC69:
	.ascii	"access\000"
	.align	2
.LC70:
	.ascii	"shut\000"
	.align	2
.LC71:
	.ascii	"a/new\000"
	.align	2
.LC72:
	.ascii	"create\000"
	.align	2
.LC73:
	.ascii	"unlink\000"
	.align	2
.LC74:
	.ascii	"%o\000"
	.align	2
.LC75:
	.ascii	"mine\000"
	.align	2
.LC76:
	.ascii	" %o\012\000"
	.align	2
.LC77:
	.ascii	"rmdir\000"
	.align	2
.LC81:
	.ascii	"scratch\000"
	.align	2
.LC82:
	.ascii	"%s %ld\012\000"
	.align	2
.LC83:
	.ascii	"%ld\000"
	.align	2
.LC84:
	.ascii	" %c\000"
	.align	2
.LC85:
	.ascii	"%c\000"
	.align	2
.LC86:
	.ascii	" %d\012\000"
	.align	2
.LC78:
	.ascii	"tXXXXXX\000"
	.align	2
.LC87:
	.ascii	"%o %d\012\000"
	.align	2
.LC88:
	.ascii	"0123456789\000"
	.align	2
.LC89:
	.ascii	"shorter\000"
	.align	2
.LC90:
	.ascii	"longer\000"
	.align	2
.LC91:
	.ascii	"z\000"
	.align	2
.LC92:
	.ascii	"%d\000"
	.align	2
.LC93:
	.ascii	"still open\000"
	.align	2
.LC94:
	.ascii	"closed\000"
	.align	2
.LC95:
	.ascii	"by name\000"
	.align	2
.LC96:
	.ascii	"folder\000"
	.align	2
.LC97:
	.ascii	"bad name\000"
	.align	2
.LC79:
	.ascii	"dXXXXXX\000"
	.align	2
.LC80:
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
	ldr	r4, .L46
	sub	sp, sp, #128
	ldr	r5, .L46+4
	bl	folders(PLT)
	ldr	r1, .L46+8
.LPIC97:
	add	r4, pc
.LPIC105:
	add	r5, pc
	mov	r0, r4
.LPIC96:
	add	r1, pc
	bl	put(PLT)
	mov	r1, #292
	mov	r0, r4
	ldr	r7, .L46+12
	bl	chmod(PLT)
	mov	r1, r0
	ldr	r0, .L46+16
.LPIC114:
	add	r7, pc
	ldr	r6, .L46+20
.LPIC99:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #1
	mov	r0, r4
.LPIC121:
	add	r6, pc
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L46+24
.LPIC101:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #0
	mov	r0, r4
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L46+28
	lsrs	r1, r1, #31
.LPIC103:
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
	ldr	r0, .L46+32
	movs	r1, #0
.LPIC108:
	add	r0, pc
	bl	access(PLT)
	mov	r1, r0
	mov	r0, r5
	ldr	r5, .L46+36
	bl	said(PLT)
	mov	r1, #320
.LPIC110:
	add	r5, pc
	mov	r0, r5
	bl	chmod(PLT)
	mov	r1, r0
	ldr	r0, .L46+40
.LPIC111:
	add	r0, pc
	bl	said(PLT)
	ldr	r0, .L46+44
	mov	r2, #384
	movs	r1, #65
.LPIC112:
	add	r0, pc
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L46+48
.LPIC113:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r7
	bl	unlink(PLT)
	mov	r1, r0
	ldr	r0, .L46+52
.LPIC115:
	add	r0, pc
	bl	said(PLT)
	mov	r1, #384
	mov	r0, r5
	bl	chmod(PLT)
	movs	r1, #0
	mov	r0, r7
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L46+56
.LPIC118:
	add	r0, pc
	bl	said(PLT)
	mov	r1, #448
	mov	r0, r5
	bl	chmod(PLT)
	movs	r0, #63
	bl	umask(PLT)
	mov	r1, r0
	ldr	r0, .L46+60
.LPIC120:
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
	ldr	r0, .L46+64
.LPIC122:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	show(PLT)
	mov	r0, r6
	bl	unlink(PLT)
	mov	r0, r4
	bl	unlink(PLT)
	ldr	r0, .L46+68
	add	r6, sp, #8
.LPIC126:
	add	r0, pc
	bl	unlink(PLT)
	mov	r0, r7
	bl	unlink(PLT)
	mov	r0, r5
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L46+72
	add	r7, sp, #16
	add	r5, sp, #24
.LPIC129:
	add	r0, pc
	bl	said(PLT)
	ldr	r1, .L46+76
	ldr	r2, .L46+80
	ldr	r3, .L46+84
.LPIC130:
	add	r1, pc
.LPIC131:
	add	r2, pc
.LPIC132:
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
	ldr	r1, .L46+88
	mov	r4, r0
.LPIC133:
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
	ldr	r0, .L46+92
	mov	r1, r5
	ldr	r5, .L46+96
.LPIC134:
	add	r0, pc
	bl	printf(PLT)
.LPIC94:
	add	r5, pc
	movs	r0, #99
.L41:
	mov	r1, r4
	bl	ungetc(PLT)
	ldrb	r0, [r5, #1]!	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L41
	mov	r0, r4
	ldr	r5, .L46+100
	bl	ftell(PLT)
	mov	r1, r0
	ldr	r0, .L46+104
.LPIC137:
	add	r5, pc
.LPIC135:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fgetc(PLT)
	mov	r1, r0
	ldr	r0, .L46+108
.LPIC136:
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
	ldr	r0, .L46+112
.LPIC139:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fclose(PLT)
	mov	r0, r6
	bl	mkstemp(PLT)
	ldr	r1, .L46+116
	mov	r4, r0
	mov	r0, r6
.LPIC140:
	add	r1, pc
	bl	strcmp(PLT)
	cmp	r0, #0
	bne	.L43
	mov	r0, r6
.L42:
	add	r8, sp, #40
	bl	show(PLT)
	mov	r1, r8
	mov	r0, r4
	bl	fstat(PLT)
	ldr	r0, .L46+120
	ldr	r2, [sp, #84]
	ldr	r1, [sp, #56]
.LPIC141:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L46+124
	movs	r2, #10
	mov	r0, r4
.LPIC142:
	add	r1, pc
	bl	write(PLT)
	movs	r1, #4
	mov	r0, r4
	bl	ftruncate(PLT)
	mov	r1, r0
	ldr	r0, .L46+128
.LPIC143:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #6
	mov	r0, r4
	bl	ftruncate(PLT)
	mov	r1, r0
	ldr	r0, .L46+132
.LPIC144:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r4
	bl	dup(PLT)
	ldr	r1, .L46+136
	movs	r2, #1
	mov	r5, r0
.LPIC145:
	add	r1, pc
	bl	write(PLT)
	mov	r1, r8
	mov	r0, r4
	bl	fstat(PLT)
	ldr	r0, .L46+140
	ldr	r1, [sp, #84]
.LPIC146:
	add	r0, pc
	bl	printf(PLT)
	movs	r1, #20
	mov	r0, r4
	bl	dup2(PLT)
	mov	r1, r0
	ldr	r0, .L46+144
.LPIC147:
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
	ldr	r0, .L46+148
.LPIC148:
	add	r0, pc
	bl	said(PLT)
	movs	r0, #20
	bl	close(PLT)
	movs	r1, #2
	movs	r0, #20
	bl	ftruncate(PLT)
	mov	r1, r0
	ldr	r0, .L46+152
.LPIC149:
	add	r0, pc
	bl	said(PLT)
	movs	r1, #1
	mov	r0, r6
	bl	truncate(PLT)
	mov	r1, r0
	ldr	r0, .L46+156
.LPIC150:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r6
	bl	unlink(PLT)
	mov	r0, r7
	bl	mkdtemp(PLT)
	clz	r1, r0
	ldr	r0, .L46+160
	lsrs	r1, r1, #5
	rsbs	r1, r1, #0
.LPIC151:
	add	r0, pc
	bl	said(PLT)
	mov	r0, r7
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L46+164
.LPIC152:
	add	r0, pc
	bl	said(PLT)
	mov	r0, sp
	bl	mkstemp(PLT)
	mov	r1, r0
	ldr	r0, .L46+168
.LPIC153:
	add	r0, pc
	bl	said(PLT)
	movs	r0, #0
	add	sp, sp, #128
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L43:
	ldr	r0, .L46+172
.LPIC95:
	add	r0, pc
	b	.L42
.L47:
	.align	2
.L46:
	.word	.LC65-(.LPIC97+4)
	.word	.LC69-(.LPIC105+4)
	.word	.LC64-(.LPIC96+4)
	.word	.LC21-(.LPIC114+4)
	.word	.LC66-(.LPIC99+4)
	.word	.LC75-(.LPIC121+4)
	.word	.LC67-(.LPIC101+4)
	.word	.LC68-(.LPIC103+4)
	.word	.LC63-(.LPIC108+4)
	.word	.LC11-(.LPIC110+4)
	.word	.LC70-(.LPIC111+4)
	.word	.LC71-(.LPIC112+4)
	.word	.LC72-(.LPIC113+4)
	.word	.LC73-(.LPIC115+4)
	.word	.LC17-(.LPIC118+4)
	.word	.LC74-(.LPIC120+4)
	.word	.LC76-(.LPIC122+4)
	.word	.LC19-(.LPIC126+4)
	.word	.LC77-(.LPIC129+4)
	.word	.LC78-(.LPIC130+4)
	.word	.LC79-(.LPIC131+4)
	.word	.LC80-(.LPIC132+4)
	.word	.LC81-(.LPIC133+4)
	.word	.LC82-(.LPIC134+4)
	.word	.LC62-(.LPIC94+4)
	.word	.LC85-(.LPIC137+4)
	.word	.LC83-(.LPIC135+4)
	.word	.LC84-(.LPIC136+4)
	.word	.LC86-(.LPIC139+4)
	.word	.LC78-(.LPIC140+4)
	.word	.LC87-(.LPIC141+4)
	.word	.LC88-(.LPIC142+4)
	.word	.LC89-(.LPIC143+4)
	.word	.LC90-(.LPIC144+4)
	.word	.LC91-(.LPIC145+4)
	.word	.LC92-(.LPIC146+4)
	.word	.LC86-(.LPIC147+4)
	.word	.LC93-(.LPIC148+4)
	.word	.LC94-(.LPIC149+4)
	.word	.LC95-(.LPIC150+4)
	.word	.LC96-(.LPIC151+4)
	.word	.LC77-(.LPIC152+4)
	.word	.LC97-(.LPIC153+4)
	.word	.LC63-(.LPIC95+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
