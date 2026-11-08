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
.LC2:
	.string	"hey"
.LC3:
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
	push	rbx
	and	rsp, -32
	sub	rsp, 192
	.cfi_offset 3, -24
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 184[rsp], rax
	xor	eax, eax
	lea	rdi, 64[rsp]
	mov	eax, 1
	call	init
	mov	rdi, rsp
	call	fill
	vmovq	xmm3, rax
	vpbroadcastq	ymm0, QWORD PTR malloc@GOTPCREL[rip]
	lea	rdi, .LC2[rip]
	vpbroadcastq	ymm1, xmm3
	vpunpcklqdq	xmm3, xmm3, xmm3
	vpcmpeqq	ymm2, ymm0, YMMWORD PTR 64[rsp]
	vpcmpeqq	ymm0, ymm0, YMMWORD PTR 96[rsp]
	vpand	ymm2, ymm2, ymm1
	vpand	ymm0, ymm0, ymm1
	vperm2i128	ymm1, ymm2, ymm0, 32
	vperm2i128	ymm2, ymm2, ymm0, 49
	vpshufd	ymm2, ymm2, 216
	vpshufd	ymm0, ymm1, 216
	vpunpcklqdq	ymm0, ymm0, ymm2
	vmovddup	xmm2, QWORD PTR free@GOTPCREL[rip]
	vmovdqa	xmm1, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpaddd	xmm1, xmm1, xmm0
	vpsrldq	xmm0, xmm1, 8
	vpaddd	xmm1, xmm1, xmm0
	vpcmpeqq	xmm0, xmm2, XMMWORD PTR 128[rsp]
	vpcmpeqq	xmm2, xmm2, XMMWORD PTR 144[rsp]
	vpand	xmm0, xmm0, xmm3
	vpand	xmm2, xmm2, xmm3
	vshufps	xmm0, xmm0, xmm2, 136
	vpsrldq	xmm2, xmm0, 8
	vpaddd	xmm0, xmm0, xmm2
	vpsrldq	xmm2, xmm0, 4
	vpaddd	xmm0, xmm0, xmm2
	vpsrldq	xmm2, xmm1, 4
	vpaddd	xmm1, xmm1, xmm2
	vpaddd	xmm0, xmm0, xmm1
	vmovd	ebx, xmm0
	vzeroupper
	call	[QWORD PTR 56[rsp]]
	xor	eax, eax
	mov	esi, ebx
	lea	rdi, .LC3[rip]
	call	printf@PLT
	mov	rax, QWORD PTR 184[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L7
	mov	rbx, QWORD PTR -8[rbp]
	xor	eax, eax
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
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
