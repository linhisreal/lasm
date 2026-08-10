	.file	"tiles.c"
	.intel_syntax noprefix
	.text
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	12345
	.text
	.type	next, @function
next:
.LFB4863:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	eax, DWORD PTR seed[rip]
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	DWORD PTR seed[rip], eax
	mov	eax, DWORD PTR seed[rip]
	shr	eax, 8
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4863:
	.size	next, .-next
	.local	a
	.comm	a,1024,32
	.local	b
	.comm	b,1024,32
	.local	c
	.comm	c,1024,32
	.type	hash, @function
hash:
.LFB4864:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	DWORD PTR -8[rbp], -2128831035
	mov	DWORD PTR -4[rbp], 0
	jmp	.L4
.L5:
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	eax, DWORD PTR [rax]
	xor	eax, DWORD PTR -8[rbp]
	imul	eax, eax, 16777619
	mov	DWORD PTR -8[rbp], eax
	add	DWORD PTR -4[rbp], 1
.L4:
	cmp	DWORD PTR -4[rbp], 255
	jle	.L5
	mov	eax, DWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4864:
	.size	hash, .-hash
	.type	brain, @function
brain:
.LFB4865:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 24
	mov	DWORD PTR -20[rbp], edi
	call	next
	mov	DWORD PTR -4[rbp], eax
	cmp	DWORD PTR -20[rbp], 0
	jne	.L8
	mov	eax, DWORD PTR -4[rbp]
	and	eax, 33023
	or	ah, 63
	jmp	.L9
.L8:
	cmp	DWORD PTR -20[rbp], 1
	jne	.L10
	mov	eax, DWORD PTR -4[rbp]
	movzx	eax, ax
	jmp	.L9
.L10:
	cmp	DWORD PTR -20[rbp], 2
	jne	.L11
	mov	eax, DWORD PTR -4[rbp]
	and	eax, 33023
	mov	edx, eax
	mov	eax, DWORD PTR -4[rbp]
	and	eax, 65536
	test	eax, eax
	je	.L12
	mov	eax, 128
	jmp	.L13
.L12:
	mov	eax, 16128
.L13:
	or	eax, edx
	jmp	.L9
.L11:
	mov	ecx, DWORD PTR -4[rbp]
	mov	edx, ecx
	mov	eax, 2987803337
	imul	rax, rdx
	shr	rax, 32
	shr	eax, 4
	imul	edx, eax, 23
	mov	eax, ecx
	sub	eax, edx
	test	eax, eax
	je	.L14
	mov	eax, DWORD PTR -4[rbp]
	and	eax, 33023
	or	ah, 63
	jmp	.L9
.L14:
	mov	eax, DWORD PTR -4[rbp]
	mov	edx, eax
	mov	eax, 2987803337
	imul	rax, rdx
	shr	rax, 32
	mov	ecx, eax
	shr	ecx, 4
	mov	edx, ecx
	mov	eax, 2863311531
	imul	rax, rdx
	shr	rax, 32
	mov	edx, eax
	shr	edx, 3
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sal	eax, 2
	sub	ecx, eax
	mov	edx, ecx
	mov	eax, edx
	lea	rdx, [rax+rax]
	lea	rax, special.1[rip]
	movzx	eax, WORD PTR [rdx+rax]
	movzx	eax, ax
.L9:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4865:
	.size	brain, .-brain
	.section	.rodata
.LC0:
	.string	"%s %08x %08x %08x\n"
	.text
	.type	show, @function
show:
.LFB4866:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	QWORD PTR -8[rbp], rdi
	mov	edx, 1024
	mov	esi, 85
	lea	rax, c[rip]
	mov	rdi, rax
	call	memset@PLT
	lea	rax, c[rip]
	mov	edx, 64
#APP
# 50 "tiles.c" 1
	tilestored	[rax+rdx*1], %tmm0
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	rdi, rax
	call	hash
	mov	esi, eax
	mov	ecx, DWORD PTR c[rip+68]
	mov	edx, DWORD PTR c[rip]
	mov	rax, QWORD PTR -8[rbp]
	mov	r8d, esi
	mov	rsi, rax
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	show, .-show
	.section	.rodata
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
.LFB4867:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 216
	.cfi_offset 3, -24
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -24[rbp], rax
	xor	eax, eax
	mov	edx, 18
	mov	esi, 4131
	mov	edi, 158
	mov	eax, 0
	call	syscall@PLT
	test	rax, rax
	je	.L18
	mov	eax, 1
	jmp	.L19
.L18:
	mov	DWORD PTR -216[rbp], 0
	jmp	.L20
