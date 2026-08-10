	.file	"tiles.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %d %d\n"
.LC1:
	.string	"ssd"
.LC2:
	.string	"%s %08x %08x %08x\n"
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
	sub	rsp, 200
	.cfi_def_cfa_offset 256
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 184[rsp], rax
	xor	eax, eax
	call	syscall@PLT
	mov	rdx, rax
	mov	eax, 1
	test	rdx, rdx
	jne	.L1
	lea	rax, sizes.1[rip]
	lea	r10, c[rip]
	mov	QWORD PTR 8[rsp], rax
	lea	rax, 48[rsp]
	lea	r13, a[rip]
	mov	rbp, r10
	mov	QWORD PTR 32[rsp], rax
	lea	rax, 112[rsp]
	lea	r12, b[rip]
	mov	QWORD PTR 24[rsp], rax
.L38:
	mov	rax, QWORD PTR 8[rsp]
	pxor	xmm0, xmm0
	mov	rdi, QWORD PTR 32[rsp]
	mov	QWORD PTR [rsp], r10
	movups	XMMWORD PTR 81[rsp], xmm0
	movzx	ebx, BYTE PTR [rax]
	movzx	edx, BYTE PTR 1[rax]
	movups	XMMWORD PTR 96[rsp], xmm0
	movzx	ecx, BYTE PTR 2[rax]
	movups	XMMWORD PTR 65[rsp], xmm0
	movzx	eax, bl
	movups	XMMWORD PTR 49[rsp], xmm0
	mov	r14d, edx
	mov	ah, bl
	mov	BYTE PTR 48[rsp], 1
	mov	WORD PTR 96[rsp], ax
	movzx	eax, cl
	sal	eax, 2
	mov	WORD PTR 64[rsp], dx
	mov	WORD PTR 66[rsp], ax
	mov	BYTE PTR 98[rsp], cl
	mov	WORD PTR 68[rsp], dx
	ldtilecfg	ZMMWORD PTR [rdi]
	mov	rax, QWORD PTR 24[rsp]
	sttilecfg	ZMMWORD PTR [rax]
	mov	edx, 64
	mov	rsi, rax
	call	memcmp@PLT
	movzx	edx, bl
	movzx	ecx, r14b
	lea	rsi, .LC0[rip]
	mov	r8d, eax
	mov	edi, 2
	xor	eax, eax
	call	__printf_chk@PLT
	mov	eax, DWORD PTR seed[rip]
	mov	r10, QWORD PTR [rsp]
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L3:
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
	mov	DWORD PTR [r10+rdx], ecx
	add	rdx, 4
	cmp	rdx, 1024
	jne	.L3
	mov	DWORD PTR seed[rip], eax
	mov	edx, 64
#APP
# 74 "tiles.c" 1
	tileloadd	%tmm1, [r13+rdx*1]
# 0 "" 2
# 75 "tiles.c" 1
	tileloaddt1	%tmm2, [r12+rdx*1]
# 0 "" 2
# 76 "tiles.c" 1
	tileloadd	%tmm0, [r10+rdx*1]
# 0 "" 2
# 77 "tiles.c" 1
	tdpbssd	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	movabs	rax, 6148914691236517205
	mov	rdi, r10
	mov	ecx, 128
	rep stosq
	mov	rbx, rdi
#APP
# 50 "tiles.c" 1
	tilestored	[r10+rdx*1], %tmm0
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	r9d, -2128831035
	mov	QWORD PTR 40[rsp], rax
	.p2align 4,,10
	.p2align 3
.L4:
	xor	r9d, DWORD PTR [rax]
	add	rax, 4
	imul	r9d, r9d, 16777619
	cmp	rax, rbx
	jne	.L4
	mov	ecx, DWORD PTR 0[rbp]
	mov	r8d, DWORD PTR c[rip+68]
	xor	eax, eax
	lea	rdx, .LC1[rip]
	lea	rsi, .LC2[rip]
	mov	edi, 2
	call	__printf_chk@PLT
#APP
# 79 "tiles.c" 1
	tdpbsud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	movabs	rax, 6148914691236517205
	mov	rdi, rbp
	mov	ecx, 128
	rep stosq
	mov	eax, 64
