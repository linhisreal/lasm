# exit: 0
	.file	"shared_pointers.c"
	.text
	.p2align 4
	.globl	init
	.type	init, @function
init:
.LFB0:
	.cfi_startproc
	endbr64
	vpbroadcastq	malloc@GOTPCREL(%rip), %ymm0
	vmovdqu	%ymm0, (%rdi)
	vmovdqu	%ymm0, 32(%rdi)
	vpbroadcastq	free@GOTPCREL(%rip), %ymm0
	vmovdqu	%ymm0, 64(%rdi)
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
	vpbroadcastq	puts@GOTPCREL(%rip), %ymm0
	vmovdqu	%ymm0, (%rdi)
	vmovdqu	%ymm0, 32(%rdi)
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	andq	$-32, %rsp
	subq	$192, %rsp
	.cfi_offset 3, -24
	movq	%fs:40, %rax
	movq	%rax, 184(%rsp)
	xorl	%eax, %eax
	leaq	64(%rsp), %rdi
	movl	$1, %eax
	call	init
	movq	%rsp, %rdi
	call	fill
	vmovq	%rax, %xmm3
	vpbroadcastq	malloc@GOTPCREL(%rip), %ymm0
	leaq	.LC2(%rip), %rdi
	vpbroadcastq	%xmm3, %ymm1
	vpunpcklqdq	%xmm3, %xmm3, %xmm3
	vpcmpeqq	64(%rsp), %ymm0, %ymm2
	vpcmpeqq	96(%rsp), %ymm0, %ymm0
	vpand	%ymm1, %ymm2, %ymm2
	vpand	%ymm1, %ymm0, %ymm0
	vperm2i128	$32, %ymm0, %ymm2, %ymm1
	vperm2i128	$49, %ymm0, %ymm2, %ymm2
	vpshufd	$216, %ymm2, %ymm2
	vpshufd	$216, %ymm1, %ymm0
	vpunpcklqdq	%ymm2, %ymm0, %ymm0
	vmovddup	free@GOTPCREL(%rip), %xmm2
	vmovdqa	%xmm0, %xmm1
	vextracti128	$0x1, %ymm0, %xmm0
	vpaddd	%xmm0, %xmm1, %xmm1
	vpsrldq	$8, %xmm1, %xmm0
	vpaddd	%xmm0, %xmm1, %xmm1
	vpcmpeqq	128(%rsp), %xmm2, %xmm0
	vpcmpeqq	144(%rsp), %xmm2, %xmm2
	vpand	%xmm3, %xmm0, %xmm0
	vpand	%xmm3, %xmm2, %xmm2
	vshufps	$136, %xmm2, %xmm0, %xmm0
	vpsrldq	$8, %xmm0, %xmm2
	vpaddd	%xmm2, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm2
	vpaddd	%xmm2, %xmm0, %xmm0
	vpsrldq	$4, %xmm1, %xmm2
	vpaddd	%xmm2, %xmm1, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %ebx
	vzeroupper
	call	*56(%rsp)
	xorl	%eax, %eax
	movl	%ebx, %esi
	leaq	.LC3(%rip), %rdi
	call	printf@PLT
	movq	184(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	movq	-8(%rbp), %rbx
	xorl	%eax, %eax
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
