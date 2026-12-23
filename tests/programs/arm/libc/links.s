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
	.file	"links.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC13:
	.ascii	"\000"
	.align	2
.LC14:
	.ascii	"%s: %ld %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	tell, %function
tell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cmp	r1, #0
	mov	r4, r0
	orr	r5, r1, r1, asr #31
	blt	.L6
	ldr	r3, .L7
.LPIC0:
	add	r3, pc
.L2:
	ldr	r0, .L7+4
	mov	r2, r5
	mov	r1, r4
.LPIC1:
	add	r0, pc
	pop	{r4, r5, r6, lr}
	b	printf(PLT)
.L6:
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	mov	r3, r0
	b	.L2
.L8:
	.align	2
.L7:
	.word	.LC13-(.LPIC0+4)
	.word	.LC14-(.LPIC1+4)
	.size	tell, .-tell
	.section	.rodata.str1.4
	.align	2
.LC15:
	.ascii	"%s: %o, links %d, size %d\000"
	.align	2
.LC16:
	.ascii	", leads to %o, same %d\012\000"
	.align	2
.LC17:
	.ascii	", leads nowhere\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	kind, %function
kind:
	@ args = 0, pretend = 0, frame = 176
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #188
	add	r1, sp, #8
	bl	stat(PLT)
	add	r1, sp, #96
	mov	r5, r0
	mov	r0, r4
	bl	lstat(PLT)
	cmp	r0, #0
	blt	.L17
	ldr	r2, [sp, #112]
	mov	r1, r4
	and	r2, r2, #61440
	cmp	r2, #16384
	itte	eq
	moveq	r3, #0
	moveq	r0, r3
	ldrne	r0, [sp, #140]
	str	r0, [sp]
	ldr	r0, .L19
	it	ne
	ldrne	r3, [sp, #116]
.LPIC2:
	add	r0, pc
	bl	printf(PLT)
	cbz	r5, .L18
	ldr	r0, .L19+4
.LPIC4:
	add	r0, pc
	bl	printf(PLT)
.L9:
	add	sp, sp, #188
	@ sp needed
	pop	{r4, r5, pc}
.L18:
	ldr	r2, [sp, #20]
	ldr	r3, [sp, #108]
	ldr	r1, [sp, #24]
	subs	r3, r2, r3
	ldr	r0, .L19+8
	rsbs	r2, r3, #0
	and	r1, r1, #61440
	adcs	r2, r2, r3
.LPIC3:
	add	r0, pc
	bl	printf(PLT)
	b	.L9
.L17:
	mov	r1, #-1
	mov	r0, r4
	bl	tell(PLT)
	b	.L9
.L20:
	.align	2
.L19:
	.word	.LC15-(.LPIC2+4)
	.word	.LC17-(.LPIC4+4)
	.word	.LC16-(.LPIC3+4)
	.size	kind, .-kind
	.section	.rodata.str1.4
	.align	2
.LC18:
	.ascii	"%s is %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	where, %function
where:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r1, #0
	mov	r5, r0
	bl	realpath(PLT)
	cbz	r0, .L26
	ldr	r6, .L28
	mov	r4, r0
.LPIC5:
	add	r6, pc
	mov	r0, r6
	bl	strlen(PLT)
	mov	r1, r6
	mov	r2, r0
	mov	r0, r4
	bl	strncmp(PLT)
	mov	r2, r4
	cbz	r0, .L27
.L23:
	ldr	r0, .L28+4
	mov	r1, r5
.LPIC8:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free(PLT)
.L27:
	mov	r0, r6
	bl	strlen(PLT)
	adds	r2, r4, r0
	b	.L23
.L26:
	mov	r0, r5
	mov	r1, #-1
	pop	{r4, r5, r6, lr}
	b	tell(PLT)
.L29:
	.align	2
.L28:
	.word	base-(.LPIC5+4)
	.word	.LC18-(.LPIC8+4)
	.size	where, .-where
	.section	.rodata.str1.4
	.align	2
.LC19:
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
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldr	r1, .L34
	mov	r6, r0
.LPIC9:
	add	r1, pc
	bl	fopen(PLT)
	cbz	r0, .L33
	mov	r4, r0
	mov	r1, r0
	mov	r0, r5
	bl	fputs(PLT)
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	fclose(PLT)
.L33:
	mov	r0, r6
	mov	r1, #-1
	pop	{r4, r5, r6, lr}
	b	tell(PLT)
.L35:
	.align	2
.L34:
	.word	.LC19-(.LPIC9+4)
	.size	put, .-put
	.section	.rodata.str1.4
	.align	2
.LC20:
	.ascii	"r\000"
	.align	2
.LC21:
	.ascii	"%s holds \"%s\"\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	get, %function
get:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r1, #0
	mov	r5, r0
	sub	sp, sp, #64
	movs	r2, #64
	mov	r6, sp
	mov	r0, r6
	bl	memset(PLT)
	ldr	r1, .L41
	mov	r0, r5
.LPIC10:
	add	r1, pc
	bl	fopen(PLT)
	cbz	r0, .L40
	mov	r2, r0
	movs	r1, #64
	mov	r4, r0
	mov	r0, r6
	bl	fgets(PLT)
	mov	r0, r4
	bl	fclose(PLT)
	ldr	r0, .L41+4
	mov	r2, r6
	mov	r1, r5
.LPIC11:
	add	r0, pc
	bl	printf(PLT)
.L36:
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, pc}
.L40:
	mov	r1, #-1
	mov	r0, r5
	bl	tell(PLT)
	b	.L36
.L42:
	.align	2
.L41:
	.word	.LC20-(.LPIC10+4)
	.word	.LC21-(.LPIC11+4)
	.size	get, .-get
	.section	.rodata.str1.4
	.align	2
.LC22:
	.ascii	"%s -> %.*s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	target, %function
target:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	movs	r2, #64
	mov	r4, r0
	sub	sp, sp, #68
	mov	r5, sp
	mov	r1, r5
	bl	readlink(PLT)
	subs	r2, r0, #0
	blt	.L47
	ldr	r0, .L48
	mov	r3, r5
	mov	r1, r4
.LPIC12:
	add	r0, pc
	bl	printf(PLT)
.L43:
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, pc}
.L47:
	mov	r1, #-1
	mov	r0, r4
	bl	tell(PLT)
	b	.L43
.L49:
	.align	2
.L48:
	.word	.LC22-(.LPIC12+4)
	.size	target, .-target
	.section	.rodata.str1.4
	.align	2
.LC24:
	.ascii	"first\000"
	.align	2
.LC25:
	.ascii	"one\000"
	.align	2
.LC26:
	.ascii	"two\000"
	.align	2
.LC27:
	.ascii	"link\000"
	.align	2
.LC28:
	.ascii	"link again\000"
	.align	2
.LC29:
	.ascii	"second\000"
	.align	2
.LC30:
	.ascii	"unlink\000"
	.align	2
.LC31:
	.ascii	"three\000"
	.align	2
.LC32:
	.ascii	"link gone\000"
	.align	2
.LC33:
	.ascii	"dir\000"
	.align	2
.LC34:
	.ascii	"other\000"
	.align	2
.LC35:
	.ascii	"link a folder\000"
	.align	2
.LC36:
	.ascii	"dir/inner\000"
	.align	2
.LC37:
	.ascii	"link into\000"
	.align	2
.LC38:
	.ascii	"rename onto itself\000"
	.align	2
.LC39:
	.ascii	"soft\000"
	.align	2
.LC40:
	.ascii	"symlink\000"
	.align	2
.LC41:
	.ascii	"symlink again\000"
	.align	2
.LC42:
	.ascii	"empty\000"
	.align	2
.LC43:
	.ascii	"symlink nothing\000"
	.align	2
.LC44:
	.ascii	"way\000"
	.align	2
.LC45:
	.ascii	"symlink folder\000"
	.align	2
.LC46:
	.ascii	"dir/up\000"
	.align	2
.LC47:
	.ascii	"../way/./inner\000"
	.align	2
.LC48:
	.ascii	"symlink up\000"
	.align	2
.LC49:
	.ascii	"round\000"
	.align	2
.LC50:
	.ascii	"symlink round\000"
	.align	2
.LC51:
	.ascii	"nowhere\000"
	.align	2
.LC52:
	.ascii	"made\000"
	.align	2
.LC53:
	.ascii	"symlink nowhere\000"
	.align	2
.LC54:
	.ascii	"way/\000"
	.align	2
.LC55:
	.ascii	"way/inner\000"
	.align	2
.LC56:
	.ascii	"way/up\000"
	.align	2
.LC57:
	.ascii	"none\000"
	.align	2
.LC58:
	.ascii	"readlink short\000"
	.align	2
.LC59:
	.ascii	"readlink none\000"
	.align	2
.LC60:
	.ascii	"way/../soft\000"
	.align	2
.LC61:
	.ascii	"two/\000"
	.align	2
.LC62:
	.ascii	"two/.\000"
	.align	2
.LC63:
	.ascii	"/\000"
	.align	2
.LC64:
	.ascii	"//tmp/../\000"
	.align	2
.LC65:
	.ascii	"way//\000"
	.align	2
.LC66:
	.ascii	"none/..\000"
	.align	2
.LC67:
	.ascii	"third\000"
	.align	2
.LC68:
	.ascii	"exclusive\000"
	.align	2
.LC69:
	.ascii	"through\000"
	.align	2
.LC70:
	.ascii	"open link itself\000"
	.align	2
.LC71:
	.ascii	"open link as folder\000"
	.align	2
.LC72:
	.ascii	"mkdir on a link\000"
	.align	2
.LC73:
	.ascii	"rmdir a link\000"
	.align	2
.LC74:
	.ascii	"rmdir through\000"
	.align	2
.LC75:
	.ascii	"unlink through\000"
	.align	2
.LC76:
	.ascii	"way/moved\000"
	.align	2
.LC77:
	.ascii	"rename a link\000"
	.align	2
.LC78:
	.ascii	"dir/moved\000"
	.align	2
.LC79:
	.ascii	"copy\000"
	.align	2
.LC80:
	.ascii	"hard link to a link\000"
	.align	2
.LC81:
	.ascii	"real\000"
	.align	2
.LC82:
	.ascii	"hard link through\000"
	.align	2
.LC83:
	.ascii	"chdir\000"
	.align	2
.LC84:
	.ascii	".\000"
	.align	2
.LC85:
	.ascii	"%s %d\012\000"
	.align	2
.LC1:
	.ascii	"moved\000"
	.align	2
.LC86:
	.ascii	"readlinkat\000"
	.align	2
.LC0:
	.ascii	"more\000"
	.align	2
.LC2:
	.ascii	"up\000"
	.align	2
.LC87:
	.ascii	"symlinkat\000"
	.align	2
.LC23:
	.ascii	"/tmp/linksXXXXXX\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 104
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, #-1
	ldr	r7, .L67
	sub	sp, sp, #116
.LPIC137:
	add	r7, pc
.L51:
	mov	r0, r4
	adds	r4, r4, #1
	bl	strerror(PLT)
	bl	puts(PLT)
	cmp	r4, #136
	bne	.L51
	ldr	r6, .L67+4
	movw	r3, #11822
	movt	r3, 46
	str	r3, [sp, #36]
.LPIC13:
	add	r6, pc
	add	r5, sp, #44
	mov	r4, r5
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	mov	r0, r4
	ldr	r3, [r6]
	strb	r3, [r5]
	bl	mkdtemp(PLT)
	cmp	r0, #0
	beq	.L54
	mov	r0, r4
	bl	chdir(PLT)
	cmp	r0, #0
	blt	.L54
	ldr	r0, .L67+8
	mov	r1, #4096
.LPIC14:
	add	r0, pc
	bl	getcwd(PLT)
	cmp	r0, #0
	beq	.L54
	ldr	r6, .L67+12
	ldr	r1, .L67+16
	ldr	r5, .L67+20
.LPIC16:
	add	r6, pc
	mov	r0, r6
.LPIC15:
	add	r1, pc
.LPIC17:
	add	r5, pc
	bl	put(PLT)
	mov	r1, r5
	mov	r0, r6
	bl	link(PLT)
	mov	r1, r0
	ldr	r0, .L67+24
	ldr	r8, .L67+28
.LPIC19:
	add	r0, pc
	ldr	r9, .L67+32
	bl	tell(PLT)
	mov	r1, r5
	mov	r0, r6
.LPIC34:
	add	r8, pc
	bl	link(PLT)
	mov	r1, r0
	ldr	r0, .L67+36
.LPIC54:
	add	r9, pc
	ldr	r10, .L67+40
.LPIC22:
	add	r0, pc
	ldr	fp, .L67+44
	bl	tell(PLT)
	mov	r0, r6
	bl	kind(PLT)
	ldr	r1, .L67+48
	mov	r0, r5
.LPIC57:
	add	r10, pc
.LPIC24:
	add	r1, pc
.LPIC60:
	add	fp, pc
	bl	put(PLT)
	mov	r0, r6
	bl	get(PLT)
	mov	r0, r6
	bl	unlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+52
.LPIC28:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r5
	bl	kind(PLT)
	mov	r0, r5
	bl	get(PLT)
	ldr	r1, .L67+56
	mov	r0, r6
	ldr	r6, .L67+60
.LPIC31:
	add	r1, pc
	bl	link(PLT)
	mov	r1, r0
	ldr	r0, .L67+64
.LPIC38:
	add	r6, pc
.LPIC33:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r8
	movw	r1, #493
	bl	mkdir(PLT)
	ldr	r1, .L67+68
	mov	r0, r8
.LPIC35:
	add	r1, pc
	bl	link(PLT)
	mov	r1, r0
	ldr	r0, .L67+72
.LPIC37:
	add	r0, pc
	bl	tell(PLT)
	mvn	r2, #99
	mov	r0, r2
	mov	r1, r5
	movs	r3, #0
	str	r3, [sp]
	mov	r3, r6
	bl	linkat(PLT)
	mov	r1, r0
	ldr	r0, .L67+76
.LPIC40:
	add	r0, pc
	bl	tell(PLT)
	mov	r1, r6
	mov	r0, r5
	ldr	r6, .L67+80
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L67+84
.LPIC45:
	add	r6, pc
.LPIC43:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r5
	bl	kind(PLT)
	mov	r1, r6
	mov	r0, r5
	bl	symlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+88
.LPIC47:
	add	r0, pc
	bl	tell(PLT)
	mov	r1, r6
	mov	r0, r5
	bl	symlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+92
.LPIC50:
	add	r0, pc
	bl	tell(PLT)
	ldr	r3, .L67+96
	ldr	r1, .L67+100
.LPIC52:
	add	r3, pc
	str	r3, [sp, #20]
	mov	r0, r3
.LPIC51:
	add	r1, pc
	bl	symlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+104
.LPIC53:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r8
	mov	r1, r9
	ldr	r8, .L67+108
	bl	symlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+112
.LPIC63:
	add	r8, pc
.LPIC56:
	add	r0, pc
	bl	tell(PLT)
	ldr	r0, .L67+116
	mov	r1, r10
.LPIC58:
	add	r0, pc
	bl	symlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+120
.LPIC59:
	add	r0, pc
	bl	tell(PLT)
	mov	r1, fp
	mov	r0, fp
	bl	symlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+124
.LPIC62:
	add	r0, pc
	bl	tell(PLT)
	ldr	r3, .L67+128
	mov	r1, r8
.LPIC64:
	add	r3, pc
	str	r3, [sp, #28]
	mov	r0, r3
	bl	symlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+132
.LPIC65:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r6
	bl	kind(PLT)
	mov	r0, r9
	bl	kind(PLT)
	ldr	r3, .L67+136
.LPIC68:
	add	r3, pc
	str	r3, [sp, #16]
	mov	r0, r3
	bl	kind(PLT)
	mov	r0, r10
	bl	kind(PLT)
	mov	r0, fp
	bl	kind(PLT)
	mov	r0, r8
	bl	kind(PLT)
	mov	r0, r6
	bl	get(PLT)
	ldr	r0, .L67+140
.LPIC73:
	add	r0, pc
	bl	get(PLT)
	ldr	r2, .L67+144
.LPIC74:
	add	r2, pc
	str	r2, [sp, #24]
	mov	r0, r2
	bl	get(PLT)
	mov	r0, fp
	bl	get(PLT)
	mov	r0, r8
	bl	get(PLT)
	mov	r0, r6
	bl	target(PLT)
	mov	r0, r9
	bl	target(PLT)
	mov	r0, r10
	bl	target(PLT)
	mov	r0, r5
	bl	target(PLT)
	ldr	r0, [sp, #16]
	bl	target(PLT)
	ldr	r0, .L67+148
.LPIC82:
	add	r0, pc
	bl	target(PLT)
	movs	r2, #3
	add	r1, sp, #36
	mov	r0, r10
	str	r1, [sp, #12]
	bl	readlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+152
.LPIC84:
	add	r0, pc
	bl	tell(PLT)
	ldr	r0, [sp, #12]
	bl	puts(PLT)
	movs	r2, #0
	ldr	r1, [sp, #12]
	mov	r0, r10
	bl	readlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+156
.LPIC86:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r6
	bl	where(PLT)
	ldr	r0, [sp, #24]
	bl	where(PLT)
	ldr	r0, .L67+160
.LPIC89:
	add	r0, pc
	bl	where(PLT)
	mov	r0, fp
	bl	where(PLT)
	mov	r0, r8
	bl	where(PLT)
	ldr	r0, .L67+164
.LPIC92:
	add	r0, pc
	bl	where(PLT)
	ldr	r0, .L67+168
.LPIC93:
	add	r0, pc
	bl	where(PLT)
	ldr	r0, .L67+172
.LPIC94:
	add	r0, pc
	bl	where(PLT)
	ldr	r0, .L67+176
.LPIC95:
	add	r0, pc
	bl	where(PLT)
	ldr	r0, [sp, #20]
	bl	where(PLT)
	ldr	r0, .L67+180
.LPIC97:
	add	r0, pc
	bl	where(PLT)
	ldr	r0, .L67+184
.LPIC98:
	add	r0, pc
	bl	where(PLT)
	ldr	r1, .L67+188
	mov	r0, r6
.LPIC99:
	add	r1, pc
	bl	put(PLT)
	mov	r0, r5
	bl	get(PLT)
	mov	r2, #420
	movs	r1, #193
	mov	r0, r8
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L67+192
.LPIC103:
	add	r0, pc
	bl	tell(PLT)
	ldr	r1, .L67+196
	mov	r0, r8
.LPIC104:
	add	r1, pc
	bl	put(PLT)
	ldr	r3, [sp, #28]
	mov	r0, r3
	bl	get(PLT)
	mov	r1, #32768
	mov	r0, r6
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L67+200
.LPIC108:
	add	r0, pc
	bl	tell(PLT)
	mov	r1, #49152
	mov	r0, r9
	bl	open(PLT)
	mov	r1, r0
	ldr	r0, .L67+204
.LPIC110:
	add	r0, pc
	bl	tell(PLT)
	movw	r1, #493
	mov	r0, r9
	bl	mkdir(PLT)
	mov	r1, r0
	ldr	r0, .L67+208
.LPIC112:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r9
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L67+212
.LPIC114:
	add	r0, pc
	bl	tell(PLT)
	ldr	r5, [sp, #16]
	mov	r0, r5
	bl	rmdir(PLT)
	mov	r1, r0
	ldr	r0, .L67+216
.LPIC116:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r5
	bl	unlink(PLT)
	mov	r1, r0
	ldr	r0, .L67+220
	ldr	r5, .L67+224
.LPIC118:
	add	r0, pc
	bl	tell(PLT)
	ldr	r1, .L67+228
	mov	r0, r6
.LPIC122:
	add	r5, pc
.LPIC119:
	add	r1, pc
	bl	rename(PLT)
	mov	r1, r0
	ldr	r0, .L67+232
.LPIC121:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r5
	bl	target(PLT)
	mov	r0, r5
	ldr	r5, .L67+236
	bl	get(PLT)
	mov	r0, r9
.LPIC124:
	add	r5, pc
	mov	r1, r5
	bl	link(PLT)
	mov	r1, r0
	ldr	r0, .L67+240
.LPIC126:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r5
	bl	target(PLT)
	mov	r0, r5
	ldr	r5, .L67+244
	bl	kind(PLT)
	mvn	r2, #99
	mov	r1, r8
.LPIC129:
	add	r5, pc
	mov	r0, r2
	mov	r3, #1024
	str	r3, [sp]
	mov	r3, r5
	bl	linkat(PLT)
	mov	r1, r0
	ldr	r0, .L67+248
.LPIC131:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r5
	bl	kind(PLT)
	mov	r0, r9
	bl	chdir(PLT)
	ldr	r5, .L67+252
	mov	r1, r0
	ldr	r0, .L67+256
.LPIC135:
	add	r5, pc
.LPIC134:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r5
	bl	where(PLT)
	mov	r0, r5
	bl	opendir(PLT)
	ldr	r3, .L67+260
	mov	r6, r0
	movs	r2, #0
	mov	r0, r5
	add	r1, sp, #40
	ldr	r3, [r7, r3]
	str	r3, [sp, #16]
	bl	scandir64(PLT)
	subs	r7, r0, #0
	ble	.L55
	ldr	r8, .L67+264
	movs	r5, #0
.LPIC139:
	add	r8, pc
.L56:
	ldr	r3, [sp, #40]
	mov	r0, r8
	ldr	r3, [r3, r5, lsl #2]
	adds	r5, r5, #1
	add	r1, r3, #19
	ldrb	r2, [r3, #18]	@ zero_extendqisi2
	bl	printf(PLT)
	cmp	r7, r5
	bne	.L56
.L55:
	mov	r0, r6
	ldr	r5, .L67+268
	bl	dirfd(PLT)
	ldr	r1, .L67+272
	movs	r3, #3
	ldr	r2, [sp, #12]
.LPIC140:
	add	r1, pc
.LPIC142:
	add	r5, pc
	bl	readlinkat(PLT)
	mov	r1, r0
	ldr	r0, .L67+276
	add	r7, sp, #108
.LPIC141:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r6
	bl	dirfd(PLT)
	mov	r1, r0
	ldr	r0, .L67+280
	mov	r2, r5
.LPIC143:
	add	r0, pc
	bl	symlinkat(PLT)
	mov	r1, r0
	ldr	r0, .L67+284
.LPIC144:
	add	r0, pc
	bl	tell(PLT)
	mov	r0, r5
	bl	target(PLT)
	mov	r0, r6
	bl	closedir(PLT)
	ldr	ip, .L67+288
	add	r6, sp, #64
	add	r5, sp, #60
.LPIC146:
	add	ip, pc
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r6!, {r0, r1, r2, r3}
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r6!, {r0, r1, r2, r3}
	ldm	ip, {r0, r1, r2, r3}
	stm	r6, {r0, r1, r2, r3}
	b	.L58
.L57:
	cmp	r5, r7
	beq	.L66
.L58:
	ldr	r6, [r5, #4]!
	mov	r0, r6
	bl	remove(PLT)
	cmp	r0, #0
	bge	.L57
	mov	r1, #-1
	mov	r0, r6
	bl	tell(PLT)
	cmp	r5, r7
	bne	.L58
.L66:
	mov	r0, r4
	bl	rmdir(PLT)
	lsrs	r0, r0, #31
	b	.L50
.L54:
	movs	r0, #1
.L50:
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L68:
	.align	2
.L67:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC137+4)
	.word	.LC23-(.LPIC13+4)
	.word	base-(.LPIC14+4)
	.word	.LC25-(.LPIC16+4)
	.word	.LC24-(.LPIC15+4)
	.word	.LC26-(.LPIC17+4)
	.word	.LC27-(.LPIC19+4)
	.word	.LC33-(.LPIC34+4)
	.word	.LC44-(.LPIC54+4)
	.word	.LC28-(.LPIC22+4)
	.word	.LC46-(.LPIC57+4)
	.word	.LC49-(.LPIC60+4)
	.word	.LC29-(.LPIC24+4)
	.word	.LC30-(.LPIC28+4)
	.word	.LC31-(.LPIC31+4)
	.word	.LC36-(.LPIC38+4)
	.word	.LC32-(.LPIC33+4)
	.word	.LC34-(.LPIC35+4)
	.word	.LC35-(.LPIC37+4)
	.word	.LC37-(.LPIC40+4)
	.word	.LC39-(.LPIC45+4)
	.word	.LC38-(.LPIC43+4)
	.word	.LC40-(.LPIC47+4)
	.word	.LC41-(.LPIC50+4)
	.word	.LC13-(.LPIC52+4)
	.word	.LC42-(.LPIC51+4)
	.word	.LC43-(.LPIC53+4)
	.word	.LC51-(.LPIC63+4)
	.word	.LC45-(.LPIC56+4)
	.word	.LC47-(.LPIC58+4)
	.word	.LC48-(.LPIC59+4)
	.word	.LC50-(.LPIC62+4)
	.word	.LC52-(.LPIC64+4)
	.word	.LC53-(.LPIC65+4)
	.word	.LC54-(.LPIC68+4)
	.word	.LC55-(.LPIC73+4)
	.word	.LC56-(.LPIC74+4)
	.word	.LC57-(.LPIC82+4)
	.word	.LC58-(.LPIC84+4)
	.word	.LC59-(.LPIC86+4)
	.word	.LC60-(.LPIC89+4)
	.word	.LC61-(.LPIC92+4)
	.word	.LC62-(.LPIC93+4)
	.word	.LC63-(.LPIC94+4)
	.word	.LC64-(.LPIC95+4)
	.word	.LC65-(.LPIC97+4)
	.word	.LC66-(.LPIC98+4)
	.word	.LC67-(.LPIC99+4)
	.word	.LC68-(.LPIC103+4)
	.word	.LC69-(.LPIC104+4)
	.word	.LC70-(.LPIC108+4)
	.word	.LC71-(.LPIC110+4)
	.word	.LC72-(.LPIC112+4)
	.word	.LC73-(.LPIC114+4)
	.word	.LC74-(.LPIC116+4)
	.word	.LC75-(.LPIC118+4)
	.word	.LC78-(.LPIC122+4)
	.word	.LC76-(.LPIC119+4)
	.word	.LC77-(.LPIC121+4)
	.word	.LC79-(.LPIC124+4)
	.word	.LC80-(.LPIC126+4)
	.word	.LC81-(.LPIC129+4)
	.word	.LC82-(.LPIC131+4)
	.word	.LC84-(.LPIC135+4)
	.word	.LC83-(.LPIC134+4)
	.word	alphasort64(GOT)
	.word	.LC85-(.LPIC139+4)
	.word	.LC0-(.LPIC142+4)
	.word	.LC1-(.LPIC140+4)
	.word	.LC86-(.LPIC141+4)
	.word	.LC2-(.LPIC143+4)
	.word	.LC87-(.LPIC144+4)
	.word	.LANCHOR0-(.LPIC146+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"inner\000"
	.align	2
.LC4:
	.ascii	"../way\000"
	.align	2
.LC5:
	.ascii	"../copy\000"
	.align	2
.LC6:
	.ascii	"../nowhere\000"
	.align	2
.LC7:
	.ascii	"../made\000"
	.align	2
.LC8:
	.ascii	"../real\000"
	.align	2
.LC9:
	.ascii	"../round\000"
	.align	2
.LC10:
	.ascii	"../two\000"
	.align	2
.LC11:
	.ascii	"../dir\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
.LC88:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.bss
	.align	2
	.type	base, %object
	.size	base, 4096
base:
	.space	4096
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
