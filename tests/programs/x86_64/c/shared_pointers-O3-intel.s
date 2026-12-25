# exit: 0
	.file	"shared_pointers.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	init
	.type	init, @function
init:
.LFB0:
	.cfi_startproc
	endbr64
	vpbroadcastq	ymm0, QWORD PTR malloc@GOTPCREL[rip]
	vmovdqu	YMMWORD PTR [rdi], ymm0
	vmovdqu	YMMWORD PTR 32[rdi], ymm0
	vpbroadcastq	ymm0, QWORD PTR free@GOTPCREL[rip]
	vmovdqu	YMMWORD PTR 64[rdi], ymm0
	vzeroupper
	ret
	.cfi_endproc
.LFE0:
	.size	init, .-init
	.p2align 4
	.globl	fill
	.type	fill, @function
fill:
.LFB1:
	.cfi_startproc
	endbr64
	vpbroadcastq	ymm0, QWORD PTR puts@GOTPCREL[rip]
	vmovdqu	YMMWORD PTR [rdi], ymm0
	vmovdqu	YMMWORD PTR 32[rdi], ymm0
	vzeroupper
	ret
	.cfi_endproc
.LFE1:
	.size	fill, .-fill
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"hey"
.LC2:
	.string	"%d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	and	rsp, -32
	sub	rsp, 224
	vpbroadcastq	ymm0, QWORD PTR free@GOTPCREL[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 216[rsp], rax
	xor	eax, eax
	lea	rdi, 32[rsp]
	mov	eax, 1
	vmovdqa	YMMWORD PTR 160[rsp], ymm0
	vzeroupper
	call	fill
	vmovddup	xmm0, QWORD PTR free@GOTPCREL[rip]
	vpcmpeqq	xmm0, xmm0, XMMWORD PTR 160[rsp]
	vmovq	xmm1, rax
	lea	rdi, .LC1[rip]
	vpunpcklqdq	xmm1, xmm1, xmm1
	vpand	xmm0, xmm0, xmm1
	vshufps	xmm0, xmm0, xmm0, 136
	vpsrldq	xmm1, xmm0, 8
	vpaddd	xmm0, xmm0, xmm1
	vmovdqa	XMMWORD PTR 16[rsp], xmm0
	call	[QWORD PTR 88[rsp]]
	vmovdqa	xmm0, XMMWORD PTR 16[rsp]
	xor	eax, eax
	lea	rdi, .LC2[rip]
	vpsrldq	xmm1, xmm0, 4
	vpaddd	xmm0, xmm0, xmm1
	vmovd	esi, xmm0
	add	esi, 8
	call	printf@PLT
	mov	rax, QWORD PTR 216[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L7
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	xor	eax, eax
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	main, .-main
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
