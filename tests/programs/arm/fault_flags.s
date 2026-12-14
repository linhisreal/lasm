	.arch armv7-a
	.fpu vfpv3-d16
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 1
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"flags.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	look, %function
look:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r2, #96]
	ldr	r0, .L3
.LPIC0:
	add	r0, pc, r0
	str	r3, [r0], #8
	mov	r1, #1
	bl	__longjmp_chk(PLT)
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+8)
	.size	look, .-look
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"adds\000"
	.align	2
.LC1:
	.ascii	"%-10s %x\012\000"
	.align	2
.LC2:
	.ascii	"adds carry\000"
	.align	2
.LC3:
	.ascii	"subs\000"
	.align	2
.LC4:
	.ascii	"cmp\000"
	.align	2
.LC5:
	.ascii	"movs\000"
	.align	2
.LC6:
	.ascii	"ands\000"
	.align	2
.LC7:
	.ascii	"adcs\000"
	.align	2
.LC8:
	.ascii	"muls\000"
	.align	2
.LC9:
	.ascii	"qadd\000"
	.align	2
.LC10:
	.ascii	"msr q\000"
	.align	2
.LC11:
	.ascii	"uadd8\000"
	.align	2
.LC12:
	.ascii	"sadd16\000"
	.align	2
.LC13:
	.ascii	"keeps\000"
	.align	2
.LC14:
	.ascii	"mode\000"
	.text
	.align	2
	.syntax unified
	.arm
	.type	all, %function
all:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r1, #1
	ldr	r0, .L22
.LPIC2:
	add	r0, pc, r0
	add	r0, r0, #8
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L7
	.syntax divided
@ 95 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
adds r1, r1, r2
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L7:
	.syntax divided
@ 95 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+4
.LPIC3:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+8
.LPIC4:
	add	r2, pc, r2
	ldr	r1, .L22+12
.LPIC5:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L8
	.syntax divided
@ 96 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
adds r1, r3, r2
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L8:
	.syntax divided
@ 96 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+16
.LPIC7:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+20
.LPIC8:
	add	r2, pc, r2
	ldr	r1, .L22+24
.LPIC9:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L9
	.syntax divided
@ 97 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
subs r1, r1, r3
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L9:
	.syntax divided
@ 97 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+28
.LPIC11:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+32
.LPIC12:
	add	r2, pc, r2
	ldr	r1, .L22+36
.LPIC13:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L10
	.syntax divided
@ 98 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
cmp r2, r3
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L10:
	.syntax divided
@ 98 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+40
.LPIC15:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+44
.LPIC16:
	add	r2, pc, r2
	ldr	r1, .L22+48
.LPIC17:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L11
	.syntax divided
@ 99 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
adds r1, r1, r2
 movs r1, r3, lsl #1
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L11:
	.syntax divided
@ 99 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+52
.LPIC19:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+56
.LPIC20:
	add	r2, pc, r2
	ldr	r1, .L22+60
.LPIC21:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L12
	.syntax divided
@ 100 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
cmp r2, r2
 ands r1, r1, r2
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L12:
	.syntax divided
@ 100 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+64
.LPIC23:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+68
.LPIC24:
	add	r2, pc, r2
	ldr	r1, .L22+72
.LPIC25:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L13
	.syntax divided
@ 101 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
cmp r2, r2
 adcs r1, r1, r3
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L13:
	.syntax divided
@ 101 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+76
.LPIC27:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+80
.LPIC28:
	add	r2, pc, r2
	ldr	r1, .L22+84
.LPIC29:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L14
	.syntax divided
@ 102 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
muls r1, r3, r1
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L14:
	.syntax divided
@ 102 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+88
.LPIC31:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-1073741824
	ldr	r2, .L22+92
.LPIC32:
	add	r2, pc, r2
	ldr	r1, .L22+96
.LPIC33:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L15
	.syntax divided
@ 103 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
cmp r2, r2
 qadd r1, r1, r2
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L15:
	.syntax divided
@ 103 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+100
.LPIC35:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+104
.LPIC36:
	add	r2, pc, r2
	ldr	r1, .L22+108
.LPIC37:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L16
	.syntax divided
@ 104 "flags.c" 1
	mov r1, #0
 msr APSR_nzcvq, r1
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L16:
	.syntax divided
@ 104 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+112
.LPIC39:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+116
.LPIC40:
	add	r2, pc, r2
	ldr	r1, .L22+120
.LPIC41:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L17
	.syntax divided
@ 105 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
uadd8 r1, r3, r2
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L17:
	.syntax divided
@ 105 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+124
.LPIC43:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #983040
	ldr	r2, .L22+128
.LPIC44:
	add	r2, pc, r2
	ldr	r1, .L22+132
.LPIC45:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L18
	.syntax divided
@ 106 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
sadd16 r1, r3, r2
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L18:
	.syntax divided