.L33:
	mov	eax, DWORD PTR -216[rbp]
	movsx	rdx, eax
	mov	rax, rdx
	add	rax, rax
	add	rdx, rax
	lea	rax, sizes.0[rip]
	movzx	eax, BYTE PTR [rdx+rax]
	movzx	eax, al
	mov	DWORD PTR -196[rbp], eax
	mov	eax, DWORD PTR -216[rbp]
	movsx	rdx, eax
	mov	rax, rdx
	add	rax, rax
	add	rdx, rax
	lea	rax, sizes.0[rip+1]
	movzx	eax, BYTE PTR [rdx+rax]
	movzx	eax, al
	mov	DWORD PTR -192[rbp], eax
	mov	eax, DWORD PTR -216[rbp]
	movsx	rdx, eax
	mov	rax, rdx
	add	rax, rax
	add	rdx, rax
	lea	rax, sizes.0[rip+2]
	movzx	eax, BYTE PTR [rdx+rax]
	movzx	eax, al
	mov	DWORD PTR -188[rbp], eax
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR -160[rbp], xmm0
	movaps	XMMWORD PTR -144[rbp], xmm0
	movaps	XMMWORD PTR -128[rbp], xmm0
	movaps	XMMWORD PTR -112[rbp], xmm0
	mov	BYTE PTR -160[rbp], 1
	mov	DWORD PTR -212[rbp], 0
	jmp	.L21
.L26:
	cmp	DWORD PTR -212[rbp], 2
	jne	.L22
	mov	eax, DWORD PTR -188[rbp]
	mov	edx, eax
	jmp	.L23
.L22:
	mov	eax, DWORD PTR -196[rbp]
	mov	edx, eax
.L23:
	mov	eax, DWORD PTR -212[rbp]
	cdqe
	mov	BYTE PTR -112[rbp+rax], dl
	cmp	DWORD PTR -212[rbp], 1
	jne	.L24
	mov	eax, DWORD PTR -188[rbp]
	sal	eax, 2
	jmp	.L25
.L24:
	mov	eax, DWORD PTR -192[rbp]
.L25:
	mov	edx, DWORD PTR -212[rbp]
	movsx	rdx, edx
	add	rdx, 8
	mov	WORD PTR -160[rbp+rdx*2], ax
	add	DWORD PTR -212[rbp], 1