#APP
# 50 "tiles.c" 1
	tilestored	[rbp+rax*1], %tmm0
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	r9d, -2128831035
	.p2align 4,,10
	.p2align 3
.L5:
	xor	r9d, DWORD PTR [rax]
	add	rax, 4
	imul	r9d, r9d, 16777619
	cmp	rax, rbx
	jne	.L5
	mov	ecx, DWORD PTR 0[rbp]
	mov	r8d, DWORD PTR c[rip+68]
	xor	eax, eax
	lea	rdx, .LC3[rip]
	lea	rsi, .LC2[rip]
	mov	edi, 2
	call	__printf_chk@PLT
#APP
# 81 "tiles.c" 1
	tdpbusd	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	movabs	rax, 6148914691236517205
	mov	rdi, rbp
	mov	ecx, 128
	rep stosq
	mov	eax, 64
#APP
# 50 "tiles.c" 1
	tilestored	[rbp+rax*1], %tmm0
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	r9d, -2128831035
	.p2align 4,,10
	.p2align 3
.L6:
	xor	r9d, DWORD PTR [rax]
	add	rax, 4
	imul	r9d, r9d, 16777619
	cmp	rax, rbx
	jne	.L6
	mov	ecx, DWORD PTR 0[rbp]
	mov	r8d, DWORD PTR c[rip+68]
	xor	eax, eax
	lea	rdx, .LC4[rip]
	lea	rsi, .LC2[rip]
	mov	edi, 2
	call	__printf_chk@PLT
#APP
# 83 "tiles.c" 1
	tdpbuud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	movabs	rax, 6148914691236517205
	mov	rdi, rbp
	mov	ecx, 128
	rep stosq
	mov	eax, 64
#APP
# 50 "tiles.c" 1
	tilestored	[rbp+rax*1], %tmm0
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	r9d, -2128831035
	.p2align 4,,10
	.p2align 3
.L7:
	xor	r9d, DWORD PTR [rax]
	add	rax, 4
	imul	r9d, r9d, 16777619
	cmp	rax, rbx
	jne	.L7
	mov	ecx, DWORD PTR 0[rbp]
	mov	r8d, DWORD PTR c[rip+68]
	xor	eax, eax
	lea	rdx, .LC5[rip]
	lea	rsi, .LC2[rip]
	mov	edi, 2
	call	__printf_chk@PLT
#APP
# 85 "tiles.c" 1
	tilezero	%tmm0
# 0 "" 2
# 86 "tiles.c" 1
	tdpbuud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	movabs	rax, 6148914691236517205
	mov	rdi, rbp
	mov	ecx, 128
	rep stosq
	mov	eax, 64
#APP
# 50 "tiles.c" 1
	tilestored	[rbp+rax*1], %tmm0
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	r10, rbp
	mov	r9d, -2128831035
	.p2align 4,,10
	.p2align 3
.L8:
	xor	r9d, DWORD PTR [rax]
	add	rax, 4
	imul	r9d, r9d, 16777619
	cmp	rax, rbx
	jne	.L8
	mov	ecx, DWORD PTR 0[rbp]
	mov	r8d, DWORD PTR c[rip+68]
	xor	eax, eax
	mov	QWORD PTR [rsp], r10
	lea	rdx, .LC6[rip]
	lea	rsi, .LC2[rip]
	mov	edi, 2
	call	__printf_chk@PLT
	mov	eax, DWORD PTR seed[rip]
	mov	r10, QWORD PTR [rsp]
	xor	ecx, ecx
	.p2align 4,,10
	.p2align 3
