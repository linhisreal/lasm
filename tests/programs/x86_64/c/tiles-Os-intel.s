	.file	"tiles.c"
	.intel_syntax noprefix
	.text
	.type	next, @function
next:
.LFB6467:
	.cfi_startproc
	imul	eax, DWORD PTR seed[rip], 1664525
	add	eax, 1013904223
	mov	DWORD PTR seed[rip], eax
	shr	eax, 8
	ret
	.cfi_endproc
.LFE6467:
	.size	next, .-next
	.type	brain, @function
brain:
.LFB6469:
	.cfi_startproc
	call	next
	mov	ecx, eax
	test	edi, edi
	je	.L10
	cmp	edi, 1
	jne	.L5
	movzx	ecx, ax
	jmp	.L2
.L5:
	cmp	edi, 2
	jne	.L6
	and	ecx, 65536
	and	eax, 33023
	cmp	ecx, 1
	sbb	ecx, ecx
	and	ecx, 16000
	sub	ecx, -128
	or	ecx, eax
	jmp	.L2
.L6:
	mov	esi, 23
	xor	edx, edx
	div	esi
	test	edx, edx
	je	.L8
.L10:
	and	ecx, 33023
	or	ch, 63
	jmp	.L2
.L8:
	mov	ecx, 12
	xor	edx, edx
	div	ecx
	lea	rax, special.0[rip]
	mov	edx, edx
	movzx	ecx, WORD PTR [rax+rdx*2]
.L2:
	mov	eax, ecx
	ret
	.cfi_endproc
.LFE6469:
	.size	brain, .-brain
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s %08x %08x %08x\n"
	.text
	.type	show, @function
show:
.LFB6470:
	.cfi_startproc
	lea	rsi, c[rip]
	mov	rdx, rdi
	mov	al, 85
	mov	ecx, 1024
	mov	rdi, rsi
	rep stosb
	mov	eax, 64
#APP
# 50 "tiles.c" 1
	tilestored	[rsi+rax*1], %tmm0
# 0 "" 2
#NO_APP
	mov	r9d, -2128831035
.L13:
	xor	r9d, DWORD PTR [rsi]
	add	rsi, 4
	imul	r9d, r9d, 16777619
	cmp	rsi, rdi
	jne	.L13
	mov	r8d, DWORD PTR c[rip+68]
	mov	ecx, DWORD PTR c[rip]
	lea	rsi, .LC0[rip]
	xor	eax, eax
	mov	edi, 2
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE6470:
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
	.globl	main
	.type	main, @function
main:
.LFB6471:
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
	sub	rsp, 152
	.cfi_def_cfa_offset 208
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 136[rsp], rax
	xor	eax, eax
	call	syscall@PLT
	mov	rdx, rax
	mov	eax, 1
	test	rdx, rdx
	jne	.L15
	lea	r12, sizes.1[rip]
.L21:
	xor	eax, eax
	lea	rdi, 9[rsp]
	mov	ecx, 63
	mov	bl, BYTE PTR [r12]
	rep stosb
	mov	sil, BYTE PTR 2[r12]
	movzx	edx, BYTE PTR 1[r12]
	lea	rdi, 8[rsp]
	mov	BYTE PTR 8[rsp], 1
	movzx	eax, sil
	mov	BYTE PTR 56[rsp], bl
	mov	ebp, edx
	sal	eax, 2
	mov	WORD PTR 24[rsp], dx
	mov	BYTE PTR 57[rsp], bl
	mov	WORD PTR 26[rsp], ax
	mov	BYTE PTR 58[rsp], sil
	mov	WORD PTR 28[rsp], dx
	ldtilecfg	ZMMWORD PTR [rdi]
	lea	rsi, 72[rsp]
	sttilecfg	ZMMWORD PTR 72[rsp]
	mov	edx, 64
	lea	r14, a[rip]
	call	memcmp@PLT
	movzx	edx, bl
	movzx	ecx, bpl
	lea	rsi, .LC1[rip]
	mov	r8d, eax
	mov	edi, 2
	xor	eax, eax
	call	__printf_chk@PLT
	xor	edx, edx
.L17:
	call	next
	lea	r13, b[rip]
	lea	rbp, c[rip]
	imul	eax, eax, 77773
	mov	DWORD PTR [r14+rdx], eax
	call	next
	imul	eax, eax, 77773
	mov	DWORD PTR 0[r13+rdx], eax
	call	next
	mov	DWORD PTR 0[rbp+rdx], eax
	add	rdx, 4
	cmp	rdx, 1024
	jne	.L17
	mov	eax, 64
#APP
# 74 "tiles.c" 1
	tileloadd	%tmm1, [r14+rax*1]
# 0 "" 2
# 75 "tiles.c" 1
	tileloaddt1	%tmm2, [r13+rax*1]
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
	xor	ebx, ebx
	lea	r15, a[rip+1024]
	call	show
.L18:
	lea	r8, a[rip]
	lea	r9, b[rip]
	lea	r10, c[rip]
.L19:
	mov	edi, ebx
	add	r10, 4
	call	brain
	sal	eax, 16
	mov	DWORD PTR [r8], eax
	call	brain
	or	DWORD PTR [r8], eax
	add	r8, 4
	call	brain
	sal	eax, 16
	mov	DWORD PTR [r9], eax
	call	brain
	or	DWORD PTR [r9], eax
	add	r9, 4
	call	brain
	mov	edx, eax
	call	next
	sal	edx, 16
	movzx	eax, ax
	or	edx, eax
	mov	DWORD PTR -4[r10], edx
	cmp	r8, r15
	jne	.L19
	mov	eax, 64
#APP
# 96 "tiles.c" 1
	tileloadd	%tmm1, [r14+rax*1]
# 0 "" 2
# 97 "tiles.c" 1
	tileloadd	%tmm2, [r13+rax*1]
# 0 "" 2
# 98 "tiles.c" 1
	tileloadd	%tmm0, [rbp+rax*1]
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
	inc	ebx
	call	show
	cmp	ebx, 4
	jne	.L18
	add	r12, 3
	lea	rax, sizes.1[rip+15]
	cmp	r12, rax
	jne	.L21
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
	mov	al, 1
	mov	rdi, rbp
	mov	ecx, 1024
	rep stosb
	sttilecfg	ZMMWORD PTR c[rip]
	mov	ecx, DWORD PTR c[rip+60]
	mov	edx, DWORD PTR c[rip]
	xor	eax, eax
	lea	rsi, .LC10[rip]
	mov	edi, 2
	call	__printf_chk@PLT
	xor	eax, eax
.L15:
	mov	rdx, QWORD PTR 136[rsp]
	sub	rdx, QWORD PTR fs:40
	je	.L22
	call	__stack_chk_fail@PLT
.L22:
	add	rsp, 152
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
	.cfi_endproc
.LFE6471:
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
