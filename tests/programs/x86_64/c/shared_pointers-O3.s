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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	andq	$-32, %rsp
	subq	$224, %rsp
	vpbroadcastq	free@GOTPCREL(%rip), %ymm0
	movq	%fs:40, %rax
	movq	%rax, 216(%rsp)
	xorl	%eax, %eax
	leaq	32(%rsp), %rdi
	movl	$1, %eax
	vmovdqa	%ymm0, 160(%rsp)
	vzeroupper
	call	fill
	vmovddup	free@GOTPCREL(%rip), %xmm0
	vpcmpeqq	160(%rsp), %xmm0, %xmm0
	vmovq	%rax, %xmm1
	leaq	.LC1(%rip), %rdi
	vpunpcklqdq	%xmm1, %xmm1, %xmm1
	vpand	%xmm1, %xmm0, %xmm0
	vshufps	$136, %xmm0, %xmm0, %xmm0
	vpsrldq	$8, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, 16(%rsp)
	call	*88(%rsp)
	vmovdqa	16(%rsp), %xmm0
	xorl	%eax, %eax
	leaq	.LC2(%rip), %rdi
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %esi
	addl	$8, %esi
	call	printf@PLT
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	xorl	%eax, %eax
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
