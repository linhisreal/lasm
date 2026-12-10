# exit: 0
	.file	"gather.c"
	.text
	.type	print_num, @function
print_num:
.LFB6430:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %ecx
	movl	$10, %r9d
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
.L2:
	movq	%rdi, %rax
	xorl	%edx, %edx
	movq	%rcx, %r8
	movq	%rsp, %rsi
	divq	%r9
	addl	$48, %edx
	movb	%dl, (%rsp,%rcx)
	movq	%rdi, %rdx
	decq	%rcx
	movq	%rax, %rdi
	cmpq	$9, %rdx
	ja	.L2
	movslq	%r8d, %rdx
	movl	$1, %eax
	addq	%rdx, %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6430:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6431:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	leaq	table(%rip), %rdx
	xorl	%edi, %edi
	vmovdqa	%ymm0, %ymm6
	vmovdqa	%ymm0, %ymm5
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	subq	$160, %rsp
	.cfi_offset 12, -24
	.cfi_offset 3, -32
	vmovdqa	.LC0(%rip), %ymm2
	vmovdqa	.LC2(%rip), %ymm4
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	movl	$50, %eax
	leaq	104(%rsp), %r12
	vmovd	%eax, %xmm1
	leaq	weights(%rip), %rax
	vpbroadcastd	%xmm1, %ymm1
	vpgatherdd	%ymm6, (%rdx,%ymm2,4), %ymm3
	vpcmpgtd	%ymm1, %ymm3, %ymm1
	vmovdqa	%ymm1, %ymm7
	vpgatherdd	%ymm7, (%rdx,%ymm2,4), %ymm5
	vxorpd	%xmm2, %xmm2, %xmm2
	vcmppd	$0, %ymm2, %ymm2, %ymm2
	vmovdqa	%ymm5, 32(%rsp)
	vgatherqpd	%ymm2, (%rax,%ymm4,8), %ymm6
	xorl	%eax, %eax
	vpmaskmovd	%ymm3, %ymm0, 104(%rsp)
	vmovapd	%ymm6, 64(%rsp)
.L8:
	movslq	(%r12,%rax,4), %rdx
	incq	%rax
	addq	%rdx, %rdi
	cmpq	$8, %rax
	jne	.L8
	vmovdqa	%ymm1, (%rsp)
	xorl	%ebx, %ebx
	call	print_num
	vmovdqa	(%rsp), %ymm1
	vpxor	%xmm2, %xmm2, %xmm2
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	vpmaskmovd	%ymm2, %ymm1, 104(%rsp)
	vpmaskmovd	104(%rsp), %ymm0, %ymm0
	vmovdqu	%ymm0, 104(%rsp)
.L9:
	movl	(%r12,%rbx,4), %edi
	incq	%rbx
	call	print_num
	cmpq	$8, %rbx
	jne	.L9
	vmovdqa	32(%rsp), %ymm4
	xorl	%ebx, %ebx
	vmovdqu	%ymm4, 104(%rsp)
.L10:
	movl	(%r12,%rbx,4), %edi
	incq	%rbx
	call	print_num
	cmpq	$8, %rbx
	jne	.L10
	vmovapd	64(%rsp), %xmm1
	vmovapd	64(%rsp), %ymm3
	vmovsd	%xmm1, %xmm1, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vextractf128	$0x1, %ymm3, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vmulsd	.LC3(%rip), %xmm0, %xmm0
	vmovsd	.LC4(%rip), %xmm1
	vcomisd	%xmm1, %xmm0
	jnb	.L11
	vcvttsd2siq	%xmm0, %rdi
	jmp	.L12
.L11:
	vsubsd	%xmm1, %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rdi
	btcq	$63, %rdi
.L12:
	call	print_num
	vpxor	%xmm0, %xmm0, %xmm0
	movb	$7, %al
	xorl	%edx, %edx
	vmovdqa	.LC6(%rip), %xmm1
	leaq	136(%rsp), %rdi
	vmovdqu	%xmm0, 136(%rsp)
	vmovd	%eax, %xmm0
	vpbroadcastb	%xmm0, %xmm0
	xorl	%eax, %eax
	vmaskmovdqu	%xmm1, %xmm0
.L13:
	addq	%rax, %rax
	xorl	%ecx, %ecx
	cmpb	$7, (%rdi,%rdx)
	sete	%cl
	incq	%rdx
	addq	%rcx, %rax
	cmpq	$16, %rdx
	jne	.L13
	movq	%rax, %rdi
	call	print_num
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	je	.L14
	call	__stack_chk_fail@PLT
.L14:
	leaq	-16(%rbp), %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6431:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	weights, @object
	.size	weights, 64
weights:
	.long	0
	.long	1071644672
	.long	0
	.long	1072955392
	.long	0
	.long	1073741824
	.long	0
	.long	1072168960
	.long	0
	.long	1073217536
	.long	0
	.long	1074266112
	.long	0
	.long	1070596096
	.long	0
	.long	1072693248
	.align 32
	.type	table, @object
	.size	table, 128
table:
	.long	3
	.long	141
	.long	59
	.long	26
	.long	53
	.long	58
	.long	97
	.long	93
	.long	23
	.long	84
	.long	62
	.long	64
	.long	33
	.long	83
	.long	27
	.long	95
	.long	2
	.long	88
	.long	41
	.long	97
	.long	16
	.long	93
	.long	99
	.long	37
	.long	51
	.long	5
	.long	82
	.long	9
	.long	74
	.long	94
	.long	45
	.long	92
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC0:
	.long	31
	.long	0
	.long	7
	.long	12
	.long	3
	.long	28
	.long	19
	.long	5
	.align 32
.LC2:
	.quad	6
	.quad	1
	.quad	5
	.quad	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1079574528
	.align 8
.LC4:
	.long	0
	.long	1138753536
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.byte	-1
	.byte	0
	.byte	-1
	.byte	0
	.byte	0
	.byte	0
	.byte	-1
	.byte	-1
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	-1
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