@ 106 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+136
.LPIC47:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #983040
	ldr	r2, .L22+140
.LPIC48:
	add	r2, pc, r2
	ldr	r1, .L22+144
.LPIC49:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L19
	.syntax divided
@ 107 "flags.c" 1
	mvn r1, #0x80000000
 mov r2, #1
 mvn r3, #0
cmp r1, r2
 add r1, r1, r2
 b 1f
 1:
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L19:
	.syntax divided
@ 107 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r4, .L22+148
.LPIC51:
	add	r4, pc, r4
	ldr	r3, [r4], #8
	and	r3, r3, #-134217728
	ldr	r2, .L22+152
.LPIC52:
	add	r2, pc, r2
	ldr	r1, .L22+156
.LPIC53:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, #1
	mov	r0, r4
	bl	__sigsetjmp(PLT)
	cmp	r0, #0
	bne	.L20
	.syntax divided
@ 108 "flags.c" 1
	nop
 mov r4, #16
 ldr r4, [r4]
@ 0 "" 2
	.arm
	.syntax unified
.L20:
	.syntax divided
@ 108 "flags.c" 1
	nop
@ 0 "" 2
	.arm
	.syntax unified
	ldr	r3, .L22+160
.LPIC55:
	add	r3, pc, r3
	ldr	r3, [r3]
	and	r3, r3, #63
	ldr	r2, .L22+164
.LPIC56:
	add	r2, pc, r2
	ldr	r1, .L22+168
.LPIC57:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	pop	{r4, pc}
.L23:
	.align	2
.L22:
	.word	.LANCHOR0-(.LPIC2+8)
	.word	.LANCHOR0-(.LPIC3+8)
	.word	.LC0-(.LPIC4+8)
	.word	.LC1-(.LPIC5+8)
	.word	.LANCHOR0-(.LPIC7+8)
	.word	.LC2-(.LPIC8+8)
	.word	.LC1-(.LPIC9+8)
	.word	.LANCHOR0-(.LPIC11+8)
	.word	.LC3-(.LPIC12+8)
	.word	.LC1-(.LPIC13+8)
	.word	.LANCHOR0-(.LPIC15+8)
	.word	.LC4-(.LPIC16+8)
	.word	.LC1-(.LPIC17+8)
	.word	.LANCHOR0-(.LPIC19+8)
	.word	.LC5-(.LPIC20+8)
	.word	.LC1-(.LPIC21+8)
	.word	.LANCHOR0-(.LPIC23+8)
	.word	.LC6-(.LPIC24+8)
	.word	.LC1-(.LPIC25+8)
	.word	.LANCHOR0-(.LPIC27+8)
	.word	.LC7-(.LPIC28+8)
	.word	.LC1-(.LPIC29+8)
	.word	.LANCHOR0-(.LPIC31+8)
	.word	.LC8-(.LPIC32+8)
	.word	.LC1-(.LPIC33+8)
	.word	.LANCHOR0-(.LPIC35+8)
	.word	.LC9-(.LPIC36+8)
	.word	.LC1-(.LPIC37+8)
	.word	.LANCHOR0-(.LPIC39+8)
	.word	.LC10-(.LPIC40+8)
	.word	.LC1-(.LPIC41+8)
	.word	.LANCHOR0-(.LPIC43+8)
	.word	.LC11-(.LPIC44+8)
	.word	.LC1-(.LPIC45+8)
	.word	.LANCHOR0-(.LPIC47+8)
	.word	.LC12-(.LPIC48+8)
	.word	.LC1-(.LPIC49+8)
	.word	.LANCHOR0-(.LPIC51+8)
	.word	.LC13-(.LPIC52+8)
	.word	.LC1-(.LPIC53+8)
	.word	.LANCHOR0-(.LPIC55+8)
	.word	.LC14-(.LPIC56+8)
	.word	.LC1-(.LPIC57+8)
	.size	all, .-all
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 144
	@ frame_needed = 0, uses_anonymous_args = 0
	str	lr, [sp, #-4]!
	sub	sp, sp, #148
	mov	r2, #136
	mov	r1, #0
	add	r0, sp, #8
	bl	memset(PLT)
	ldr	r3, .L26
.LPIC58:
	add	r3, pc, r3
	str	r3, [sp, #4]
	mov	r3, #4
	str	r3, [sp, #136]
	mov	r2, #0
	add	r1, sp, r3
	mov	r0, #11
	bl	sigaction(PLT)
	bl	all(PLT)
	mov	r0, #0
	add	sp, sp, #148
	@ sp needed
	ldr	pc, [sp], #4
.L27:
	.align	2
.L26:
	.word	look-(.LPIC58+8)
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	seen, %object
	.size	seen, 4
seen:
	.space	4
	.space	4
	.type	back, %object
	.size	back, 392
back:
	.space	392
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
