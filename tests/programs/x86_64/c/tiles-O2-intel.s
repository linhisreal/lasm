	.file	"tiles.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	brain, @function
brain:
.LFB6484:
	.cfi_startproc
	imul	eax, DWORD PTR seed[rip], 1664525
	add	eax, 1013904223
	mov	DWORD PTR seed[rip], eax
	shr	eax, 8
	test	edi, edi
	je	.L9
	cmp	edi, 1
	je	.L11
	cmp	edi, 2
	je	.L12
	imul	edx, eax, -373475417
	cmp	edx, 186737708
	ja	.L9
	mov	edx, 2987803337
	mov	ecx, 2863311531
	imul	rax, rdx
	shr	rax, 36
	mov	edx, eax
	imul	rdx, rcx
	shr	rdx, 35
	lea	edx, [rdx+rdx*2]
	sal	edx, 2
	sub	eax, edx
	lea	rdx, special.0[rip]
	movzx	eax, WORD PTR [rdx+rax*2]
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	and	eax, 33023
	or	ah, 63
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	mov	edx, eax
	and	eax, 65536
	and	edx, 33023
	cmp	eax, 1
	sbb	eax, eax
	and	eax, 16000
	sub	eax, -128
	or	eax, edx
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movzx	eax, ax
	ret
	.cfi_endproc
.LFE6484:
	.size	brain, .-brain
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s %08x %08x %08x\n"
	.text
	.p2align 4
	.type	show, @function
show:
.LFB6485:
	.cfi_startproc
	lea	rdx, c[rip]
	mov	rsi, rdi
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
	mov	r9d, -2128831035
	mov	rax, rdx
	.p2align 4,,10
	.p2align 3
.L14:
	xor	r9d, DWORD PTR [rax]
	add	rax, 4
	imul	r9d, r9d, 16777619
	cmp	rdi, rax
	jne	.L14
	mov	ecx, DWORD PTR c[rip]
	mov	rdx, rsi
	mov	edi, 2
	xor	eax, eax
	mov	r8d, DWORD PTR c[rip+68]
	lea	rsi, .LC0[rip]
	jmp	__printf_chk@PLT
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
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6486:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	edx, 18
	mov	esi, 4131
	mov	edi, 158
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
	sub	rsp, 184
	.cfi_def_cfa_offset 240
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 168[rsp], rax
	xor	eax, eax
	call	syscall@PLT
	mov	rdx, rax
	mov	eax, 1
	test	rdx, rdx
	jne	.L16
	lea	rax, 32[rsp]
	lea	r13, a[rip]
	mov	QWORD PTR 16[rsp], rax
	lea	rax, 96[rsp]
	lea	r9, sizes.1[rip]
	mov	QWORD PTR 24[rsp], rax
	lea	r12, b[rip]
	lea	rbp, c[rip]
	lea	rbx, 1024[r13]