.L21:
	cmp	DWORD PTR -212[rbp], 2
	jle	.L26
	lea	rax, -160[rbp]
	mov	QWORD PTR -176[rbp], rax
	mov	rax, QWORD PTR -176[rbp]
	ldtilecfg	ZMMWORD PTR [rax]
	nop
	lea	rax, -96[rbp]
	mov	QWORD PTR -184[rbp], rax
	mov	rax, QWORD PTR -184[rbp]
	sttilecfg	ZMMWORD PTR [rax]
	nop
	lea	rcx, -96[rbp]
	lea	rax, -160[rbp]
	mov	edx, 64
	mov	rsi, rcx
	mov	rdi, rax
	call	memcmp@PLT
	mov	ecx, eax
	mov	edx, DWORD PTR -192[rbp]
	mov	eax, DWORD PTR -196[rbp]
	mov	esi, eax
	lea	rax, .LC1[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	DWORD PTR -208[rbp], 0
	jmp	.L27
.L28:
	call	next
	imul	eax, eax, 77773
	mov	edx, DWORD PTR -208[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, a[rip]
	mov	DWORD PTR [rcx+rdx], eax
	call	next
	imul	eax, eax, 77773
	mov	edx, DWORD PTR -208[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, b[rip]
	mov	DWORD PTR [rcx+rdx], eax
	call	next
	mov	edx, DWORD PTR -208[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, c[rip]
	mov	DWORD PTR [rcx+rdx], eax
	add	DWORD PTR -208[rbp], 1
.L27:
	cmp	DWORD PTR -208[rbp], 255
	jle	.L28
	lea	rax, a[rip]
	mov	edx, 64
#APP
# 74 "tiles.c" 1
	tileloadd	%tmm1, [rax+rdx*1]
# 0 "" 2
#NO_APP
	lea	rax, b[rip]
	mov	edx, 64
#APP
# 75 "tiles.c" 1
	tileloaddt1	%tmm2, [rax+rdx*1]
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	edx, 64
#APP
# 76 "tiles.c" 1
	tileloadd	%tmm0, [rax+rdx*1]
# 0 "" 2
# 77 "tiles.c" 1
	tdpbssd	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rax, .LC2[rip]
	mov	rdi, rax
	call	show
#APP
# 79 "tiles.c" 1
	tdpbsud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rax, .LC3[rip]
	mov	rdi, rax
	call	show
#APP
# 81 "tiles.c" 1
	tdpbusd	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rax, .LC4[rip]
	mov	rdi, rax
	call	show
#APP
# 83 "tiles.c" 1
	tdpbuud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rax, .LC5[rip]
	mov	rdi, rax
	call	show
#APP
# 85 "tiles.c" 1
	tilezero	%tmm0
# 0 "" 2
# 86 "tiles.c" 1
	tdpbuud	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rax, .LC6[rip]
	mov	rdi, rax
	call	show
	mov	DWORD PTR -204[rbp], 0
	jmp	.L29
.L32:
	mov	DWORD PTR -200[rbp], 0
	jmp	.L30
.L31:
	mov	eax, DWORD PTR -204[rbp]
	mov	edi, eax
	call	brain
	sal	eax, 16
	mov	ecx, eax
	mov	eax, DWORD PTR -200[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -204[rbp]
	mov	edi, eax
	call	brain
	mov	edx, DWORD PTR -200[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, a[rip]
	mov	edx, DWORD PTR [rcx+rdx]
	or	eax, edx
	mov	ecx, eax
	mov	eax, DWORD PTR -200[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -204[rbp]
	mov	edi, eax
	call	brain
	sal	eax, 16
	mov	ecx, eax
	mov	eax, DWORD PTR -200[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, b[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -204[rbp]
	mov	edi, eax
	call	brain
	mov	edx, DWORD PTR -200[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, b[rip]
	mov	edx, DWORD PTR [rcx+rdx]
	or	eax, edx
	mov	ecx, eax
	mov	eax, DWORD PTR -200[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, b[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -204[rbp]
	mov	edi, eax
	call	brain
	sal	eax, 16
	mov	ebx, eax
	call	next
	movzx	eax, ax
	or	ebx, eax
	mov	ecx, ebx
	mov	eax, DWORD PTR -200[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, c[rip]
	mov	DWORD PTR [rdx+rax], ecx
	add	DWORD PTR -200[rbp], 1
.L30:
	cmp	DWORD PTR -200[rbp], 255
	jle	.L31
	lea	rax, a[rip]
	mov	edx, 64
#APP
# 96 "tiles.c" 1
	tileloadd	%tmm1, [rax+rdx*1]
# 0 "" 2
#NO_APP
	lea	rax, b[rip]
	mov	edx, 64
#APP
# 97 "tiles.c" 1
	tileloadd	%tmm2, [rax+rdx*1]
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	edx, 64
#APP
# 98 "tiles.c" 1
	tileloadd	%tmm0, [rax+rdx*1]
# 0 "" 2
# 99 "tiles.c" 1
	tdpbf16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rax, .LC7[rip]
	mov	rdi, rax
	call	show
#APP
# 101 "tiles.c" 1
	tdpbf16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	lea	rax, .LC8[rip]
	mov	rdi, rax
	call	show
	add	DWORD PTR -204[rbp], 1
.L29:
	cmp	DWORD PTR -204[rbp], 3
	jle	.L32
	add	DWORD PTR -216[rbp], 1
.L20:
	cmp	DWORD PTR -216[rbp], 4
	jle	.L33
	lea	rax, a[rip+512]
	mov	rdx, -32
#APP
# 106 "tiles.c" 1
	tileloadd	%tmm0, [rax+rdx*1]
# 0 "" 2
#NO_APP
	lea	rax, .LC9[rip]
	mov	rdi, rax
	call	show
#APP
# 56 "/usr/lib/gcc/x86_64-linux-gnu/13/include/amxtileintrin.h" 1
	tilerelease
# 0 "" 2
#NO_APP
	nop
	mov	edx, 1024
	mov	esi, 1
	lea	rax, c[rip]
	mov	rdi, rax
	call	memset@PLT
	lea	rax, c[rip]
	mov	QWORD PTR -168[rbp], rax
	mov	rax, QWORD PTR -168[rbp]
	sttilecfg	ZMMWORD PTR [rax]
	nop
	mov	edx, DWORD PTR c[rip+60]
	mov	eax, DWORD PTR c[rip]
	mov	esi, eax
	lea	rax, .LC10[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	eax, 0
.L19:
	mov	rdx, QWORD PTR -24[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L34
	call	__stack_chk_fail@PLT
.L34:
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4867:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	special.1, @object
	.size	special.1, 24
special.1:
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
	.type	sizes.0, @object
	.size	sizes.0, 15
sizes.0:
	.ascii	"\020@\020"
	.ascii	"\001\004\001"
	.ascii	"\005\f\007"
	.ascii	"\020\b\003"
	.ascii	"\003<\020"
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