.L9:
	imul	eax, eax, 1664525
	lea	edx, 1013904223[rax]
	imul	eax, edx, 1664525
	sal	edx, 8
	and	edx, -2130771968
	add	eax, 1013904223
	mov	esi, eax
	imul	eax, eax, 1664525
	shr	esi, 8
	and	esi, 33023
	or	edx, esi
	add	eax, 1013904223
	or	edx, 1056980736
	mov	DWORD PTR 0[r13+rcx], edx
	imul	edx, eax, 1664525
	sal	eax, 8
	and	eax, -2130771968
	add	edx, 1013904223
	mov	esi, edx
	imul	edx, edx, 1664525
	shr	esi, 8
	and	esi, 33023
	or	eax, esi
	add	edx, 1013904223
	or	eax, 1056980736
	mov	DWORD PTR [r12+rcx], eax
	imul	eax, edx, 1664525
	sal	edx, 8
	and	edx, -2130771968
	or	edx, 1056964608
	add	eax, 1013904223
	mov	esi, eax
	shr	esi, 8
	movzx	esi, si
	or	edx, esi
	mov	DWORD PTR 0[rbp+rcx], edx
	add	rcx, 4
	cmp	rcx, 1024
	jne	.L9
	mov	DWORD PTR [rsp], 0
	mov	r15d, 64
	lea	r14, special.0[rip]
	mov	QWORD PTR 16[rsp], r10
.L10:
	mov	DWORD PTR seed[rip], eax
#APP
# 96 "tiles.c" 1
	tileloadd	%tmm1, [r13+r15*1]
# 0 "" 2
# 97 "tiles.c" 1
	tileloadd	%tmm2, [r12+r15*1]
# 0 "" 2
# 98 "tiles.c" 1
	tileloadd	%tmm0, [rbp+r15*1]
# 0 "" 2
# 99 "tiles.c" 1
	tdpbf16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	movabs	rax, 6148914691236517205
	mov	rdi, rbp
	mov	ecx, 128
	rep stosq
#APP
# 50 "tiles.c" 1
	tilestored	[rbp+r15*1], %tmm0
# 0 "" 2
#NO_APP
	mov	r9d, -2128831035
	mov	rax, rbp
	.p2align 4,,10
	.p2align 3
.L11:
	xor	r9d, DWORD PTR [rax]
	add	rax, 4
	imul	r9d, r9d, 16777619
	cmp	rbx, rax
	jne	.L11
	mov	ecx, DWORD PTR 0[rbp]
	mov	r8d, DWORD PTR c[rip+68]
	xor	eax, eax
	lea	rdx, .LC7[rip]
	lea	rsi, .LC2[rip]
	mov	edi, 2
	call	__printf_chk@PLT
#APP
# 101 "tiles.c" 1
	tdpbf16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	movabs	rax, 6148914691236517205
	mov	rdi, rbp
	mov	ecx, 128
	rep stosq
#APP
# 50 "tiles.c" 1
	tilestored	[rbp+r15*1], %tmm0
# 0 "" 2
#NO_APP
	mov	r9d, -2128831035
	mov	rax, rbp
	.p2align 4,,10
	.p2align 3
.L12:
	xor	r9d, DWORD PTR [rax]
	add	rax, 4
	imul	r9d, r9d, 16777619
	cmp	rbx, rax
	jne	.L12
	mov	ecx, DWORD PTR 0[rbp]
	mov	r8d, DWORD PTR c[rip+68]
	xor	eax, eax
	mov	edi, 2
	lea	rdx, .LC8[rip]
	lea	rsi, .LC2[rip]
	call	__printf_chk@PLT
	add	DWORD PTR [rsp], 1
	mov	edi, DWORD PTR [rsp]
	cmp	edi, 4
	je	.L13
	mov	eax, DWORD PTR seed[rip]
	cmp	edi, 1
	je	.L42
	xor	ecx, ecx
	cmp	edi, 2
	je	.L15
	mov	edi, 2987803337
	mov	esi, 2863311531
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L16:
	sal	edx, 16
	and	edx, -2130771968
	or	edx, 1056964608
.L30:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	r8d, eax
	shr	r8d, 8
	imul	r9d, r8d, -373475417
	cmp	r9d, 186737708
	jbe	.L74
	and	r8d, 33023
	or	r8d, edx
	or	r8d, 16128
.L29:
	imul	eax, eax, 1664525
	mov	DWORD PTR 0[r13+rcx], r8d
	add	eax, 1013904223
	mov	edx, eax
	shr	edx, 8
	imul	r8d, edx, -373475417
	cmp	r8d, 186737708
	jbe	.L75
	sal	edx, 16
	and	edx, -2130771968
	or	edx, 1056964608
