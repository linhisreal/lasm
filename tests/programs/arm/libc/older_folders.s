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
	.file	"older_folders.cpp"
	.text
	.syntax unified
	.globl _ZSt21ios_base_library_initv
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"basic_string::_S_create\000"
	.thumb
	.syntax unified
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0, %function
_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0:
	.fnstart
.LFB15183:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movw	r3, #65532
	movt	r3, 16383
	cmp	r0, r3
	push	{r4, lr}
	.save {r4, lr}
	bhi	.L9
	mov	r4, r0
	cmp	r0, r1
	bls	.L7
	lsls	r2, r1, #1
	cmp	r0, r2
	it	cc
	movcc	r4, r2
	add	r2, r4, #29
	cmp	r2, #4096
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	cmp	r1, r4
	it	cs
	movcs	r0, #0
	cbz	r0, .L7
	add	r4, r4, #4096
	ubfx	r2, r2, #0, #12
	subs	r4, r4, r2
	cmp	r4, r3
	it	cs
	movcs	r4, r3
.L7:
	add	r0, r4, #13
	bl	_Znwj(PLT)
	movs	r2, #0
	strd	r4, r2, [r0, #4]
	pop	{r4, pc}
.L9:
	ldr	r0, .L10
.LPIC0:
	add	r0, pc
	bl	_ZSt20__throw_length_errorPKc(PLT)
.L11:
	.align	2
.L10:
	.word	.LC0-(.LPIC0+4)
	.fnend
	.size	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0, .-_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0
	.section	.text.unlikely,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0, %function
_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0:
	.fnstart
.LFB15185:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L25
	ldr	r2, .L25+4
.LPIC1:
	add	r3, pc
	ldr	r2, [r3, r2]
	cmp	r0, r2
	beq	.L20
	ldr	r2, .L25+8
	ldr	r3, [r3, r2]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbnz	r3, .L24
	add	r2, r0, #8
	push	{r4}
	dmb	ish
.L18:
	ldrex	r3, [r2]
	subs	r1, r3, #1
	strex	r4, r1, [r2]
	cmp	r4, #0
	bne	.L18
	cmp	r3, #0
	dmb	ish
	bgt	.L12
	ldr	r1, [r0, #4]
	ldr	r4, [sp], #4
	adds	r1, r1, #13
	b	_ZdlPvj(PLT)
.L12:
	ldr	r4, [sp], #4
	bx	lr
.L24:
	ldr	r3, [r0, #8]
	subs	r2, r3, #1
	cmp	r3, #0
	str	r2, [r0, #8]
	bgt	.L20
	ldr	r1, [r0, #4]
	adds	r1, r1, #13
	b	_ZdlPvj(PLT)
.L20:
	bx	lr
.L26:
	.align	2
.L25:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC1+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0, .-_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0, %function
_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0:
	.fnstart
.LFB15188:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	subs	r4, r4, r0
	mov	r6, r0
	movs	r1, #0
	mov	r0, r4
	ldr	r7, .L37
	bl	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0(PLT)
	cmp	r4, #1
.LPIC2:
	add	r7, pc
	mov	r5, r0
	add	r3, r0, #12
	itt	eq
	ldrbeq	r2, [r6]	@ zero_extendqisi2
	strbeq	r2, [r0, #12]
	beq	.L29
	cbnz	r4, .L35
.L29:
	ldr	r2, .L37+4
	ldr	r2, [r7, r2]
	cmp	r5, r2
	bne	.L36
.L27:
	mov	r0, r3
	pop	{r3, r4, r5, r6, r7, pc}
.L35:
	mov	r2, r4
	mov	r0, r3
	mov	r1, r6
	bl	memcpy(PLT)
	ldr	r2, .L37+4
	mov	r3, r0
	ldr	r2, [r7, r2]
	cmp	r5, r2
	beq	.L27
.L36:
	adds	r1, r5, r4
	movs	r2, #0
	str	r4, [r5]
	mov	r0, r3
	str	r2, [r5, #8]
	strb	r2, [r1, #12]
	pop	{r3, r4, r5, r6, r7, pc}
.L38:
	.align	2
.L37:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.fnend
	.size	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0, .-_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs4_Rep8_M_cloneERKSaIcEj.isra.0, %function
_ZNSs4_Rep8_M_cloneERKSaIcEj.isra.0:
	.fnstart
.LFB15190:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r2, r1
	ldr	r6, .L47
	add	r0, r0, r2
	ldr	r1, [r4, #4]
	bl	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0(PLT)
	ldr	r2, [r4]
.LPIC3:
	add	r6, pc
	mov	r5, r0
	add	r3, r0, #12
	cbz	r2, .L41
	cmp	r2, #1
	beq	.L45
	mov	r0, r3
	add	r1, r4, #12
	bl	memcpy(PLT)
	ldr	r2, [r4]
	mov	r3, r0
.L41:
	ldr	r1, .L47+4
	ldr	r1, [r6, r1]
	cmp	r5, r1
	bne	.L46
.L39:
	mov	r0, r3
	pop	{r4, r5, r6, pc}
.L45:
	ldr	r1, .L47+4
	ldrb	r2, [r4, #12]	@ zero_extendqisi2
	strb	r2, [r0, #12]
	ldr	r1, [r6, r1]
	ldr	r2, [r4]
	cmp	r5, r1
	beq	.L39
.L46:
	adds	r0, r5, r2
	movs	r1, #0
	str	r2, [r5]
	str	r1, [r5, #8]
	strb	r1, [r0, #12]
	mov	r0, r3
	pop	{r4, r5, r6, pc}
.L48:
	.align	2
.L47:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC3+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.fnend
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEj.isra.0, .-_ZNSs4_Rep8_M_cloneERKSaIcEj.isra.0
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0, %function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0:
	.fnstart
.LFB15191:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r10, .L181
	sub	sp, sp, #20
.LPIC4:
	add	r10, pc
	cmp	r0, #0
	beq	.L49
	ldr	r3, .L181+4
	mov	r4, r0
	ldr	fp, [r10, r3]
.L112:
	ldr	r6, [r4, #12]
	cmp	r6, #0
	beq	.L51
.L106:
	ldr	r7, [r6, #12]
	cmp	r7, #0
	beq	.L52
	str	r6, [sp, #12]
	mov	r6, r4
.L100:
	ldr	r5, [r7, #12]
	cmp	r5, #0
	beq	.L53
	mov	r8, r7
	mov	r7, r6
.L94:
	ldr	r4, [r5, #12]
	mov	r9, r8
	cmp	r4, #0
	beq	.L54
.L88:
	ldr	r6, [r4, #12]
	cmp	r6, #0
	beq	.L55
	mov	r8, r5
	str	r4, [sp]
.L82:
	ldr	r4, [r6, #12]
	cmp	r4, #0
	beq	.L56
	mov	r3, r4
	mov	r4, r9
	mov	r9, r8
	mov	r8, r3
.L76:
	ldr	r5, [r8, #12]
	cmp	r5, #0
	beq	.L57
	str	r4, [sp, #4]
.L70:
	ldr	r4, [r5, #12]
	cbz	r4, .L58
.L64:
	ldr	r0, [r4, #12]
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0(PLT)
	mov	r3, r4
	str	r4, [sp, #8]
	ldr	r4, [r4, #8]
	ldr	r3, [r3, #16]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L166
.L60:
	ldr	r0, [sp, #8]
	movs	r1, #20
	bl	_ZdlPvj(PLT)
	cmp	r4, #0
	bne	.L64
.L58:
	ldr	r3, [r5, #16]
	ldr	r4, [r5, #8]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L167
.L66:
	movs	r1, #20
	mov	r0, r5
	bl	_ZdlPvj(PLT)
	cbz	r4, .L168
	mov	r5, r4
	b	.L70
.L174:
	ldr	r4, [sp]
	mov	r5, r8
.L55:
	ldr	r3, [r4, #16]
	ldr	r6, [r4, #8]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L169
.L84:
	movs	r1, #20
	mov	r0, r4
	bl	_ZdlPvj(PLT)
	cmp	r6, #0
	beq	.L170
	mov	r4, r6
	b	.L88
.L168:
	ldr	r4, [sp, #4]
.L57:
	ldr	r3, [r8, #16]
	ldr	r5, [r8, #8]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L171
.L72:
	movs	r1, #20
	mov	r0, r8
	bl	_ZdlPvj(PLT)
	cbz	r5, .L172
	mov	r8, r5
	b	.L76
.L172:
	mov	r8, r9
	mov	r9, r4
.L56:
	ldr	r3, [r6, #16]
	ldr	r5, [r6, #8]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L173
.L78:
	movs	r1, #20
	mov	r0, r6
	bl	_ZdlPvj(PLT)
	cmp	r5, #0
	beq	.L174
	mov	r6, r5
	b	.L82
.L173:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L79
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L80:
	cmp	r2, #0
	bgt	.L78
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L78
.L167:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L67
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L68:
	cmp	r2, #0
	bgt	.L66
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L66
.L67:
	subs	r1, r3, #4
	dmb	ish
.L163:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L163
	dmb	ish
	b	.L68
.L170:
	mov	r8, r9
.L54:
	ldr	r3, [r5, #16]
	ldr	r4, [r5, #8]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L175
.L90:
	movs	r1, #20
	mov	r0, r5
	bl	_ZdlPvj(PLT)
	cmp	r4, #0
	beq	.L176
	mov	r5, r4
	b	.L94
.L171:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L73
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L74:
	cmp	r2, #0
	bgt	.L72
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L72
.L73:
	subs	r1, r3, #4
	dmb	ish
.L162:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L162
	dmb	ish
	b	.L74
.L166:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L61
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L62:
	cmp	r2, #0
	bgt	.L60
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L60
.L79:
	subs	r1, r3, #4
	dmb	ish
.L161:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L161
	dmb	ish
	b	.L80
.L169:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L85
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L86:
	cmp	r2, #0
	bgt	.L84
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L84
.L176:
	mov	r6, r7
	mov	r7, r8
.L53:
	ldr	r3, [r7, #16]
	ldr	r4, [r7, #8]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L177
.L96:
	movs	r1, #20
	mov	r0, r7
	bl	_ZdlPvj(PLT)
	cbz	r4, .L178
	mov	r7, r4
	b	.L100
.L85:
	subs	r1, r3, #4
	dmb	ish
.L160:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L160
	dmb	ish
	b	.L86
.L175:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L91
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L92:
	cmp	r2, #0
	bgt	.L90
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L90
.L178:
	mov	r4, r6
	ldr	r6, [sp, #12]
.L52:
	ldr	r3, [r6, #16]
	ldr	r5, [r6, #8]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L179
.L102:
	movs	r1, #20
	mov	r0, r6
	bl	_ZdlPvj(PLT)
	cbz	r5, .L51
	mov	r6, r5
	b	.L106
.L61:
	subs	r1, r3, #4
	dmb	ish
.L164:
	ldrex	r2, [r1]
	add	ip, r2, #-1
	strex	lr, ip, [r1]
	cmp	lr, #0
	bne	.L164
	dmb	ish
	b	.L62
.L91:
	subs	r1, r3, #4
	dmb	ish
.L159:
	ldrex	r2, [r1]
	subs	r6, r2, #1
	strex	ip, r6, [r1]
	cmp	ip, #0
	bne	.L159
	dmb	ish
	b	.L92
.L51:
	ldr	r3, [r4, #16]
	ldr	r5, [r4, #8]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L180
.L108:
	movs	r1, #20
	mov	r0, r4
	bl	_ZdlPvj(PLT)
	cbz	r5, .L49
	mov	r4, r5
	b	.L112
.L177:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L97
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L98:
	cmp	r2, #0
	bgt	.L96
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L96
.L49:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L179:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L103
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L104:
	cmp	r2, #0
	bgt	.L102
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L102
.L97:
	subs	r1, r3, #4
	dmb	ish
.L158:
	ldrex	r2, [r1]
	subs	r5, r2, #1
	strex	ip, r5, [r1]
	cmp	ip, #0
	bne	.L158
	dmb	ish
	b	.L98
.L180:
	ldr	r2, .L181+8
	ldr	r2, [r10, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L109
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L110:
	cmp	r2, #0
	bgt	.L108
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L108
.L103:
	subs	r1, r3, #4
	dmb	ish
.L157:
	ldrex	r2, [r1]
	subs	r7, r2, #1
	strex	ip, r7, [r1]
	cmp	ip, #0
	bne	.L157
	dmb	ish
	b	.L104
.L109:
	subs	r1, r3, #4
	dmb	ish
.L156:
	ldrex	r2, [r1]
	subs	r6, r2, #1
	strex	r7, r6, [r1]
	cmp	r7, #0
	bne	.L156
	dmb	ish
	b	.L110
.L182:
	.align	2
.L181:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC4+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0, .-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0
	.section	.text._ZNSt10filesystem4pathD2Ev,"axG",%progbits,_ZNSt10filesystem4pathD5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem4pathD2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem4pathD2Ev, %function
_ZNSt10filesystem4pathD2Ev:
	.fnstart
.LFB11725:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #4]
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, .L196
.LPIC5:
	add	r5, pc
	cbz	r1, .L184
	adds	r0, r0, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE(PLT)
.L184:
	ldr	r3, .L196+4
	ldr	r2, [r4]
	sub	r0, r2, #12
	ldr	r3, [r5, r3]
	cmp	r0, r3
	bne	.L195
.L186:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L195:
	ldr	r3, .L196+8
	ldr	r3, [r5, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L187
	ldr	r3, [r2, #-4]
	subs	r1, r3, #1
	str	r1, [r2, #-4]
.L188:
	cmp	r3, #0
	bgt	.L186
	ldr	r1, [r2, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L186
.L187:
	subs	r1, r2, #4
	dmb	ish
.L193:
	ldrex	r3, [r1]
	subs	r5, r3, #1
	strex	ip, r5, [r1]
	cmp	ip, #0
	bne	.L193
	dmb	ish
	b	.L188
.L197:
	.align	2
.L196:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC5+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt10filesystem4pathD2Ev, .-_ZNSt10filesystem4pathD2Ev
	.weak	_ZNSt10filesystem4pathD1Ev
	.thumb_set _ZNSt10filesystem4pathD1Ev,_ZNSt10filesystem4pathD2Ev
	.section	.text._ZNSt10filesystemdvERKNS_4pathES2_,"axG",%progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystemdvERKNS_4pathES2_
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystemdvERKNS_4pathES2_, %function
_ZNSt10filesystemdvERKNS_4pathES2_:
	.fnstart
.LFB11768:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	ldr	r1, .L213
	mov	r4, r0
	ldr	r3, [r5]
.LPIC6:
	add	r1, pc
	sub	r0, r3, #12
	ldr	r2, [r3, #-4]
	cmp	r2, #0
	blt	.L199
	ldr	r2, .L213+4
	ldr	r2, [r1, r2]
	cmp	r0, r2
	bne	.L212
.L202:
	mov	r0, r4
	adds	r1, r5, #4
	str	r3, [r0], #4
.LEHB0:
	bl	_ZNSt10filesystem4path5_ListC1ERKS1_(PLT)
.LEHE0:
	mov	r1, r6
	mov	r0, r4
.LEHB1:
	bl	_ZNSt10filesystem4pathdVERKS0_(PLT)
.LEHE1:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L199:
	movs	r1, #0
.LEHB2:
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj.isra.0(PLT)
	mov	r3, r0
	b	.L202
.L212:
	ldr	r2, .L213+8
	ldr	r2, [r1, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L201
	ldr	r2, [r3, #-4]
	adds	r2, r2, #1
	str	r2, [r3, #-4]
	b	.L202
.L201:
	sub	ip, r3, #4
	dmb	ish
.L210:
	ldrex	r2, [ip]
	adds	r2, r2, #1
	strex	r1, r2, [ip]
	cmp	r1, #0
	bne	.L210
	dmb	ish
	b	.L202
.L206:
	mov	r0, r4
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	bl	__cxa_end_cleanup(PLT)
.L207:
	ldr	r0, [r4]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE2:
.L214:
	.align	2
.L213:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC6+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA11768:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE11768-.LLSDACSB11768
.LLSDACSB11768:
	.uleb128 .LEHB0-.LFB11768
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L207-.LFB11768
	.uleb128 0
	.uleb128 .LEHB1-.LFB11768
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L206-.LFB11768
	.uleb128 0
	.uleb128 .LEHB2-.LFB11768
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE11768:
	.section	.text._ZNSt10filesystemdvERKNS_4pathES2_,"axG",%progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.fnend
	.size	_ZNSt10filesystemdvERKNS_4pathES2_, .-_ZNSt10filesystemdvERKNS_4pathES2_
	.section	.text._ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev,"axG",%progbits,_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED5Ev,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev, %function
_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev:
	.fnstart
.LFB12910:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0]
	push	{r4, lr}
	mov	r4, r0
	cbz	r1, .L216
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE(PLT)
.L216:
	mov	r0, r4
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev, .-_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev
	.weak	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
	.thumb_set _ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev,_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev
	.section	.rodata._ZNKSt10filesystem4path9extensionEv.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"basic_string::substr\000"
	.align	2
.LC2:
	.ascii	"%s: __pos (which is %zu) > this->size() (which is %"
	.ascii	"zu)\000"
	.section	.text._ZNKSt10filesystem4path9extensionEv,"axG",%progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNKSt10filesystem4path9extensionEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNKSt10filesystem4path9extensionEv, %function
_ZNKSt10filesystem4path9extensionEv:
	.fnstart
.LFB11837:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, .L234
	.pad #16
	sub	sp, sp, #16
	add	r0, sp, #8
.LPIC7:
	add	r5, pc
	bl	_ZNKSt10filesystem4path17_M_find_extensionEv(PLT)
	ldrd	r3, r2, [sp, #8]
	cmp	r3, #0
	it	ne
	cmpne	r2, #-1
	bne	.L232
	ldr	r3, .L234+4
	mov	r0, r4
	ldr	r3, [r5, r3]
	adds	r3, r3, #12
	str	r3, [r0], #4
	bl	_ZNSt10filesystem4path5_ListC1Ev(PLT)
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L232:
	ldr	r1, [r3]
	ldr	r3, [r1, #-12]
	cmp	r2, r3
	bhi	.L233
	adds	r0, r1, r2
	add	r1, r1, r3
	cmp	r0, r1
	beq	.L228
.LEHB3:
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
.LEHE3:
.L224:
	mov	r6, r4
	str	r0, [r6], #4
	mov	r0, r6
.LEHB4:
	bl	_ZNSt10filesystem4path5_ListC1Ev(PLT)
.LEHE4:
	mov	r0, r4
.LEHB5:
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv(PLT)
.LEHE5:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L228:
	ldr	r3, .L234+4
	ldr	r0, [r5, r3]
	adds	r0, r0, #12
	b	.L224
.L233:
	ldr	r1, .L234+8
	ldr	r0, .L234+12
.LPIC8:
	add	r1, pc
.LPIC9:
	add	r0, pc
.LEHB6:
	bl	_ZSt24__throw_out_of_range_fmtPKcz(PLT)
.L229:
	b	.L227
.L230:
	mov	r0, r6
	bl	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev(PLT)
.L227:
	ldr	r0, [r4]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	ldr	r3, .L234+4
	ldr	r3, [r5, r3]
	str	r3, [sp, #4]
	mov	r0, r3
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE6:
.L235:
	.align	2
.L234:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC7+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	.LC1-(.LPIC8+4)
	.word	.LC2-(.LPIC9+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA11837:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE11837-.LLSDACSB11837
.LLSDACSB11837:
	.uleb128 .LEHB3-.LFB11837
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB11837
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L229-.LFB11837
	.uleb128 0
	.uleb128 .LEHB5-.LFB11837
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L230-.LFB11837
	.uleb128 0
	.uleb128 .LEHB6-.LFB11837
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
.LLSDACSE11837:
	.section	.text._ZNKSt10filesystem4path9extensionEv,"axG",%progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.fnend
	.size	_ZNKSt10filesystem4path9extensionEv, .-_ZNKSt10filesystem4path9extensionEv
	.section	.text._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC5IA2_cS0_EERKT_NS0_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE, %function
_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE:
	.fnstart
.LFB12984:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r1
	ldr	r6, .L245
	mov	r5, r0
	mov	r0, r1
	bl	strlen(PLT)
	adds	r1, r4, r0
.LPIC10:
	add	r6, pc
	cmp	r4, r1
	beq	.L240
	mov	r0, r4
.LEHB7:
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
.LEHE7:
.L237:
	mov	r4, r5
	str	r0, [r4], #4
	mov	r0, r4
.LEHB8:
	bl	_ZNSt10filesystem4path5_ListC1Ev(PLT)
.LEHE8:
	mov	r0, r5
.LEHB9:
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv(PLT)
.LEHE9:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L240:
	ldr	r3, .L245+4
	ldr	r0, [r6, r3]
	adds	r0, r0, #12
	b	.L237
.L242:
	mov	r0, r4
	bl	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev(PLT)
.L239:
	ldr	r0, [r5]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.LEHB10:
	bl	__cxa_end_cleanup(PLT)
.LEHE10:
.L241:
	b	.L239
.L246:
	.align	2
.L245:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC10+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA12984:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE12984-.LLSDACSB12984
.LLSDACSB12984:
	.uleb128 .LEHB7-.LFB12984
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB8-.LFB12984
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L241-.LFB12984
	.uleb128 0
	.uleb128 .LEHB9-.LFB12984
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L242-.LFB12984
	.uleb128 0
	.uleb128 .LEHB10-.LFB12984
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
.LLSDACSE12984:
	.section	.text._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC5IA2_cS0_EERKT_NS0_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE, .-_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.weak	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE
	.thumb_set _ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE,_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.section	.text._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC5IA8_cS0_EERKT_NS0_6formatE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE, %function
_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE:
	.fnstart
.LFB13034:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r4, r1
	ldr	r6, .L256
	mov	r5, r0
	mov	r0, r1
	bl	strlen(PLT)
	adds	r1, r4, r0
.LPIC11:
	add	r6, pc
	cmp	r4, r1
	beq	.L251
	mov	r0, r4
.LEHB11:
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
.LEHE11:
.L248:
	mov	r4, r5
	str	r0, [r4], #4
	mov	r0, r4
.LEHB12:
	bl	_ZNSt10filesystem4path5_ListC1Ev(PLT)
.LEHE12:
	mov	r0, r5
.LEHB13:
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv(PLT)
.LEHE13:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L251:
	ldr	r3, .L256+4
	ldr	r0, [r6, r3]
	adds	r0, r0, #12
	b	.L248
.L253:
	mov	r0, r4
	bl	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev(PLT)
.L250:
	ldr	r0, [r5]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.LEHB14:
	bl	__cxa_end_cleanup(PLT)
.LEHE14:
.L252:
	b	.L250
.L257:
	.align	2
.L256:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC11+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA13034:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13034-.LLSDACSB13034
.LLSDACSB13034:
	.uleb128 .LEHB11-.LFB13034
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB13034
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L252-.LFB13034
	.uleb128 0
	.uleb128 .LEHB13-.LFB13034
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L253-.LFB13034
	.uleb128 0
	.uleb128 .LEHB14-.LFB13034
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
.LLSDACSE13034:
	.section	.text._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC5IA8_cS0_EERKT_NS0_6formatE,comdat
	.fnend
	.size	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE, .-_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.weak	_ZNSt10filesystem4pathC1IA8_cS0_EERKT_NS0_6formatE
	.thumb_set _ZNSt10filesystem4pathC1IA8_cS0_EERKT_NS0_6formatE,_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv,"axG",%progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv, %function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv:
	.fnstart
.LFB13558:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L262
	ldr	r2, .L262+4
.LPIC12:
	add	r3, pc
	ldr	r3, [r3, r2]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L259
	ldr	r3, [r0, #4]
	adds	r3, r3, #1
	str	r3, [r0, #4]
	bx	lr
.L259:
	adds	r0, r0, #4
	dmb	ish
.L261:
	ldrex	r3, [r0]
	adds	r3, r3, #1
	strex	r2, r3, [r0]
	cmp	r2, #0
	bne	.L261
	dmb	ish
	bx	lr
.L263:
	.align	2
.L262:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC12+4)
	.word	__libc_single_threaded(GOT)
	.cantunwind
	.fnend
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv, .-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv
	.section	.text._ZNSs9_M_mutateEjjj,"axG",%progbits,_ZNSs9_M_mutateEjjj,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSs9_M_mutateEjjj
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSs9_M_mutateEjjj, %function
_ZNSs9_M_mutateEjjj:
	.fnstart
.LFB13959:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	fp, r2, r1
	ldr	r6, [r0]
	ldr	r10, .L294
	mov	r4, r1
	sub	r9, r3, r2
	.pad #12
	sub	sp, sp, #12
	ldr	r7, [r6, #-12]
.LPIC13:
	add	r10, pc
	ldr	r1, [r6, #-8]
	mov	r5, r0
	add	r9, r9, r7
	mov	r8, r3
	sub	r7, r7, fp
	cmp	r9, r1
	bhi	.L265
	ldr	r3, .L294+4
	ldr	r3, [r10, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L289
	ldr	r3, [r6, #-4]
	cmp	r3, #0
	ble	.L268
.L265:
	mov	r0, r9
	bl	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0(PLT)
	mov	r3, r0
	add	r6, r0, #12
	cbz	r4, .L270
	ldr	r1, [r5]
	cmp	r4, #1
	add	r6, r0, #12
	itt	eq
	ldrbeq	r2, [r1]	@ zero_extendqisi2
	strbeq	r2, [r0, #12]
	beq	.L270
	str	r0, [sp, #4]
	mov	r2, r4
	mov	r0, r6
	bl	memcpy(PLT)
	ldr	r3, [sp, #4]
.L270:
	cbnz	r7, .L290
.L275:
	ldr	r2, .L294+8
	ldr	r4, [r10, r2]
	ldr	r2, [r5]
	sub	r0, r2, #12
	cmp	r0, r4
	bne	.L291
.L278:
	str	r6, [r5]
.L272:
	cmp	r3, r4
	itttt	ne
	strne	r9, [r6, #-12]
	movne	r3, #0
	strne	r3, [r6, #-4]
	strbne	r3, [r6, r9]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L290:
	ldr	r2, [r5]
	cmp	r7, #1
	add	r4, r4, #12
	add	r4, r4, r8
	add	r1, r2, fp
	it	eq
	ldrbeq	r2, [r2, fp]	@ zero_extendqisi2
	add	r0, r3, r4
	it	eq
	strbeq	r2, [r3, r4]
	beq	.L275
	mov	r2, r7
	str	r3, [sp, #4]
	bl	memcpy(PLT)
	ldr	r3, [sp, #4]
	b	.L275
.L267:
	ldr	r6, [r0]
.L268:
	cmp	r7, #0
	it	ne
	cmpne	r8, r2
	beq	.L292
	add	r8, r8, r4
	add	r1, r6, fp
	add	r0, r6, r8
	cmp	r7, #1
	beq	.L293
	mov	r2, r7
	bl	memmove(PLT)
	ldr	r2, .L294+8
	ldr	r6, [r5]
	sub	r3, r6, #12
	ldr	r4, [r10, r2]
	b	.L272
.L289:
	ldr	r3, [r6, #-4]
	dmb	ish
	cmp	r3, #0
	ble	.L267
	ldr	r3, [r0]
	ldr	r1, [r3, #-8]
	b	.L265
.L292:
	ldr	r2, .L294+8
	sub	r3, r6, #12
	ldr	r4, [r10, r2]
	b	.L272
.L291:
	ldr	r1, .L294+4
	ldr	r1, [r10, r1]
	ldrb	r1, [r1]	@ zero_extendqisi2
	cbz	r1, .L279
	ldr	r1, [r2, #-4]
	subs	r7, r1, #1
	str	r7, [r2, #-4]
.L280:
	cmp	r1, #0
	bgt	.L278
	ldr	r1, [r2, #-8]
	str	r3, [sp, #4]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	ldr	r3, [sp, #4]
	b	.L278
.L293:
	ldrb	r3, [r6, fp]	@ zero_extendqisi2
	strb	r3, [r6, r8]
	ldr	r3, .L294+8
	ldr	r6, [r5]
	ldr	r4, [r10, r3]
	sub	r3, r6, #12
	b	.L272
.L279:
	subs	r7, r2, #4
	dmb	ish
.L287:
	ldrex	r1, [r7]
	add	ip, r1, #-1
	strex	lr, ip, [r7]
	cmp	lr, #0
	bne	.L287
	dmb	ish
	b	.L280
.L295:
	.align	2
.L294:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC13+4)
	.word	__libc_single_threaded(GOT)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.fnend
	.size	_ZNSs9_M_mutateEjjj, .-_ZNSs9_M_mutateEjjj
	.section	.rodata._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE.str1.4,"aMS",%progbits,1
	.align	2
.LC3:
	.ascii	"basic_string::replace\000"
	.section	.text._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"axG",%progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.align	1
	.p2align 2,,3
	.weak	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE, %function
_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE:
	.fnstart
.LFB13030:
	@ args = 0, pretend = 0, frame = 232
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r8, .L425
	.pad #236
	sub	sp, sp, #236
.LPIC14:
	add	r8, pc
	str	r0, [sp]
	ldr	r0, [r1]
	ldr	r1, [r0, #-12]
	add	r1, r1, r0
	cmp	r0, r1
	beq	.L377
.LEHB15:
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
.LEHE15:
	mov	r9, r0
.L297:
	add	r3, sp, #92
	str	r3, [sp, #20]
	mov	r0, r3
	mov	r7, r3
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L425+4
	movs	r1, #0
	add	r6, sp, #48
	ldr	r2, [r8, r3]
	ldr	r3, .L425+8
	strh	r1, [sp, #208]	@ movhi
	str	r2, [sp, #28]
	adds	r2, r2, #8
	str	r1, [sp, #204]
	str	r2, [sp, #92]
	strd	r1, r1, [sp, #212]
	strd	r1, r1, [sp, #220]
	ldr	r3, [r8, r3]
	ldr	r2, [r3, #4]
	ldr	r4, [r3, #8]
	str	r2, [sp, #48]
	ldr	r0, [r2, #-12]
	str	r2, [sp, #8]
	str	r4, [sp, #12]
	str	r4, [r6, r0]
	add	r0, r0, r6
.LEHB16:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE16:
	ldr	r3, .L425+12
	add	r5, sp, #80
	ldr	r2, .L425+16
	mov	r0, r5
	ldr	r1, [r8, r3]
	movs	r3, #0
	str	r1, [sp, #36]
	mov	r4, r1
	str	r5, [sp, #16]
	adds	r1, r1, #12
	str	r1, [sp, #48]
	add	r1, r4, #32
	str	r1, [sp, #92]
	ldr	r2, [r8, r2]
	str	r2, [sp, #32]
	strd	r3, r3, [sp, #56]
	strd	r3, r3, [sp, #64]
	add	r3, r2, #8
	movs	r2, #0
	str	r3, [sp, #52]
	movs	r3, #0
	strd	r2, [sp, #72]
	bl	_ZNSt6localeC1Ev(PLT)
	ldr	r3, .L425+20
	mov	r0, r7
	ldr	r2, [r8, r3]
	ldr	r3, .L425+24
	mov	r1, r2
	str	r2, [sp, #24]
	movs	r2, #16
	str	r2, [sp, #84]
	mov	r2, r1
	add	r1, sp, #52
	adds	r2, r2, #8
	str	r2, [sp, #52]
	ldr	fp, [r8, r3]
	add	r3, fp, #12
	str	r3, [sp, #88]
.LEHB17:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE17:
	ldr	r3, [sp, #48]
	movs	r1, #34
	strb	r1, [sp, #41]
	ldr	r3, [r3, #-12]
	adds	r3, r3, #232
	add	r3, sp, r3
	ldr	r3, [r3, #-176]
	cmp	r3, #0
	bne	.L410
	mov	r0, r6
.LEHB18:
	bl	_ZNSo3putEc(PLT)
.L308:
	ldr	r7, [r9, #-12]
	add	r7, r7, r9
	cmp	r7, r9
	itttt	ne
	addne	r3, sp, #42
	movne	r5, r9
	movne	r10, #92
	strne	r3, [sp, #4]
	bne	.L317
	b	.L318
.L412:
	movs	r2, #1
	add	r1, sp, #43
	mov	r0, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	cmp	r7, r5
	beq	.L318
.L317:
	ldr	r2, [sp, #48]
	ldrb	r4, [r5], #1	@ zero_extendqisi2
	ldr	r3, [r2, #-12]
	cmp	r4, #92
	it	ne
	cmpne	r4, #34
	add	r3, r3, #232
	add	r3, sp, r3
	ldr	r3, [r3, #-176]
	beq	.L411
.L312:
	ldr	r3, [r2, #-12]
	strb	r4, [sp, #43]
	adds	r3, r3, #232
	add	r3, sp, r3
	ldr	r3, [r3, #-176]
	cmp	r3, #0
	bne	.L412
	mov	r1, r4
	mov	r0, r6
	bl	_ZNSo3putEc(PLT)
	cmp	r7, r5
	bne	.L317
.L318:
	ldr	r3, [sp, #48]
	movs	r1, #34
	strb	r1, [sp, #44]
	ldr	r3, [r3, #-12]
	adds	r3, r3, #232
	add	r3, sp, r3
	ldr	r3, [r3, #-176]
	cmp	r3, #0
	beq	.L413
	movs	r2, #1
	add	r1, sp, #44
	mov	r0, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.LEHE18:
	ldr	r1, [sp, #72]
	add	r3, fp, #12
	str	r3, [sp, #44]
	cmp	r1, #0
	beq	.L320
.L419:
	ldrd	r2, r7, [sp, #64]
	movw	r5, #65532
	movt	r5, 16383
	cmp	r1, r2
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	cmp	r2, #0
	it	eq
	orreq	r0, r0, #1
	cmp	r0, #0
	it	eq
	moveq	r1, r2
	subs	r4, r1, r7
	cmp	r4, r5
	bhi	.L414
	cmp	r7, r3
	bcc	.L323
	bls	.L415
.L323:
	movs	r2, #0
	mov	r3, r4
	mov	r1, r2
	add	r0, sp, #44
.LEHB19:
	bl	_ZNSs9_M_mutateEjjj(PLT)
.LEHE19:
	ldr	r5, [sp, #44]
	cbz	r4, .L409
	cmp	r4, #1
	itt	eq
	ldrbeq	r3, [r7]	@ zero_extendqisi2
	strbeq	r3, [r5]
	beq	.L409
	mov	r2, r4
	mov	r1, r7
	mov	r0, r5
	bl	memcpy(PLT)
.L409:
	sub	r4, r5, #12
.L329:
	ldr	r2, [r5, #-12]
	mov	r1, r5
	ldr	r0, [sp]
.LEHB20:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.LEHE20:
	cmp	r4, fp
	bne	.L416
.L362:
	ldr	r2, [sp, #88]
	ldr	r1, [sp, #36]
	ldr	r3, [sp, #24]
	sub	r0, r2, #12
	cmp	r0, fp
	add	r3, r3, #8
	str	r3, [sp, #52]
	add	r3, r1, #12
	str	r3, [sp, #48]
	add	r3, r1, #32
	str	r3, [sp, #92]
	bne	.L417
.L367:
	ldr	r3, [sp, #32]
	ldr	r0, [sp, #16]
	adds	r3, r3, #8
	str	r3, [sp, #52]
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r2, [sp, #8]
	str	r2, [sp, #48]
	ldr	r3, [sp, #28]
	ldr	r2, [r2, #-12]
	ldr	r1, [sp, #12]
	adds	r3, r3, #8
	adds	r2, r2, #232
	ldr	r0, [sp, #20]
	add	r2, sp, r2
	str	r1, [r2, #-184]
	str	r3, [sp, #92]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	sub	r0, r9, #12
	cmp	r0, fp
	bne	.L418
.L388:
	ldr	r0, [sp]
	add	sp, sp, #236
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L410:
	movs	r2, #1
	add	r1, sp, #41
	mov	r0, r6
.LEHB21:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	b	.L308
.L411:
	strb	r10, [sp, #42]
	cbz	r3, .L313
	ldr	r1, [sp, #4]
	movs	r2, #1
	mov	r0, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
.L408:
	ldr	r2, [sp, #48]
	b	.L312
.L313:
	movs	r1, #92
	mov	r0, r6
	bl	_ZNSo3putEc(PLT)
	b	.L408
.L413:
	mov	r0, r6
	bl	_ZNSo3putEc(PLT)
.LEHE21:
	ldr	r1, [sp, #72]
	add	r3, fp, #12
	str	r3, [sp, #44]
	cmp	r1, #0
	bne	.L419
.L320:
	ldr	r5, [sp, #88]
	cmp	r5, r3
	beq	.L378
	ldr	r3, [r5, #-4]
	sub	r4, r5, #12
	subs	r2, r5, #4
	cmp	r3, #0
	blt	.L349
	cmp	r4, fp
	bne	.L420
.L354:
	ldr	r3, [sp, #44]
	sub	r0, r3, #12
	cmp	r0, fp
	bne	.L421
.L353:
	str	r5, [sp, #44]
	b	.L329
.L377:
	ldr	r3, .L425+24
	ldr	r3, [r8, r3]
	add	r9, r3, #12
	b	.L297
.L415:
	ldr	r3, .L425+28
	ldr	r3, [r8, r3]
	str	r3, [sp, #4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L422
	ldr	r3, [fp, #8]
	cmp	r3, #0
	bgt	.L323
.L325:
	ldr	r3, [sp, #44]
	cmp	r1, r3
	bls	.L423
	cmp	r3, r7
	itt	ls
	subls	r7, r7, r3
	addls	r7, r7, r4
	bhi	.L424
.L333:
	movs	r2, #0
	mov	r3, r4
	mov	r1, r2
	add	r0, sp, #44
.LEHB22:
	bl	_ZNSs9_M_mutateEjjj(PLT)
	ldr	r5, [sp, #44]
	cmp	r4, #1
	add	r1, r5, r7
	itt	eq
	ldrbeq	r3, [r5, r7]	@ zero_extendqisi2
	strbeq	r3, [r5]
	beq	.L409
	cmp	r4, #0
	beq	.L409
	mov	r2, r4
	mov	r0, r5
	bl	memcpy(PLT)
	b	.L409
.L378:
	mov	r4, fp
	b	.L329
.L418:
	ldr	r3, .L425+28
	ldr	r3, [r8, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L374
	ldr	r3, [r9, #-4]
	subs	r2, r3, #1
	str	r2, [r9, #-4]
.L375:
	cmp	r3, #0
	bgt	.L388
	ldr	r1, [r9, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L388
.L417:
	ldr	r3, .L425+28
	ldr	r3, [r8, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L368
	ldr	r3, [r2, #-4]
	subs	r1, r3, #1
	str	r1, [r2, #-4]
.L369:
	cmp	r3, #0
	bgt	.L367
	ldr	r1, [r2, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L367
.L416:
	ldr	r3, .L425+28
	ldr	r3, [r8, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L363
	ldr	r3, [r5, #-4]
	subs	r2, r3, #1
	str	r2, [r5, #-4]
.L364:
	cmp	r3, #0
	bgt	.L362
	ldr	r1, [r5, #-8]
	mov	r0, r4
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L362
.L422:
	ldr	r3, [fp, #8]
	dmb	ish
	cmp	r3, #0
	bgt	.L323
	b	.L325
.L349:
	mov	r0, r4
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj.isra.0(PLT)
	mov	r5, r0
	sub	r4, r0, #12
	b	.L354
.L424:
	movs	r1, #0
	mov	r0, r4
	bl	_ZNSs4_Rep9_S_createEjjRKSaIcE.isra.0(PLT)
.LEHE22:
	cmp	r4, #1
	mov	r10, r0
	add	r5, r0, #12
	itt	eq
	ldrbeq	r3, [r7]	@ zero_extendqisi2
	strbeq	r3, [r0, #12]
	beq	.L335
	cmp	r4, #0
	bne	.L336
	cmp	r0, fp
	bne	.L337
	mov	r3, r4
	mov	r2, r4
	mov	r1, r4
	add	r0, sp, #44
.LEHB23:
	bl	_ZNSs9_M_mutateEjjj(PLT)
.L338:
	cmp	r10, fp
	bne	.L341
	ldr	r5, [sp, #44]
	b	.L409
.L374:
	sub	r2, r9, #4
	dmb	ish
.L400:
	ldrex	r3, [r2]
	subs	r1, r3, #1
	strex	r4, r1, [r2]
	cmp	r4, #0
	bne	.L400
	dmb	ish
	b	.L375
.L368:
	subs	r1, r2, #4
	dmb	ish
.L401:
	ldrex	r3, [r1]
	subs	r4, r3, #1
	strex	r5, r4, [r1]
	cmp	r5, #0
	bne	.L401
	dmb	ish
	b	.L369
.L363:
	subs	r2, r5, #4
	dmb	ish
.L402:
	ldrex	r3, [r2]
	subs	r1, r3, #1
	strex	r0, r1, [r2]
	cmp	r0, #0
	bne	.L402
	dmb	ish
	b	.L364
.L423:
	subs	r7, r7, r3
	b	.L333
.L421:
	ldr	r2, .L425+28
	ldr	r2, [r8, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L355
.L352:
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L356:
	cmp	r2, #0
	bgt	.L353
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L353
.L336:
	mov	r1, r7
	mov	r2, r4
	mov	r0, r5
	bl	memcpy(PLT)
.L335:
	cmp	r10, fp
	bne	.L337
	movs	r2, #0
	mov	r3, r4
	mov	r1, r2
	add	r0, sp, #44
	bl	_ZNSs9_M_mutateEjjj(PLT)
.L339:
	cmp	r4, #1
	ldr	r0, [sp, #44]
	itt	eq
	ldrbeq	r3, [r10, #12]	@ zero_extendqisi2
	strbeq	r3, [r0]
	beq	.L338
	mov	r2, r4
	mov	r1, r5
	bl	memcpy(PLT)
	b	.L338
.L337:
	add	r3, r10, r4
	movs	r2, #0
	str	r4, [r10]
	mov	r1, r2
	str	r2, [r10, #8]
	add	r0, sp, #44
	strb	r2, [r3, #12]
	mov	r3, r4
	bl	_ZNSs9_M_mutateEjjj(PLT)
.LEHE23:
	cmp	r4, #0
	beq	.L338
	b	.L339
.L420:
	ldr	r3, .L425+28
	ldr	r3, [r8, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L351
	ldr	r3, [sp, #44]
	ldr	r2, [r5, #-4]
	sub	r0, r3, #12
	adds	r2, r2, #1
	cmp	r0, fp
	str	r2, [r5, #-4]
	beq	.L353
	b	.L352
.L355:
	subs	r1, r3, #4
	dmb	ish
.L403:
	ldrex	r2, [r1]
	subs	r7, r2, #1
	strex	ip, r7, [r1]
	cmp	ip, #0
	bne	.L403
	dmb	ish
	b	.L356
.L351:
	dmb	ish
.L404:
	ldrex	r3, [r2]
	adds	r3, r3, #1
	strex	r1, r3, [r2]
	cmp	r1, #0
	bne	.L404
	dmb	ish
	b	.L354
.L341:
	ldr	r3, [sp, #4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L344
	ldr	r3, [r10, #8]
	subs	r2, r3, #1
	str	r2, [r10, #8]
.L345:
	ldr	r5, [sp, #44]
	cmp	r3, #0
	bgt	.L409
	ldr	r1, [r10, #4]
	mov	r0, r10
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L409
.L344:
	add	r2, r10, #8
	dmb	ish
.L405:
	ldrex	r3, [r2]
	subs	r1, r3, #1
	strex	r0, r1, [r2]
	cmp	r0, #0
	bne	.L405
	dmb	ish
	b	.L345
.L414:
	ldr	r0, .L425+32
.LPIC15:
	add	r0, pc
.LEHB24:
	bl	_ZSt20__throw_length_errorPKc(PLT)
.LEHE24:
.L384:
	mov	r0, r10
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.L348:
	ldr	r0, [sp, #44]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.L360:
	mov	r0, r6
	bl	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev(PLT)
.L306:
	sub	r0, r9, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.LEHB25:
	bl	__cxa_end_cleanup(PLT)
.LEHE25:
.L381:
.L305:
	ldr	r3, [sp, #28]
	ldr	r0, [sp, #20]
	adds	r3, r3, #8
	str	r3, [sp, #92]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	b	.L306
.L383:
	b	.L348
.L382:
	ldr	r3, [sp, #24]
	adds	r3, r3, #8
	str	r3, [sp, #52]
	ldr	r3, [sp, #88]
	sub	r0, r3, #12
	cmp	r0, fp
	beq	.L301
	ldr	r2, .L425+28
	subs	r1, r3, #4
	ldr	r2, [r8, r2]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L302
	ldr	r2, [r3, #-4]
	subs	r1, r2, #1
	str	r1, [r3, #-4]
.L303:
	cmp	r2, #0
	bgt	.L301
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
.L301:
	ldr	r3, [sp, #32]
	ldr	r0, [sp, #16]
	adds	r3, r3, #8
	str	r3, [sp, #52]
	bl	_ZNSt6localeD1Ev(PLT)
	ldr	r3, [sp, #8]
	str	r3, [sp, #48]
	ldr	r2, [sp, #12]
	ldr	r3, [r3, #-12]
	adds	r3, r3, #232
	add	r3, sp, r3
	str	r2, [r3, #-184]
	b	.L305
.L379:
	b	.L360
.L380:
	mov	r0, r4
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	b	.L360
.L302:
	dmb	ish
.L406:
	ldrex	r2, [r1]
	subs	r4, r2, #1
	strex	r5, r4, [r1]
	cmp	r5, #0
	bne	.L406
	dmb	ish
	b	.L303
.L426:
	.align	2
.L425:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC14+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZTVSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.word	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(GOT)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	__libc_single_threaded(GOT)
	.word	.LC3-(.LPIC15+4)
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA13030:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13030-.LLSDACSB13030
.LLSDACSB13030:
	.uleb128 .LEHB15-.LFB13030
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB16-.LFB13030
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L381-.LFB13030
	.uleb128 0
	.uleb128 .LEHB17-.LFB13030
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L382-.LFB13030
	.uleb128 0
	.uleb128 .LEHB18-.LFB13030
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L379-.LFB13030
	.uleb128 0
	.uleb128 .LEHB19-.LFB13030
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L383-.LFB13030
	.uleb128 0
	.uleb128 .LEHB20-.LFB13030
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L380-.LFB13030
	.uleb128 0
	.uleb128 .LEHB21-.LFB13030
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L379-.LFB13030
	.uleb128 0
	.uleb128 .LEHB22-.LFB13030
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L383-.LFB13030
	.uleb128 0
	.uleb128 .LEHB23-.LFB13030
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L384-.LFB13030
	.uleb128 0
	.uleb128 .LEHB24-.LFB13030
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L383-.LFB13030
	.uleb128 0
	.uleb128 .LEHB25-.LFB13030
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
.LLSDACSE13030:
	.section	.text._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"axG",%progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.fnend
	.size	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE, .-_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.section	.rodata.str1.4
	.align	2
.LC4:
	.ascii	"old\000"
	.align	2
.LC5:
	.ascii	"a\000"
	.align	2
.LC6:
	.ascii	"b\000"
	.align	2
.LC7:
	.ascii	"f.txt\000"
	.align	2
.LC8:
	.ascii	"text\000"
	.align	2
.LC9:
	.ascii	"a/../x\000"
	.align	2
.LC10:
	.ascii	"a/f.txt\000"
	.align	2
.LC11:
	.ascii	"no\000"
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
.LFB12102:
	@ args = 0, pretend = 0, frame = 384
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r0, .L605
	.pad #388
	sub	sp, sp, #388
	ldr	r3, .L605+4
.LPIC17:
	add	r0, pc
	add	r4, sp, #40
	adds	r1, r0, #3
.LPIC16:
	add	r3, pc
	str	r3, [sp, #8]
.LEHB26:
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
.LEHE26:
	add	r2, sp, #36
	mov	r3, r0
	mov	r0, r4
	mov	r5, r2
	str	r2, [sp, #16]
	str	r3, [r2]
.LEHB27:
	bl	_ZNSt10filesystem4path5_ListC1Ev(PLT)
.LEHE27:
	mov	r0, r5
.LEHB28:
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv(PLT)
.LEHE28:
	ldr	r8, [sp, #16]
	mov	r0, r8
.LEHB29:
	bl	_ZNSt10filesystem10remove_allERKNS_4pathE(PLT)
	ldr	r1, .L605+8
	add	r3, sp, #84
	movs	r2, #2
	mov	r0, r3
.LPIC19:
	add	r1, pc
	mov	r5, r3
	str	r3, [sp, #12]
	bl	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE(PLT)
.LEHE29:
	add	r9, sp, #92
	mov	r2, r5
	mov	r1, r8
	mov	r0, r9
.LEHB30:
	bl	_ZNSt10filesystemdvERKNS_4pathES2_(PLT)
.LEHE30:
	ldr	r1, .L605+12
	add	r6, sp, #100
	movs	r2, #2
	mov	r0, r6
.LPIC20:
	add	r1, pc
.LEHB31:
	bl	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE(PLT)
.LEHE31:
	add	r7, sp, #108
	mov	r2, r6
	mov	r1, r9
	mov	r0, r7
.LEHB32:
	bl	_ZNSt10filesystemdvERKNS_4pathES2_(PLT)
.LEHE32:
	mov	r0, r7
.LEHB33:
	bl	_ZNSt10filesystem18create_directoriesERKNS_4pathE(PLT)
.LEHE33:
	mov	r0, r7
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r6
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r9
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r5
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	add	r2, sp, #76
	ldr	r1, .L605+16
	mov	r4, r2
	str	r2, [sp, #20]
	mov	r0, r4
.LPIC21:
	add	r1, pc
	movs	r2, #2
.LEHB34:
	bl	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE(PLT)
.LEHE34:
	mov	r2, r4
	mov	r1, r8
	mov	r0, r5
.LEHB35:
	bl	_ZNSt10filesystemdvERKNS_4pathES2_(PLT)
.LEHE35:
	ldr	r0, .L605+20
.LPIC22:
	add	r0, pc
	adds	r1, r0, #5
.LEHB36:
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
.LEHE36:
	add	r3, sp, #96
	str	r0, [r9]
	mov	r0, r3
	str	r3, [sp, #28]
.LEHB37:
	bl	_ZNSt10filesystem4path5_ListC1Ev(PLT)
.LEHE37:
	mov	r0, r9
.LEHB38:
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv(PLT)
.LEHE38:
	ldr	r1, [sp, #12]
	mov	r2, r9
	mov	r0, r6
.LEHB39:
	bl	_ZNSt10filesystemdvERKNS_4pathES2_(PLT)
.LEHE39:
	add	r4, sp, #248
	ldr	r5, [r6]
	mov	r0, r4
	bl	_ZNSt8ios_baseC2Ev(PLT)
	ldr	r3, .L605+24
	ldr	r0, [sp, #8]
	movs	r1, #0
	ldr	r3, [r0, r3]
	str	r3, [sp, #24]
	mov	r2, r3
	ldr	r3, .L605+28
	strh	r1, [r7, #256]	@ movhi
	adds	r2, r2, #8
	str	r1, [r7, #252]
	strd	r1, r1, [r7, #260]
	strd	r1, r1, [r7, #268]
	str	r2, [r7, #140]
	ldr	r3, [r0, r3]
	ldrd	r8, r3, [r3, #4]
	str	r8, [r7]
	str	r3, [sp, #4]
	ldr	r0, [r8, #-12]
	str	r3, [r7, r0]
	add	r0, r0, r7
.LEHB40:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
.LEHE40:
	ldr	r3, .L605+32
	add	r2, sp, #112
	ldr	r0, [sp, #8]
	mov	r10, r2
	ldr	r3, [r0, r3]
	mov	r0, r2
	str	r2, [sp]
	add	r2, r3, #12
	adds	r3, r3, #32
	str	r2, [r7]
	str	r3, [r7, #140]
.LEHB41:
	bl	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev(PLT)
.LEHE41:
	mov	r1, r10
	mov	r0, r4
.LEHB42:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E(PLT)
	mov	r1, r5
	movs	r2, #16
	mov	r0, r7
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode(PLT)
.LEHE42:
	ldr	r1, .L605+36
	mov	r0, r7
.LPIC24:
	add	r1, pc
.LEHB43:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
.LEHE43:
	mov	r0, r7
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev(PLT)
	mov	r0, r6
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r9
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	ldr	r0, [sp, #12]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	ldr	r4, [sp, #20]
	mov	r0, r4
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	ldr	r3, [sp]
	strd	r3, r3, [r7, #12]
	movs	r3, #0
	ldr	r1, [sp, #16]
	mov	r2, r3
	mov	r0, r4
	strd	r3, r3, [r7, #4]
	str	r3, [r7, #20]
.LEHB44:
	bl	_ZNSt10filesystem28recursive_directory_iteratorC1ERKNS_4pathENS_17directory_optionsEPSt10error_code(PLT)
.LEHE44:
	ldr	r0, [r4, #4]
	ldr	r3, [r4]
	str	r0, [r6, #4]
	str	r3, [r6]
	cbz	r0, .L442
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv(PLT)
.L442:
	ldr	r3, [r6]
	mov	r0, r6
	str	r3, [r9]
	ldr	r3, [r6, #4]
	str	r3, [r9, #4]
	movs	r3, #0
	strd	r3, r3, [r6]
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev(PLT)
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #12]
	ldr	r0, [r3, #4]
	ldr	r3, [r3]
	str	r0, [r2, #4]
	str	r3, [r2]
	cbz	r0, .L443
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv(PLT)
.L443:
	movs	r3, #0
	ldr	r0, [sp, #12]
	strd	r3, r3, [r6]
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev(PLT)
	ldr	r2, [r6, #4]
	ldr	r3, [r9, #4]
	cmp	r2, r3
	beq	.L594
.L472:
	mov	r0, r9
	bl	_ZNKSt10filesystem28recursive_directory_iteratordeEv(PLT)
	ldr	r0, [r0]
	ldr	r1, [r0, #-12]
	add	r1, r1, r0
	cmp	r0, r1
	beq	.L519
.LEHB45:
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
	ldr	r5, [r7, #8]
	str	r0, [sp, #4]
	cmp	r5, #0
	beq	.L595
.L476:
	mov	r10, r5
	ldr	r3, [sp, #4]
	str	r6, [sp, #24]
	ldr	r6, [r10, #16]
	ldr	fp, [r3, #-12]
	mov	r8, r6
	ldr	r4, [r6, #-12]
	mov	r5, fp
	mov	fp, r3
	cmp	r5, r4
	bhi	.L596
.L445:
	cbz	r5, .L448
	mov	r2, r5
.L447:
	mov	r1, r6
	mov	r0, fp
	bl	memcmp(PLT)
	cbnz	r0, .L446
.L448:
	subs	r0, r5, r4
	bne	.L446
.L449:
	ldr	r3, [r10, #12]
	movs	r0, #0
	cbz	r3, .L597
.L515:
	mov	r10, r3
	ldr	r6, [r10, #16]
	mov	r8, r6
	ldr	r4, [r6, #-12]
	cmp	r5, r4
	bls	.L445
.L596:
	mov	r2, r4
	cmp	r4, #0
	bne	.L447
	mov	r0, r5
.L446:
	cmp	r0, #0
	bge	.L449
	ldr	r3, [r10, #8]
	movs	r0, #1
	cmp	r3, #0
	bne	.L515
.L597:
	mov	fp, r5
	mov	r5, r10
	mov	r10, r6
	ldr	r6, [sp, #24]
	cmp	r0, #0
	bne	.L598
.L452:
	cmp	r4, fp
	bhi	.L599
	mov	r2, r4
	cbz	r4, .L459
.L457:
	ldr	r1, [sp, #4]
	mov	r0, r8
	bl	memcmp(PLT)
	cmp	r0, #0
	bne	.L458
.L459:
	subs	r0, r4, fp
	bne	.L458
.L460:
	ldr	r3, .L605+40
	ldr	r2, [sp, #8]
	ldr	r3, [r2, r3]
	ldr	r2, [sp, #4]
	sub	r0, r2, #12
	cmp	r0, r3
	bne	.L600
.L464:
	mov	r0, r9
	bl	_ZNSt10filesystem28recursive_directory_iteratorppEv(PLT)
.LEHE45:
	ldr	r2, [r6, #4]
	ldr	r3, [r9, #4]
	cmp	r2, r3
	bne	.L472
.L594:
	mov	r0, r6
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev(PLT)
	mov	r0, r9
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev(PLT)
	ldr	r0, [sp, #20]
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev(PLT)
	ldr	r4, [r7, #12]
	ldr	r3, [sp]
	cmp	r4, r3
	beq	.L480
	ldr	r3, .L605+44
	mov	r8, #32
	ldr	r2, [sp, #8]
	ldr	r5, [r2, r3]
	b	.L473
.L601:
	movs	r2, #1
	mov	r1, r6
.LEHB46:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	mov	r0, r4
	bl	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base(PLT)
	ldr	r3, [sp]
	mov	r4, r0
	cmp	r0, r3
	beq	.L480
.L473:
	ldr	r1, [r4, #16]
	mov	r0, r5
	ldr	r2, [r1, #-12]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i(PLT)
	strb	r8, [r6]
	mov	r3, r0
	ldr	r2, [r0]
	ldr	r2, [r2, #-12]
	add	r3, r3, r2
	ldr	r3, [r3, #8]
	cmp	r3, #0
	bne	.L601
	movs	r1, #32
	bl	_ZNSo3putEc(PLT)
	mov	r0, r4
	bl	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base(PLT)
	ldr	r3, [sp]
	mov	r4, r0
	cmp	r0, r3
	bne	.L473
.L480:
	ldr	r0, .L605+48
.LPIC25:
	add	r0, pc
	adds	r1, r0, #6
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
.LEHE46:
	add	r5, sp, #48
	str	r0, [sp, #44]
	mov	r0, r5
	add	r4, sp, #44
.LEHB47:
	bl	_ZNSt10filesystem4path5_ListC1Ev(PLT)
.LEHE47:
	mov	r0, r4
.LEHB48:
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv(PLT)
.LEHE48:
	add	fp, sp, #52
	ldr	r1, [sp, #16]
	mov	r2, r4
	mov	r0, fp
.LEHB49:
	bl	_ZNSt10filesystemdvERKNS_4pathES2_(PLT)
.LEHE49:
	add	r3, sp, #60
	mov	r1, fp
	mov	r0, r3
	mov	r8, r3
	str	r3, [sp]
.LEHB50:
	bl	_ZNKSt10filesystem4path16lexically_normalEv(PLT)
.LEHE50:
	ldr	r3, .L605+44
	mov	r1, r8
	ldr	r2, [sp, #8]
	ldr	r5, [r2, r3]
	str	r8, [sp]
	mov	r0, r5
.LEHB51:
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE(PLT)
	ldr	r1, .L605+52
	add	r8, sp, #68
	mov	r10, r0
	movs	r2, #2
.LPIC27:
	add	r1, pc
	mov	r0, r8
	bl	_ZNSt10filesystem4pathC1IA8_cS0_EERKT_NS0_6formatE(PLT)
.LEHE51:
	ldrd	r1, r0, [sp, #16]
	mov	r2, r8
.LEHB52:
	bl	_ZNSt10filesystemdvERKNS_4pathES2_(PLT)
.LEHE52:
	ldr	r0, [sp, #20]
.LEHB53:
	bl	_ZNSt10filesystem9file_sizeERKNS_4pathE(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r10
	bl	_ZNSo9_M_insertIyEERSoT_(PLT)
	movs	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
	ldr	r1, .L605+56
	mov	r10, r0
	movs	r2, #2
	ldr	r0, [sp, #12]
.LPIC28:
	add	r1, pc
	bl	_ZNSt10filesystem4pathC1IA8_cS0_EERKT_NS0_6formatE(PLT)
.LEHE53:
	ldrd	r2, r1, [sp, #12]
	mov	r0, r9
.LEHB54:
	bl	_ZNSt10filesystemdvERKNS_4pathES2_(PLT)
.LEHE54:
	mov	r1, r9
	mov	r0, r6
.LEHB55:
	bl	_ZNKSt10filesystem4path9extensionEv(PLT)
.LEHE55:
	mov	r1, r6
	mov	r0, r10
.LEHB56:
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE56:
	mov	r0, r6
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r9
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	ldr	r0, [sp, #12]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	ldr	r0, [sp, #20]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r8
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	ldr	r0, [sp]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, fp
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r4
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	ldr	r0, .L605+60
.LPIC29:
	add	r0, pc
	adds	r1, r0, #2
.LEHB57:
	bl	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0(PLT)
.LEHE57:
	str	r0, [r9]
	ldr	r0, [sp, #28]
.LEHB58:
	bl	_ZNSt10filesystem4path5_ListC1Ev(PLT)
.LEHE58:
	mov	r0, r9
.LEHB59:
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv(PLT)
.LEHE59:
	ldr	r1, [sp, #16]
	mov	r2, r9
	mov	r0, r6
.LEHB60:
	bl	_ZNSt10filesystemdvERKNS_4pathES2_(PLT)
.LEHE60:
	mov	r0, r6
.LEHB61:
	bl	_ZNSt10filesystem9file_sizeERKNS_4pathE(PLT)
.LEHE61:
	mov	r0, r6
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r9
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L510:
	ldr	r4, [sp, #16]
	mov	r0, r4
.LEHB62:
	bl	_ZNSt10filesystem10remove_allERKNS_4pathE(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	_ZNSo9_M_insertIyEERSoT_(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE62:
	ldr	r0, [r7, #8]
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0(PLT)
	mov	r0, r4
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	movs	r0, #0
	add	sp, sp, #388
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L599:
	mov	r0, r4
	cmp	fp, #0
	bne	.L602
.L458:
	cmp	r0, #0
	bge	.L460
	ldr	r3, [sp]
	cmp	r5, r3
	bne	.L603
.L461:
	ldr	r5, [sp]
	movs	r4, #1
.L455:
	movs	r0, #20
.LEHB63:
	bl	_Znwj(PLT)
.LEHE63:
	ldr	r3, [sp, #4]
	mov	r1, r0
	str	r3, [r0, #16]
	mov	r2, r5
	ldr	r3, [sp]
	mov	r0, r4
	bl	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_(PLT)
	ldr	r3, [r7, #20]
	adds	r3, r3, #1
	str	r3, [r7, #20]
	b	.L464
.L598:
	ldr	r2, [r7, #12]
	cmp	r2, r5
	beq	.L604
.L453:
	mov	r0, r5
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(PLT)
	ldr	r8, [r0, #16]
	ldr	r4, [r8, #-12]
	b	.L452
.L519:
	ldr	r3, .L605+40
	ldr	r2, [sp, #8]
	ldr	r5, [r7, #8]
	ldr	r3, [r2, r3]
	adds	r3, r3, #12
	str	r3, [sp, #4]
	cmp	r5, #0
	bne	.L476
.L595:
	ldr	r3, [r7, #12]
	ldr	r5, [sp]
	cmp	r3, r5
	beq	.L461
	ldr	r3, [sp, #4]
	ldr	fp, [r3, #-12]
	b	.L453
.L602:
	mov	r2, fp
	b	.L457
.L604:
	ldr	r3, [sp]
	cmp	r5, r3
	beq	.L461
	mov	r1, r10
.L512:
	ldr	r4, [r1, #-12]
	mov	r2, fp
	cmp	fp, r4
	it	cs
	movcs	r2, r4
	cbz	r2, .L465
	ldr	r0, [sp, #4]
	bl	memcmp(PLT)
	cbz	r0, .L465
.L466:
	cmp	r0, #0
	ite	ge
	movge	r0, #1
	movlt	r0, #-1
.L467:
	lsrs	r4, r0, #31
	b	.L455
.L600:
	ldr	r3, .L605+64
	ldr	r2, [sp, #8]
	ldr	r3, [r2, r3]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L469
	ldr	r1, [sp, #4]
	ldr	r3, [r1, #-4]
	subs	r2, r3, #1
	str	r2, [r1, #-4]
.L470:
	cmp	r3, #0
	bgt	.L464
	ldr	r3, [sp, #4]
	ldr	r1, [r3, #-8]
	adds	r1, r1, #13
	bl	_ZdlPvj(PLT)
	b	.L464
.L469:
	ldr	r3, [sp, #4]
	dmb	ish
	subs	r2, r3, #4
.L592:
	ldrex	r3, [r2]
	subs	r1, r3, #1
	strex	r4, r1, [r2]
	cmp	r4, #0
	bne	.L592
	dmb	ish
	b	.L470
.L465:
	subs	r0, fp, r4
	beq	.L467
	b	.L466
.L603:
	ldr	r1, [r5, #16]
	b	.L512
.L544:
.L430:
	ldr	r3, [sp, #16]
	ldr	r0, [r3]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.LEHB64:
	bl	__cxa_end_cleanup(PLT)
.L535:
.L503:
	mov	r0, r8
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L504:
	ldr	r0, [sp]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L505:
	mov	r0, fp
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L506:
	mov	r0, r4
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L484:
	ldr	r0, [r7, #8]
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0(PLT)
.L493:
	ldr	r0, [sp, #16]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	bl	__cxa_end_cleanup(PLT)
.LEHE64:
.L534:
	b	.L504
.L533:
	b	.L505
.L532:
	b	.L506
.L553:
	mov	r0, r5
	bl	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev(PLT)
.L483:
	ldr	r0, [r4]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	b	.L484
.L528:
	mov	r0, r7
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev(PLT)
.L441:
	mov	r0, r6
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L495:
	mov	r0, r9
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L434:
	ldr	r0, [sp, #12]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L496:
	ldr	r0, [sp, #20]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	b	.L493
.L550:
	ldr	r3, .L605+68
	ldr	r2, [sp, #8]
	ldr	r0, [sp]
	ldr	r3, [r2, r3]
	adds	r3, r3, #8
	str	r3, [r7, #4]
.LEHB65:
	bl	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv(PLT)
.LEHE65:
.L439:
	add	r0, sp, #168
	bl	_ZNSt12__basic_fileIcED1Ev(PLT)
	ldr	r3, .L605+72
	ldr	r2, [sp, #8]
	add	r0, sp, #140
	ldr	r3, [r2, r3]
	adds	r3, r3, #8
	str	r3, [r7, #4]
	bl	_ZNSt6localeD1Ev(PLT)
.L437:
	ldr	r3, [r8, #-12]
	ldr	r2, [sp, #4]
	str	r8, [r7]
	str	r2, [r7, r3]
.L440:
	ldr	r3, [sp, #24]
	mov	r0, r4
	adds	r3, r3, #8
	str	r3, [r7, #140]
	bl	_ZNSt8ios_baseD2Ev(PLT)
	b	.L441
.L549:
	b	.L437
.L548:
	b	.L440
.L551:
	bl	__cxa_begin_catch(PLT)
	bl	__cxa_end_catch(PLT)
	b	.L439
.L527:
	b	.L495
.L547:
	ldr	r0, [sp, #28]
	bl	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev(PLT)
.L433:
	ldr	r0, [r9]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	b	.L434
.L546:
	b	.L433
.L526:
	b	.L434
.L525:
	b	.L496
.L524:
	mov	r0, r7
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L490:
	mov	r0, r6
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L491:
	mov	r0, r9
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L492:
	ldr	r0, [sp, #12]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	b	.L493
.L523:
	b	.L490
.L541:
	mov	r4, r0
	mov	r6, r1
.L508:
	mov	r0, r9
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	mov	r0, r4
	mov	r3, r6
.L488:
	cmp	r3, #1
	bne	.L484
	bl	__cxa_begin_catch(PLT)
	ldr	r3, [r0]
	mov	r4, r0
	ldr	r3, [r3, #8]
	blx	r3
	mov	r1, r0
	mov	r0, r5
.LEHB66:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(PLT)
	mov	r3, r0
	mov	r0, r4
	mov	r4, r3
	bl	_ZNKSt10filesystem16filesystem_error5path1Ev(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE(PLT)
	movs	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(PLT)
.LEHE66:
.LEHB67:
	bl	__cxa_end_catch(PLT)
.LEHE67:
	b	.L510
.L555:
	mov	r4, r0
	ldr	r0, [sp, #28]
	mov	r6, r1
	bl	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev(PLT)
.L487:
	ldr	r0, [r9]
	subs	r0, r0, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
	mov	r0, r4
	mov	r3, r6
	b	.L488
.L552:
	b	.L483
.L538:
.L500:
	mov	r0, r9
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L501:
	ldr	r0, [sp, #12]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
.L502:
	ldr	r0, [sp, #20]
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	b	.L503
.L537:
	b	.L501
.L536:
	b	.L502
.L531:
	b	.L484
.L540:
	mov	r3, r1
	b	.L488
.L539:
	mov	r0, r6
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	b	.L500
.L554:
	mov	r4, r0
	mov	r6, r1
	b	.L487
.L521:
	b	.L492
.L520:
	b	.L493
.L545:
	mov	r0, r4
	bl	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev(PLT)
	b	.L430
.L530:
	b	.L498
.L542:
	mov	r4, r0
	mov	r0, r6
	mov	r6, r1
	bl	_ZNSt10filesystem4pathD1Ev(PLT)
	b	.L508
.L529:
	ldr	r3, [sp, #4]
	sub	r0, r3, #12
	bl	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0(PLT)
.L498:
	mov	r0, r6
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev(PLT)
	mov	r0, r9
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev(PLT)
	ldr	r0, [sp, #20]
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev(PLT)
	b	.L484
.L522:
	b	.L491
.L543:
	bl	__cxa_end_catch(PLT)
	b	.L484
.L606:
	.align	2
.L605:
	.word	.LC4-(.LPIC17+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC16+4)
	.word	.LC5-(.LPIC19+4)
	.word	.LC6-(.LPIC20+4)
	.word	.LC5-(.LPIC21+4)
	.word	.LC7-(.LPIC22+4)
	.word	_ZTVSt9basic_iosIcSt11char_traitsIcEE(GOT)
	.word	_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE(GOT)
	.word	_ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(GOT)
	.word	.LC8-(.LPIC24+4)
	.word	_ZNSs4_Rep20_S_empty_rep_storageE(GOT)
	.word	_ZSt4cout(GOT)
	.word	.LC9-(.LPIC25+4)
	.word	.LC10-(.LPIC27+4)
	.word	.LC10-(.LPIC28+4)
	.word	.LC11-(.LPIC29+4)
	.word	__libc_single_threaded(GOT)
	.word	_ZTVSt13basic_filebufIcSt11char_traitsIcEE(GOT)
	.word	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT)
	.personality	__gxx_personality_v0
	.handlerdata
	.align	2
.LLSDA12102:
	.byte	0xff
	.byte	0x90
	.uleb128 .LLSDATT12102-.LLSDATTD12102
.LLSDATTD12102:
	.byte	0x1
	.uleb128 .LLSDACSE12102-.LLSDACSB12102
.LLSDACSB12102:
	.uleb128 .LEHB26-.LFB12102
	.uleb128 .LEHE26-.LEHB26
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB27-.LFB12102
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L544-.LFB12102
	.uleb128 0
	.uleb128 .LEHB28-.LFB12102
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L545-.LFB12102
	.uleb128 0
	.uleb128 .LEHB29-.LFB12102
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L520-.LFB12102
	.uleb128 0
	.uleb128 .LEHB30-.LFB12102
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L521-.LFB12102
	.uleb128 0
	.uleb128 .LEHB31-.LFB12102
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L522-.LFB12102
	.uleb128 0
	.uleb128 .LEHB32-.LFB12102
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L523-.LFB12102
	.uleb128 0
	.uleb128 .LEHB33-.LFB12102
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L524-.LFB12102
	.uleb128 0
	.uleb128 .LEHB34-.LFB12102
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L520-.LFB12102
	.uleb128 0
	.uleb128 .LEHB35-.LFB12102
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L525-.LFB12102
	.uleb128 0
	.uleb128 .LEHB36-.LFB12102
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L526-.LFB12102
	.uleb128 0
	.uleb128 .LEHB37-.LFB12102
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L546-.LFB12102
	.uleb128 0
	.uleb128 .LEHB38-.LFB12102
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L547-.LFB12102
	.uleb128 0
	.uleb128 .LEHB39-.LFB12102
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L527-.LFB12102
	.uleb128 0
	.uleb128 .LEHB40-.LFB12102
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L548-.LFB12102
	.uleb128 0
	.uleb128 .LEHB41-.LFB12102
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L549-.LFB12102
	.uleb128 0
	.uleb128 .LEHB42-.LFB12102
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L550-.LFB12102
	.uleb128 0
	.uleb128 .LEHB43-.LFB12102
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L528-.LFB12102
	.uleb128 0
	.uleb128 .LEHB44-.LFB12102
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L531-.LFB12102
	.uleb128 0
	.uleb128 .LEHB45-.LFB12102
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L530-.LFB12102
	.uleb128 0
	.uleb128 .LEHB46-.LFB12102
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L531-.LFB12102
	.uleb128 0
	.uleb128 .LEHB47-.LFB12102
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L552-.LFB12102
	.uleb128 0
	.uleb128 .LEHB48-.LFB12102
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L553-.LFB12102
	.uleb128 0
	.uleb128 .LEHB49-.LFB12102
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L532-.LFB12102
	.uleb128 0
	.uleb128 .LEHB50-.LFB12102
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L533-.LFB12102
	.uleb128 0
	.uleb128 .LEHB51-.LFB12102
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L534-.LFB12102
	.uleb128 0
	.uleb128 .LEHB52-.LFB12102
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L535-.LFB12102
	.uleb128 0
	.uleb128 .LEHB53-.LFB12102
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L536-.LFB12102
	.uleb128 0
	.uleb128 .LEHB54-.LFB12102
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L537-.LFB12102
	.uleb128 0
	.uleb128 .LEHB55-.LFB12102
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L538-.LFB12102
	.uleb128 0
	.uleb128 .LEHB56-.LFB12102
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L539-.LFB12102
	.uleb128 0
	.uleb128 .LEHB57-.LFB12102
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L540-.LFB12102
	.uleb128 0x3
	.uleb128 .LEHB58-.LFB12102
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L554-.LFB12102
	.uleb128 0x3
	.uleb128 .LEHB59-.LFB12102
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L555-.LFB12102
	.uleb128 0x3
	.uleb128 .LEHB60-.LFB12102
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L541-.LFB12102
	.uleb128 0x3
	.uleb128 .LEHB61-.LFB12102
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L542-.LFB12102
	.uleb128 0x3
	.uleb128 .LEHB62-.LFB12102
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L531-.LFB12102
	.uleb128 0
	.uleb128 .LEHB63-.LFB12102
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L529-.LFB12102
	.uleb128 0
	.uleb128 .LEHB64-.LFB12102
	.uleb128 .LEHE64-.LEHB64
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB65-.LFB12102
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L551-.LFB12102
	.uleb128 0x5
	.uleb128 .LEHB66-.LFB12102
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L543-.LFB12102
	.uleb128 0
	.uleb128 .LEHB67-.LFB12102
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L531-.LFB12102
	.uleb128 0
.LLSDACSE12102:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.byte	0x2
	.byte	0
	.align	2
	.word	0
	.word	_ZTINSt10filesystem16filesystem_errorE(TARGET2)
.LLSDATT12102:
	.section	.text.startup
	.fnend
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