.L22:
	movzx	r14d, BYTE PTR [r9]
	movzx	esi, BYTE PTR 2[r9]
	pxor	xmm0, xmm0
	mov	QWORD PTR 8[rsp], r9
	movzx	edx, BYTE PTR 1[r9]
	movups	XMMWORD PTR 65[rsp], xmm0
	mov	rdi, QWORD PTR 16[rsp]
	movzx	eax, r14b
	mov	ecx, r14d
	movups	XMMWORD PTR 80[rsp], xmm0
	mov	ah, cl
	movups	XMMWORD PTR 49[rsp], xmm0
	mov	r15d, edx
	mov	WORD PTR 80[rsp], ax
	movzx	eax, sil
	sal	eax, 2
	movups	XMMWORD PTR 33[rsp], xmm0
	mov	BYTE PTR 32[rsp], 1
	mov	WORD PTR 48[rsp], dx
	mov	WORD PTR 50[rsp], ax
	mov	BYTE PTR 82[rsp], sil
	mov	WORD PTR 52[rsp], dx
	ldtilecfg	ZMMWORD PTR [rdi]
	mov	rax, QWORD PTR 24[rsp]
	sttilecfg	ZMMWORD PTR [rax]
	mov	edx, 64
	mov	rsi, rax
	call	memcmp@PLT
	movzx	edx, r14b
	movzx	ecx, r15b
	lea	rsi, .LC1[rip]
	mov	r8d, eax
	mov	edi, 2
	xor	eax, eax
	call	__printf_chk@PLT
	mov	eax, DWORD PTR seed[rip]
	mov	r9, QWORD PTR 8[rsp]
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L18:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	ecx, eax
	imul	eax, eax, 1664525
	shr	ecx, 8
	imul	ecx, ecx, 77773
	add	eax, 1013904223
	mov	DWORD PTR 0[r13+rdx], ecx
	mov	ecx, eax
	imul	eax, eax, 1664525
	shr	ecx, 8
	imul	ecx, ecx, 77773
	add	eax, 1013904223
	mov	DWORD PTR [r12+rdx], ecx
	mov	ecx, eax
	shr	ecx, 8
	mov	DWORD PTR 0[rbp+rdx], ecx
	add	rdx, 4
	cmp	rdx, 1024
	jne	.L18
	mov	DWORD PTR seed[rip], eax
	mov	eax, 64
	mov	QWORD PTR 8[rsp], r9
#APP
# 74 "tiles.c" 1
	tileloadd	%tmm1, [r13+rax*1]
# 0 "" 2
# 75 "tiles.c" 1
	tileloaddt1	%tmm2, [r12+rax*1]
# 0 "" 2
# 76 "tiles.c" 1
	tileloadd	%tmm0, [rbp+rax*1]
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
	xor	r15d, r15d
	mov	r14d, 64
	call	show
.L19:
	lea	rsi, a[rip]
	lea	r9, b[rip]
	lea	r10, c[rip]
	.p2align 4,,10
	.p2align 3
.L20:
	mov	edi, r15d
	add	r10, 4
	call	brain
	sal	eax, 16
	mov	DWORD PTR [rsi], eax
	call	brain
	or	DWORD PTR [rsi], eax
	add	rsi, 4
	call	brain
	sal	eax, 16
	mov	DWORD PTR [r9], eax
	call	brain
	or	DWORD PTR [r9], eax
	add	r9, 4
	call	brain
	imul	edx, DWORD PTR seed[rip], 1664525
	sal	eax, 16
	add	edx, 1013904223
	mov	DWORD PTR seed[rip], edx
	shr	edx, 8
	movzx	edx, dx
	or	edx, eax
	mov	DWORD PTR -4[r10], edx
	cmp	rbx, rsi
	jne	.L20
#APP
# 96 "tiles.c" 1
	tileloadd	%tmm1, [r13+r14*1]
# 0 "" 2
# 97 "tiles.c" 1
	tileloadd	%tmm2, [r12+r14*1]
# 0 "" 2
# 98 "tiles.c" 1
	tileloadd	%tmm0, [rbp+r14*1]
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
	add	r15d, 1
	call	show
	cmp	r15d, 4
	jne	.L19
	mov	r9, QWORD PTR 8[rsp]
	lea	rax, sizes.1[rip+15]
	add	r9, 3
	cmp	r9, rax
	jne	.L22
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
	movabs	rax, 72340172838076673
	mov	rdi, rbp
	mov	ecx, 128
	rep stosq
	sttilecfg	ZMMWORD PTR c[rip]
	mov	ecx, DWORD PTR c[rip+60]
	mov	edx, DWORD PTR c[rip]
	xor	eax, eax
	lea	rsi, .LC10[rip]
	mov	edi, 2
	call	__printf_chk@PLT
	xor	eax, eax
.L16:
	mov	rdx, QWORD PTR 168[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L30
	add	rsp, 184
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
.L30:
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