.L28:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	r8d, eax
	shr	r8d, 8
	imul	r9d, r8d, -373475417
	cmp	r9d, 186737708
	jbe	.L76
	and	r8d, 33023
	or	r8d, edx
	or	r8d, 16128
.L27:
	imul	eax, eax, 1664525
	mov	DWORD PTR [r12+rcx], r8d
	add	eax, 1013904223
	mov	edx, eax
	imul	eax, eax, 1664525
	shr	edx, 8
	imul	r8d, edx, -373475417
	add	eax, 1013904223
	cmp	r8d, 186737708
	ja	.L24
	imul	rdx, rdi
	shr	rdx, 36
	mov	r8d, edx
	imul	r8, rsi
	shr	r8, 35
	lea	r8d, [r8+r8*2]
	sal	r8d, 2
	sub	edx, r8d
	movzx	edx, WORD PTR [r14+rdx*2]
	sal	edx, 16
.L72:
	mov	r8d, eax
	shr	r8d, 8
	movzx	r8d, r8w
	or	edx, r8d
	mov	DWORD PTR 0[rbp+rcx], edx
	add	rcx, 4
	cmp	rcx, 1024
	je	.L10
.L31:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	edx, eax
	shr	edx, 8
	imul	r8d, edx, -373475417
	cmp	r8d, 186737708
	ja	.L16
	imul	rdx, rdi
	shr	rdx, 36
	mov	r8d, edx
	imul	r8, rsi
	shr	r8, 35
	lea	r8d, [r8+r8*2]
	sal	r8d, 2
	sub	edx, r8d
	movzx	edx, WORD PTR [r14+rdx*2]
	sal	edx, 16
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L77:
	mov	esi, eax
	sal	edx, 16
	shr	esi, 8
	or	edx, 8388608
	movzx	esi, si
	.p2align 4,,10
	.p2align 3
.L70:
	or	edx, esi
	mov	DWORD PTR 0[rbp+rcx], edx
	add	rcx, 4
	cmp	rcx, 1024
	je	.L10
.L15:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	edx, eax
	shr	edx, 8
	mov	esi, edx
	and	esi, 65536
	cmp	esi, 1
	sbb	esi, esi
	imul	eax, eax, 1664525
	and	edx, 33023
	and	esi, 16000
	sub	esi, -128
	add	eax, 1013904223
	or	edx, esi
	mov	r8d, eax
	mov	edi, edx
	shr	r8d, 8
	sal	edi, 16
	mov	edx, r8d
	and	r8d, 65536
	and	edx, 33023
	cmp	r8d, 1
	sbb	esi, esi
	imul	eax, eax, 1664525
	or	edx, edi
	and	esi, 16000
	sub	esi, -128
	add	eax, 1013904223
	or	edx, esi
	mov	r8d, eax
	mov	DWORD PTR 0[r13+rcx], edx
	shr	r8d, 8
	mov	edi, r8d
	and	r8d, 65536
	and	edi, 33023
	cmp	r8d, 1
	sbb	edx, edx
	imul	eax, eax, 1664525
	and	edx, 16000
	sub	edx, -128
	add	eax, 1013904223
	or	edi, edx
	mov	esi, eax
	sal	edi, 16
	shr	esi, 8
	mov	edx, esi
	and	esi, 65536
	and	edx, 33023
	cmp	esi, 1
	sbb	esi, esi
	imul	eax, eax, 1664525
	or	edx, edi
	and	esi, 16000
	sub	esi, -128
	add	eax, 1013904223
	or	edx, esi
	mov	r8d, eax
	imul	eax, eax, 1664525
	mov	DWORD PTR [r12+rcx], edx
	shr	r8d, 8
	mov	edx, r8d
	and	edx, 33023
	add	eax, 1013904223
	and	r8d, 65536
	jne	.L77
	mov	esi, eax
	sal	edx, 16
	shr	esi, 8
	or	edx, 1056964608
	movzx	esi, si
	jmp	.L70
	.p2align 4,,10
	.p2align 3
