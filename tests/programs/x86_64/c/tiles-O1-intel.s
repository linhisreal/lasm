	.file	"tiles.c"
	.intel_syntax noprefix
	.text
	.type	next, @function
next:
.LFB6482:
	.cfi_startproc
	imul	eax, DWORD PTR seed[rip], 1664525
	add	eax, 1013904223
	mov	DWORD PTR seed[rip], eax
	shr	eax, 8
	ret
	.cfi_endproc
.LFE6482:
	.size	next, .-next
	.type	brain, @function
brain:
.LFB6484:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	ebx, edi
	call	next
	test	ebx, ebx
	je	.L11
	cmp	ebx, 1
	je	.L12
	cmp	ebx, 2
	je	.L13
	mov	edx, eax
	mov	ecx, 2987803337
	imul	rdx, rcx
	shr	rdx, 36
	imul	edx, edx, 23
	cmp	eax, edx
	je	.L8
	and	eax, 33023
	or	ah, 63
	jmp	.L2
.L11:
	and	eax, 33023
	or	ah, 63
.L2:
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L12:
	.cfi_restore_state
	movzx	eax, ax
	jmp	.L2
.L13:
	mov	edx, eax
	and	edx, 33023
	and	eax, 65536
	cmp	eax, 1
	sbb	eax, eax
	and	eax, 16000
	sub	eax, -128
	or	eax, edx
	jmp	.L2
.L8:
	mov	eax, eax
	mov	edx, 2987803337
	imul	rax, rdx
	shr	rax, 36
	mov	edx, eax
	mov	ecx, 2863311531
	imul	rdx, rcx
	shr	rdx, 35
	lea	edx, [rdx+rdx*2]
	sal	edx, 2
	sub	eax, edx
	lea	rdx, special.0[rip]
	movzx	eax, WORD PTR [rdx+rax*2]
	jmp	.L2
	.cfi_endproc
.LFE6484:
	.size	brain, .-brain
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s %08x %08x %08x\n"
	.text
	.type	show, @function
show:
.LFB6485:
	.cfi_startproc
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	mov	rsi, rdi
	lea	rdx, c[rip]
	mov	ecx, 128
	movabs	rax, 6148914691236517205
	mov	rdi, rdx
	rep stosq
	mov	eax, 64
#APP
# 50 "tiles.c" 1
	tilestored	[rdx+rax*1], %tmm0
# 0 "" 2
#NO_APP
	mov	rax, rdx
	mov	r9d, -2128831035