.L24:
	sal	edx, 16
	and	edx, -2130771968
	or	edx, 1056964608
	jmp	.L72
	.p2align 4,,10
	.p2align 3
.L76:
	imul	r8, rdi
	shr	r8, 36
	mov	r9d, r8d
	imul	r9, rsi
	shr	r9, 35
	lea	r9d, [r9+r9*2]
	sal	r9d, 2
	sub	r8d, r9d
	movzx	r8d, WORD PTR [r14+r8*2]
	or	r8d, edx
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L75:
	imul	rdx, rdi
	shr	rdx, 36
	mov	r8d, edx
	imul	r8, rsi
	shr	r8, 35
	lea	r8d, [r8+r8*2]
	sal	r8d, 2
	sub	edx, r8d
	movzx	edx, WORD PTR [r14+rdx*2]
	sal	edx, 16
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L74:
	imul	r8, rdi
	shr	r8, 36
	mov	r9d, r8d
	imul	r9, rsi
	shr	r9, 35
	lea	r9d, [r9+r9*2]
	sal	r9d, 2
	sub	r8d, r9d
	movzx	r8d, WORD PTR [r14+r8*2]
	or	r8d, edx
	jmp	.L29
.L13:
	add	QWORD PTR 8[rsp], 3
	mov	rax, QWORD PTR 8[rsp]
	lea	rdi, sizes.1[rip+15]
	mov	r10, QWORD PTR 16[rsp]
	cmp	rax, rdi
	jne	.L38
	mov	rsi, QWORD PTR 40[rsp]
	lea	rax, a[rip+512]
	mov	rdx, -32
#APP
# 106 "tiles.c" 1
	tileloadd	%tmm0, [rax+rdx*1]
# 0 "" 2
#NO_APP
	movabs	rax, 6148914691236517205
	mov	rdi, rbp
	mov	ecx, 128
	rep stosq
	mov	eax, 64
#APP
# 50 "tiles.c" 1
	tilestored	[rbp+rax*1], %tmm0
# 0 "" 2
#NO_APP
	mov	r9d, -2128831035
	.p2align 4,,10
	.p2align 3
.L39:
	xor	r9d, DWORD PTR [rsi]
	add	rsi, 4
	imul	r9d, r9d, 16777619
	cmp	rbx, rsi
	jne	.L39
	mov	r8d, DWORD PTR c[rip+68]
	mov	ecx, DWORD PTR c[rip]
	xor	eax, eax
	lea	rdx, .LC9[rip]
	lea	rsi, .LC2[rip]
	mov	edi, 2
	call	__printf_chk@PLT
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
.L1:
	mov	rdx, QWORD PTR 184[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L78
	add	rsp, 200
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
.L42:
	.cfi_restore_state
	xor	edi, edi
	.p2align 4,,10
	.p2align 3
.L14:
	imul	eax, eax, 1664525
	lea	esi, 1013904223[rax]
	imul	eax, esi, 1664525
	shr	esi, 8
	sal	esi, 16
	add	eax, 1013904223
	imul	ecx, eax, 1664525
	shr	eax, 8
	movzx	eax, ax
	or	eax, esi
	add	ecx, 1013904223
	mov	DWORD PTR 0[r13+rdi], eax
	imul	r8d, ecx, 1664525
	shr	ecx, 8
	sal	ecx, 16
	add	r8d, 1013904223
	imul	edx, r8d, 1664525
	mov	eax, r8d
	shr	eax, 8
	movzx	eax, ax
	or	eax, ecx
	add	edx, 1013904223
	mov	DWORD PTR [r12+rdi], eax
	imul	eax, edx, 1664525
	shr	edx, 8
	sal	edx, 16
	add	eax, 1013904223
	mov	ecx, eax
	shr	ecx, 8
	movzx	ecx, cx
	or	edx, ecx
	mov	DWORD PTR 0[rbp+rdi], edx
	add	rdi, 4
	cmp	rdi, 1024
	jne	.L14
	jmp	.L10
.L78:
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