.L15:
	xor	r9d, DWORD PTR [rax]
	imul	r9d, r9d, 16777619
	add	rax, 4
	cmp	rax, rdi
	jne	.L15
	mov	r8d, DWORD PTR c[rip+68]
	mov	ecx, DWORD PTR c[rip]
	mov	rdx, rsi
	lea	rsi, .LC0[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6485:
	.size	show, .-show
	.section	.rodata.str1.1
.LC1:
	.string	"%d %d %d\n"
.LC2:
	.string	"ssd"
.LC3:
	.string	"sud"
.LC4:
	.string	"usd"
.LC5:
	.string	"uud"
.LC6:
	.string	"zero"
.LC7:
	.string	"bf16"
.LC8:
	.string	"again"
.LC9:
	.string	"back"
.LC10:
	.string	"%x %x\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6486:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 168
	.cfi_def_cfa_offset 224
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 152[rsp], rax
	xor	eax, eax
	mov	edx, 18
	mov	esi, 4131
	mov	edi, 158
	call	syscall@PLT
	mov	rdx, rax
	mov	eax, 1
	test	rdx, rdx
	jne	.L18
	lea	rax, sizes.1[rip]
	mov	QWORD PTR 8[rsp], rax
	jmp	.L24
.L23:
	add	QWORD PTR 8[rsp], 3
	mov	rax, QWORD PTR 8[rsp]
	lea	rcx, sizes.1[rip+15]
	cmp	rcx, rax
	je	.L31
.L24:
	mov	rax, QWORD PTR 8[rsp]
	movzx	ebx, BYTE PTR [rax]
	movzx	ebp, BYTE PTR 1[rax]
	movzx	ecx, BYTE PTR 2[rax]
	pxor	xmm0, xmm0
	movups	XMMWORD PTR 17[rsp], xmm0
	movups	XMMWORD PTR 33[rsp], xmm0
	movups	XMMWORD PTR 49[rsp], xmm0
	movups	XMMWORD PTR 64[rsp], xmm0
	mov	BYTE PTR 16[rsp], 1
	mov	BYTE PTR 64[rsp], bl
	movzx	edx, bpl
	mov	WORD PTR 32[rsp], dx
	mov	BYTE PTR 65[rsp], bl
	movzx	eax, cl
	sal	eax, 2
	mov	WORD PTR 34[rsp], ax
	mov	BYTE PTR 66[rsp], cl
	mov	WORD PTR 36[rsp], dx
	lea	rdi, 16[rsp]
	ldtilecfg	ZMMWORD PTR [rdi]
	lea	rsi, 80[rsp]
	sttilecfg	ZMMWORD PTR 80[rsp]
	mov	edx, 64
	call	memcmp@PLT
	mov	r8d, eax
	movzx	ecx, bpl
	movzx	edx, bl
	lea	rsi, .LC1[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	ebx, 0
.L20:
	call	next
	imul	eax, eax, 77773
	lea	rsi, a[rip]
	mov	DWORD PTR [rsi+rbx], eax
	call	next
	imul	eax, eax, 77773
	lea	rcx, b[rip]
	mov	DWORD PTR [rcx+rbx], eax
	call	next
	lea	rdx, c[rip]
	mov	DWORD PTR [rdx+rbx], eax
	add	rbx, 4
	cmp	rbx, 1024
	jne	.L20
	mov	eax, 64
	lea	rsi, a[rip]
#APP
# 74 "tiles.c" 1
	tileloadd	%tmm1, [rsi+rax*1]
# 0 "" 2
#NO_APP
	lea	rcx, b[rip]
#APP
# 75 "tiles.c" 1
	tileloaddt1	%tmm2, [rcx+rax*1]
# 0 "" 2
# 76 "tiles.c" 1
	tileloadd	%tmm0, [rdx+rax*1]
# 0 "" 2
# 77 "tiles.c" 1
	tdpbssd	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rdi, .LC2[rip]
	call	show
#APP
# 79 "tiles.c" 1
	tdpbsud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rdi, .LC3[rip]
	call	show
#APP
# 81 "tiles.c" 1
	tdpbusd	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rdi, .LC4[rip]
	call	show
#APP
# 83 "tiles.c" 1
	tdpbuud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rdi, .LC5[rip]
	call	show
#APP
# 85 "tiles.c" 1
	tilezero	%tmm0
# 0 "" 2
# 86 "tiles.c" 1
	tdpbuud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rdi, .LC6[rip]
	call	show
	mov	r12d, 0
	lea	r15, a[rip+1024]
.L21:
	lea	rbp, a[rip]
	lea	r13, b[rip]
	lea	r14, c[rip]
.L22:
	mov	edi, r12d
	call	brain
	sal	eax, 16
	mov	DWORD PTR 0[rbp], eax
	mov	edi, r12d
	call	brain
	or	DWORD PTR 0[rbp], eax
	mov	edi, r12d
	call	brain
	sal	eax, 16
	mov	DWORD PTR 0[r13], eax
	mov	edi, r12d
	call	brain
	or	DWORD PTR 0[r13], eax
	mov	edi, r12d
	call	brain
	mov	ebx, eax
	call	next
	sal	ebx, 16
	movzx	eax, ax
	or	ebx, eax
	mov	DWORD PTR [r14], ebx
	add	rbp, 4
	add	r13, 4
	add	r14, 4
	cmp	rbp, r15
	jne	.L22
	mov	eax, 64
	lea	rsi, a[rip]
#APP
# 96 "tiles.c" 1
	tileloadd	%tmm1, [rsi+rax*1]
# 0 "" 2
#NO_APP
	lea	rcx, b[rip]
#APP
# 97 "tiles.c" 1
	tileloadd	%tmm2, [rcx+rax*1]
# 0 "" 2
#NO_APP
	lea	rdx, c[rip]
#APP
# 98 "tiles.c" 1
	tileloadd	%tmm0, [rdx+rax*1]
# 0 "" 2
# 99 "tiles.c" 1
	tdpbf16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rdi, .LC7[rip]
	call	show
#APP
# 101 "tiles.c" 1
	tdpbf16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rdi, .LC8[rip]
	call	show
	add	r12d, 1
	cmp	r12d, 4
	jne	.L21
	jmp	.L23
.L31:
	lea	rax, a[rip+512]
	mov	rdx, -32
#APP
# 106 "tiles.c" 1
	tileloadd	%tmm0, [rax+rdx*1]
# 0 "" 2
#NO_APP
	lea	rdi, .LC9[rip]
	call	show
#APP
# 56 "/usr/lib/gcc/x86_64-linux-gnu/13/include/amxtileintrin.h" 1
	tilerelease
# 0 "" 2
#NO_APP
	lea	rdx, c[rip]
	mov	ecx, 128
	movabs	rax, 72340172838076673
	mov	rdi, rdx
	rep stosq
	sttilecfg	ZMMWORD PTR c[rip]
	mov	ecx, DWORD PTR c[rip+60]
	mov	edx, DWORD PTR c[rip]
	lea	rsi, .LC10[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	eax, 0
.L18:
	mov	rdx, QWORD PTR 152[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L32
	add	rsp, 168
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L32:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6486:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	special.0, @object
	.size	special.0, 24
special.0:
	.value	0
	.value	-32768
	.value	1
	.value	-32641
	.value	128
	.value	32639
	.value	-129
	.value	32640
	.value	-128
	.value	32705
	.value	-94
	.value	32643
	.align 8
	.type	sizes.1, @object
	.size	sizes.1, 15
sizes.1:
	.ascii	"\020@\020"
	.ascii	"\001\004\001"
	.ascii	"\005\f\007"
	.ascii	"\020\b\003"
	.ascii	"\003<\020"
	.local	c
	.comm	c,1024,32
	.local	b
	.comm	b,1024,32
	.local	a
	.comm	a,1024,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	12345
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
